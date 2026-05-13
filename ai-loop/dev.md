# ThinkWeather 开发规则

## 这个文件适用于

- 功能实现
- 重构
- 应用结构接线
- 提供方接入

## 开发工作流

1. 阅读 `common.md` 和 `improve.md`
2. 识别受影响的层级
3. 在编辑前梳理依赖链
4. 实现最小但可靠的版本
5. 做验证并给出总结

## 架构期望

优先采用以下流向：

`widget/page -> feature state/view model -> use case -> repository/service -> provider adapter`

避免以下做法：

- widget -> HTTP client
- widget -> map SDK
- widget -> weather SDK
- use case -> 原始 provider JSON

## 功能边界

预期的功能模块：

- `weather`
- `map`
- `route_weather`
- `city`
- `alerts`
- `settings`

不要随意发明新的顶层产品模块。

## 提供方规则

- 每个新增的 provider 接入都必须定义清晰接口
- 每个 provider adapter 都必须归一化单位和天气状态码
- provider 失败时的回退行为应被明确声明

## 状态规则

- 状态表达应明确
- loading、success、empty、error 应被有意识地建模
- 在可行时，路线天气状态应在失败后保留用户输入

## 验证

在可用时，按变更范围运行合适的验证：

- `flutter analyze`
- `flutter test`

如果无法运行验证，要明确说明。
