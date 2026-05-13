# ThinkWeather 通用规则

## 目的

这个文件是所有在 ThinkWeather 中工作的代理共享规则集。

像 `AGENTS.md` 和 `CLAUDE.md` 这样的入口文件应保持精简。真正的规则定义在这里以及 `ai-loop/` 下的其他文件中。

## 项目上下文

- 产品类型：天气优先的地图与路线规划应用
- 首发区域：中国大陆
- 后续方向：面向国际化扩展的架构
- 商业模式：无广告，后续可能是免费加付费方案
- 主要技术要求：地图提供方与天气提供方解耦

## 标准阅读顺序

1. `docs/PRODUCT.md`
2. `docs/ROADMAP.md`
3. `docs/ARCHITECTURE.md`
4. `docs/API_SPEC.md`
5. `docs/ACCEPTANCE.md`
6. `ai-loop/common.md`
7. `ai-loop/improve.md`
8. 一个角色专用规则文件

## 默认工作流

1. 先理解精确范围
2. 检查受影响文件和边界
3. 优先选择最小且完整的改动
4. 保持提供方解耦
5. 在可行时做验证
6. 总结改动、验证和风险

## 共享硬规则

### 产品

- ThinkWeather 是天气优先，而不是地图优先
- 路线天气是核心差异点，不是附属小组件
- 未经批准不要扩大 MVP 范围

### 架构

- UI 层不得直接调用第三方 SDK 或 API
- 提供方特定载荷在进入 use case 和 UI 前必须完成归一化
- 地图和天气集成必须位于 adapter 或 repository 之后
- 路线天气必须基于到达时间的天气进行推理

### Flutter 方向

- 使用 Flutter stable
- 应用状态使用 `flutter_riverpod`
- 路由导航使用 `go_router`
- 网络访问使用 `dio`
- 本地化按模块放在 `lib/l10n/locales/<lang>/<module>.dart`
- 主题令牌放在 `lib/shared/themes/`

### 代码质量

- 避免硬编码密钥
- 避免硬编码面向用户的文案
- 避免把应用逻辑混进 widgets
- 相比 `dynamic`，优先显式类型
- 跨功能复用组件优先使用共享 widgets

### UX

- 每个用户流程都应在适用处具备加载、错误和空状态
- 路线天气输出必须包含清晰摘要文案
- 天气风险必须可解释，而不只是颜色编码

## 仓库定位

这个仓库应被视为一个基于复用工程方法论重新搭建的新产品，而不是 `cigar-hub-M` 的直接分叉。
