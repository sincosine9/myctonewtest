# 合同主体变更记录系统

一个基于 PySide6/QML 开发的合同主体变更记录管理系统，提供清晰的时间线视图和完整的变更记录管理功能。

## 功能特性

- ✨ 清晰的垂直时间线视图
- 📝 详细的变更记录卡片展示
- 🔍 搜索和排序功能
- 🎨 现代化的 Material Design 风格界面
- 📱 响应式布局设计

## 项目结构

```
.
├── main.py                              # 应用程序入口
├── requirements.txt                     # Python 依赖
├── qml/
│   ├── Theme.qml                       # 主题配置（单例）
│   ├── qmldir                          # QML 模块定义
│   ├── components/                     # 可复用组件
│   │   ├── Card.qml                   # 卡片组件
│   │   ├── PrimaryButton.qml          # 主按钮组件
│   │   ├── ChangeRecordCard.qml       # 变更记录卡片
│   │   ├── TimelineItem.qml           # 时间线项组件
│   │   └── qmldir                     # 组件模块定义
│   └── pages/
│       └── ContractHistoryPage.qml    # 主页面
└── README.md                           # 本文件
```

## 安装和运行

### 1. 安装依赖

```bash
pip install -r requirements.txt
```

### 2. 运行应用

```bash
python main.py
```

## 组件说明

### ContractHistoryPage.qml
主页面，包含：
- 顶部操作区（返回按钮、标题、添加按钮）
- 筛选和排序区（搜索框、排序下拉菜单）
- 时间线视图（展示所有变更记录）

### TimelineItem.qml
时间线项组件，包含：
- 时间线视觉元素（图标和连接线）
- 变更记录卡片容器

### ChangeRecordCard.qml
变更记录卡片，展示：
- 变更日期
- 变更前后主体信息
- 变更原因
- 操作人和备注

### 其他组件
- **Card.qml**: 基础卡片容器
- **PrimaryButton.qml**: 主按钮组件，支持主题色和普通样式
- **Theme.qml**: 全局主题配置

## 技术栈

- **PySide6**: Qt for Python 绑定
- **QML**: 声明式 UI 框架
- **Qt Quick**: 现代 UI 渲染引擎
- **Qt Quick Layouts**: 响应式布局系统

## 设计特点

- 采用 Material Design 设计语言
- 统一的颜色系统和间距规范
- 流畅的交互动画和悬停效果
- 清晰的信息层级和视觉引导

## 示例数据

应用包含 4 条示例变更记录，展示不同类型的合同主体变更：
1. 公司股份制改造
2. 法定代表人变更
3. 公司名称变更
4. 注册资本变更

## 未来扩展

- [ ] 后端 API 集成
- [ ] 数据库持久化
- [ ] 变更记录导出功能
- [ ] 变更记录审批流程
- [ ] 多合同管理
- [ ] 用户权限管理

## 许可证

MIT License
