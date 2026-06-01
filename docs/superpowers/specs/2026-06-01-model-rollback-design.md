# 模型版本回滚功能设计

**创建日期**: 2026-06-01

---

## 1. 需求概述

在模型管理页面为每个设备类型卡片添加「版本管理」功能，允许用户查看历史版本并回滚到指定版本。

---

## 2. 界面设计

### 2.1 设备卡片改动

在每个设备类型卡片右上角的 `.card-actions` 区域添加「版本」按钮：

```
[训练] [版本]  ← 新增
```

### 2.2 版本管理对话框

点击「版本」按钮弹出对话框，包含：

- **标题**: "{设备类型} - 版本管理"
- **表格列**:
  | 列 | 说明 |
  |---|---|
  | 版本 | 如 v1, v2, v3 |
  | 训练时间 | 格式：YYYY-MM-DD HH:mm:ss |
  | F1 Score | 保留4位小数 |
  | ROC AUC | 保留4位小数 |
  | 操作 | 回滚按钮或「当前」标签 |

- **样式**:
  - 当前版本行高亮背景色 (#f0f9eb 浅绿)
  - 当前版本的「操作」列显示绿色「当前」标签
  - 非当前版本的「操作」列显示「回滚」按钮

### 2.3 回滚确认对话框

点击「回滚」按钮后，弹出二次确认：

```
⚠️ 确定要回滚吗？

设备类型：{设备类型}
目标版本：{版本号}
当前版本：{当前版本号}

回滚后新预测将使用目标版本的模型文件。
```

- 「取消」按钮：灰色
- 「确认回滚」按钮：红色警示色

---

## 3. 交互流程

```
用户点击[版本]
      ↓
弹出对话框 → 请求 GET /ml/model/versions
      ↓
显示版本列表（loading 状态）
      ↓
用户点击某版本的[回滚]
      ↓
弹出二次确认对话框
      ↓
用户点击[确认回滚]
      ↓
调用 POST /ml/model/rollback {device_type, version}
      ↓
成功：提示"回滚成功"，关闭对话框，刷新版本列表和模型指标
失败：提示错误信息，留在对话框内
```

---

## 4. 前后端接口

### 4.1 前端 API

已有接口：
- `getModelVersions()` - GET `/ml/model/versions` → 返回 `{device_type: [{version, active, trained_at, f1_score, roc_auc, training_samples}]}`
- `rollbackModel(data)` - POST `/ml/model/rollback` → Body: `{device_type, version}`

### 4.2 后端接口

后端已实现，无需改动：
- `GET /ml/model/versions` (app.py:389-400)
- `POST /ml/model/rollback` (app.py:403-435)

---

## 5. 错误处理

| 场景 | 处理 |
|------|------|
| 网络错误 | 提示"网络错误，请检查服务是否运行" |
| 版本不存在 | 提示"版本不存在，可能已被清理" |
| 回滚失败 | 提示后端返回的错误信息 |
| 当前版本点击回滚 | 按钮禁用，不响应 |

---

## 6. 组件结构

### 6.1 新增组件

**VersionManageDialog.vue** - 版本管理对话框组件

```
props:
  - visible: boolean (控制显示)
  - deviceType: string (设备类型)
  - currentVersion: string (当前激活版本)

emits:
  - update:visible (关闭对话框)
  - rollback-success (回滚成功后刷新)

内部逻辑:
  - 打开时调用 getModelVersions() 获取版本列表
  - 回滚成功后 emit rollback-success
```

### 6.2 改动组件

**ModelView.vue**

- 在卡片 `.card-actions` 添加版本按钮
- 引入 VersionManageDialog 组件
- 管理对话框的 visible 状态和选中设备类型

---

## 7. 状态管理

无需新增 Vuex/Pinia 状态，现有用法即可满足：
- `allVersions` - 版本列表（在 `onMounted` 加载）
- `singleTrainLoading` - 已有类似的 loading 状态对象

---

## 8. 验收标准

1. ✅ 每个设备类型卡片右上角有「版本」按钮
2. ✅ 点击「版本」弹出对话框，显示该设备类型的所有版本
3. ✅ 当前版本显示「当前」标签，行背景高亮
4. ✅ 非当前版本显示「回滚」按钮
5. ✅ 点击「回滚」弹出二次确认对话框
6. ✅ 确认后调用回滚接口，成功后提示用户并刷新
7. ✅ 当前版本禁用回滚按钮
8. ✅ 网络错误、版本不存在等情况正确提示

---

## 9. 预计改动文件

| 文件 | 改动类型 |
|------|----------|
| `frontend/src/views/ModelView.vue` | 改动：添加按钮、引入对话框 |
| `frontend/src/components/VersionManageDialog.vue` | 新增：对话框组件 |
| `frontend/src/api/ml.js` | 无改动（已有接口） |
| `ml-service/app.py` | 无改动（已实现） |