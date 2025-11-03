# 开发指南

## 快速开始

### 环境要求
- Python 3.8+
- PySide6 6.6.0+

### 安装步骤

1. **克隆仓库**
```bash
git clone <repository-url>
cd <project-directory>
```

2. **创建虚拟环境（推荐）**
```bash
python -m venv venv
source venv/bin/activate  # Linux/Mac
# 或
venv\Scripts\activate  # Windows
```

3. **安装依赖**
```bash
pip install -r requirements.txt
```

4. **运行应用**
```bash
python main.py
```

## 项目结构详解

```
project/
├── main.py                    # 应用入口，初始化 QML 引擎
├── requirements.txt           # Python 依赖列表
├── test_load.py              # QML 加载测试脚本
├── .gitignore                # Git 忽略文件配置
├── README.md                 # 项目说明
├── FEATURES.md               # 功能详细说明
├── DEVELOPMENT.md            # 开发指南（本文件）
└── qml/                      # QML 源代码目录
    ├── qmldir                # QML 模块定义
    ├── Theme.qml             # 全局主题（单例模式）
    ├── components/           # 可复用组件
    │   ├── qmldir           # 组件模块定义
    │   ├── Card.qml         # 卡片容器组件
    │   ├── PrimaryButton.qml # 主按钮组件
    │   ├── ChangeRecordCard.qml  # 变更记录卡片
    │   └── TimelineItem.qml      # 时间线项组件
    └── pages/               # 页面组件
        └── ContractHistoryPage.qml  # 合同历史页面
```

## 核心组件说明

### 1. Theme.qml - 主题系统
全局主题配置，采用单例模式。定义了：
- 颜色方案（主色、背景色、文本色等）
- 间距规范（4px ~ 24px）
- 圆角规范（4px ~ 16px）
- 字体规范（12px ~ 24px）

**使用方式：**
```qml
import ".."  // 导入父目录（包含 Theme）

Text {
    color: Theme.textPrimary
    font.pixelSize: Theme.fontSizeNormal
}
```

### 2. Card.qml - 卡片组件
基础卡片容器，提供白色背景、圆角和边框。

**属性：**
- `default property`: 子组件自动放入卡片内

**使用方式：**
```qml
Card {
    width: 300
    height: 200
    
    Text {
        text: "卡片内容"
    }
}
```

### 3. PrimaryButton.qml - 按钮组件
自定义按钮组件，支持两种样式。

**属性：**
- `primary`: bool - 是否使用主题色样式
- `iconSource`: string - 图标路径
- `text`: string - 按钮文本

**信号：**
- `clicked()` - 点击事件

**使用方式：**
```qml
PrimaryButton {
    text: "确定"
    primary: true
    onClicked: {
        console.log("Button clicked")
    }
}
```

### 4. ChangeRecordCard.qml - 变更记录卡片
展示合同主体变更信息的专用卡片。

**属性：**
- `date`: string - 变更日期
- `beforeParty`: string - 变更前主体
- `afterParty`: string - 变更后主体
- `reason`: string - 变更原因
- `operator`: string - 操作人
- `remark`: string - 备注

**使用方式：**
```qml
ChangeRecordCard {
    date: "2024年6月1日"
    beforeParty: "原公司名称"
    afterParty: "新公司名称"
    reason: "公司改制"
    operator: "张三"
    remark: "已完成登记"
}
```

### 5. TimelineItem.qml - 时间线项
时间线视图中的单个项目，包含视觉指示器和内容卡片。

**属性：**
- `isFirst`: bool - 是否第一项（不显示上连接线）
- `isLast`: bool - 是否最后一项（不显示下连接线）
- `card`: alias - 内部 ChangeRecordCard 的引用

**使用方式：**
```qml
TimelineItem {
    isFirst: index === 0
    isLast: index === model.count - 1
    
    card.date: model.date
    card.beforeParty: model.beforeParty
    // ... 其他属性
}
```

### 6. ContractHistoryPage.qml - 主页面
完整的合同变更历史页面。

