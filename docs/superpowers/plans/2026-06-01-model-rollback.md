# 模型版本回滚功能实现计划

## 概述
在模型管理页面添加版本管理对话框，支持查看版本历史并回滚到任意版本。

## 实现步骤

### 1. 创建版本管理对话框组件 `VersionManageDialog.vue`
**文件**: `frontend/src/components/VersionManageDialog.vue`

组件结构:
- Props: `visible` (Boolean), `deviceType` (String), `currentVersion` (String)
- Events: `update:visible`, `confirm-rollback`
- 内部状态: `versions` (版本列表), `loading`, `selectedVersion`

功能:
- 对话框打开时自动获取版本列表
- 显示版本时间线（使用 el-timeline）
- 每个版本显示: 版本号、创建时间、状态(当前/历史)
- 回滚按钮调用 ElMessageBox.confirm 确认
- 回滚成功后emit事件通知父组件

### 2. 修改 `ModelView.vue` 添加版本按钮
**文件**: `frontend/src/views/ModelView.vue`

修改内容:
- 导入 `VersionManageDialog` 组件
- 在每个设备卡片上添加"版本管理"按钮（图标: `Clock`）
- 点击按钮打开版本管理对话框
- 对话框关闭后刷新模型列表（获取最新状态）

### 3. 后端验证（已实现）
- `/ml/model/versions` - 获取版本列表 ✅
- `/ml/model/rollback` - 执行回滚 ✅

### 4. 前端API验证（已实现）
- `getModelVersions(deviceType)` ✅
- `rollbackModel(data)` ✅

## 文件清单

| 文件 | 操作 |
|------|------|
| `frontend/src/components/VersionManageDialog.vue` | 新建 |
| `frontend/src/views/ModelView.vue` | 修改 |

## 实现顺序
1. 先创建 `VersionManageDialog.vue` 组件
2. 然后修改 `ModelView.vue` 集成组件
3. 测试功能