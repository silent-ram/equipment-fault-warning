<template>
  <el-dialog
    :model-value="visible"
    :title="`${deviceType} - 版本管理`"
    width="600px"
    @update:model-value="handleClose"
  >
    <div v-loading="loading">
      <el-empty v-if="!versions.length && !loading" description="暂无版本历史" />

      <el-timeline v-else>
        <el-timeline-item
          v-for="v in versions"
          :key="v.version"
          :type="v.active ? 'primary' : 'info'"
          :timestamp="formatTime(v.trained_at)"
          placement="top"
        >
          <el-card shadow="hover" :class="{ 'version-card-active': v.active }">
            <div class="version-item">
              <div class="version-header">
                <span class="version-name">{{ v.version }}</span>
                <el-tag v-if="v.active" type="success" size="small">当前版本</el-tag>
                <el-tag v-else type="info" size="small">历史版本</el-tag>
              </div>
              <div class="version-metrics" v-if="v.metrics">
                <span>F1: {{ v.metrics.f1_score?.toFixed(4) || '--' }}</span>
                <span>AUC: {{ v.metrics.roc_auc?.toFixed(4) || '--' }}</span>
              </div>
              <div class="version-actions" v-if="!v.active">
                <el-button
                  type="warning"
                  size="small"
                  :loading="rollbackLoading === v.version"
                  @click="handleRollback(v)"
                >
                  回滚至此
                </el-button>
              </div>
            </div>
          </el-card>
        </el-timeline-item>
      </el-timeline>
    </div>

    <template #footer>
      <el-button @click="handleClose">关闭</el-button>
    </template>
  </el-dialog>
</template>

<script setup>
import { ref, watch } from 'vue'
import { ElMessage, ElMessageBox } from 'element-plus'
import { getModelVersions, rollbackModel } from '@/api/ml'

const props = defineProps({
  visible: { type: Boolean, default: false },
  deviceType: { type: String, default: '' },
  currentVersion: { type: String, default: '' }
})

const emit = defineEmits(['update:visible', 'confirm-rollback'])

const loading = ref(false)
const versions = ref([])
const rollbackLoading = ref(null)

watch(() => props.visible, async (val) => {
  if (val && props.deviceType) {
    await loadVersions()
  }
})

async function loadVersions() {
  loading.value = true
  try {
    const res = await getModelVersions()
    const allVersions = res.data || {}
    versions.value = allVersions[props.deviceType] || []
  } catch (error) {
    console.error('加载版本列表失败:', error)
    ElMessage.error('加载版本列表失败')
  } finally {
    loading.value = false
  }
}

async function handleRollback(version) {
  try {
    await ElMessageBox.confirm(
      `确定要将 ${props.deviceType} 回滚到版本 ${version.version} 吗？`,
      '确认回滚',
      { confirmButtonText: '确定', cancelButtonText: '取消', type: 'warning' }
    )
  } catch {
    return // user cancelled
  }

  rollbackLoading.value = version.version
  try {
    await rollbackModel({
      device_type: props.deviceType,
      version: version.version
    })
    ElMessage.success(`已成功回滚到版本 ${version.version}`)
    emit('confirm-rollback', { deviceType: props.deviceType, version: version.version })
    handleClose()
  } catch (error) {
    console.error('回滚失败:', error)
    ElMessage.error('回滚失败: ' + (error.response?.data?.message || error.message))
  } finally {
    rollbackLoading.value = null
  }
}

function handleClose() {
  emit('update:visible', false)
}

function formatTime(timestamp) {
  if (!timestamp) return '--'
  const date = new Date(timestamp)
  return date.toLocaleString('zh-CN', {
    year: 'numeric',
    month: '2-digit',
    day: '2-digit',
    hour: '2-digit',
    minute: '2-digit'
  })
}
</script>

<style scoped>
.version-card-active {
  border-left: 3px solid #67c23a;
}

.version-item {
  display: flex;
  flex-direction: column;
  gap: 8px;
}

.version-header {
  display: flex;
  align-items: center;
  gap: 10px;
}

.version-name {
  font-weight: bold;
  font-size: 14px;
}

.version-metrics {
  display: flex;
  gap: 15px;
  font-size: 12px;
  color: #606266;
}

.version-actions {
  margin-top: 5px;
}
</style>