**功能：**
- 顶部操作栏（返回、标题、添加按钮）
- 搜索和排序功能
- 时间线视图展示变更记录
- 示例数据展示

## 数据模型

页面使用 `ListModel` 存储变更记录数据：

```qml
ListModel {
    id: changeRecordsModel
    
    ListElement {
        date: "2024年6月1日"
        beforeParty: "公司名称A"
        afterParty: "公司名称B"
        reason: "变更原因"
        operator: "操作人"
        remark: "备注信息"
    }
}
```

## 添加新功能

### 1. 添加新组件

**步骤：**
1. 在 `qml/components/` 目录创建新的 QML 文件
2. 在 `qml/components/qmldir` 中注册组件
3. 在需要使用的地方导入：`import "../components"`

**示例：**
```qml
// NewComponent.qml
import QtQuick
import ".."

Rectangle {
    color: Theme.primary
}
```

```qml
// qmldir
NewComponent 1.0 NewComponent.qml
```

### 2. 添加新页面

**步骤：**
1. 在 `qml/pages/` 目录创建新的 QML 文件
2. 更新 `main.py` 加载新页面（如需要）

### 3. 修改主题

编辑 `qml/Theme.qml`，修改颜色、间距、字体等配置。

## 调试技巧

### 1. 查看 QML 错误
运行应用时，控制台会显示 QML 错误信息。

### 2. 使用 console.log
在 QML 中添加日志输出：
```qml
Button {
    onClicked: {
        console.log("Button clicked, value:", someValue)
    }
}
```

### 3. 测试 QML 加载
使用测试脚本验证 QML 文件：
```bash
python test_load.py
```

### 4. Qt Quick Scene Graph
设置环境变量启用调试：
```bash
export QSG_INFO=1
python main.py
```

## 最佳实践

### 1. 布局
- 优先使用 `ColumnLayout` 和 `RowLayout`
- 使用 `Layout.fillWidth` 而不是手动设置 width
- 使用 `Layout.preferredWidth/Height` 设置首选大小

### 2. 样式
- 所有颜色使用 `Theme` 中的定义
- 所有间距使用 `Theme.spacing*` 常量
- 所有字体大小使用 `Theme.fontSize*` 常量

### 3. 组件化
- 将可复用的 UI 抽象为独立组件
- 使用 `property` 暴露可配置项
- 使用 `signal` 传递事件

### 4. 性能
- 避免在 `Repeater` 中使用复杂计算
- 使用 `ListView` 处理大量数据
- 合理使用 `clip: true` 避免过度绘制

## 常见问题

### Q: QML 文件修改后不生效？
A: 确保文件已保存，重启应用。QML 文件在运行时加载。

### Q: 找不到 Theme 或组件？
A: 检查 `qmldir` 文件配置和 import 路径是否正确。

### Q: 布局显示异常？
A: 检查是否设置了 `implicitWidth/Height` 或 `Layout.fillWidth/Height`。

### Q: 按钮点击无响应？
A: 检查是否正确连接了 `onClicked` 信号处理函数。

## 扩展建议

### 后端集成
1. 创建 Python 模型类继承 `QAbstractListModel`
2. 暴露模型到 QML：`engine.rootContext().setContextProperty()`
3. 在 QML 中使用：`model: backendModel`

### 数据持久化
1. 使用 SQLite 或其他数据库
2. 在 Python 端处理数据读写
3. 通过信号通知 QML 更新

### 多页面导航
1. 使用 `StackView` 管理页面栈
2. 实现页面间的导航和参数传递
3. 添加页面转场动画

## 资源链接

- [PySide6 官方文档](https://doc.qt.io/qtforpython/)
- [QML 类型参考](https://doc.qt.io/qt-6/qmltypes.html)
- [Qt Quick 控件](https://doc.qt.io/qt-6/qtquickcontrols-index.html)
- [Qt Quick 布局](https://doc.qt.io/qt-6/qtquicklayouts-index.html)
