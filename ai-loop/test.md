# ThinkWeather 测试规则

## 这个文件适用于

- 单元测试
- widget 测试
- 流程验证
- 手工验证规划

## 优先级

1. domain 和 use case 逻辑
2. state 或 view model 行为
3. 关键 widgets
4. 更广的集成流程

## 最低验证项

### 天气逻辑

- 当前天气成功返回
- provider 失败处理
- 天气状态码归一化
- 空数据或部分数据处理

### 路线天气逻辑

- 路线查询成功
- 采样输出结构正确
- 基于 ETA 的天气查询逻辑
- 风险评分边界
- 路线或天气数据不可用时的错误处理

### UI

- 会出现 loading 状态
- error 状态可读
- empty 状态信息清晰
- 本地化文案能正确解析

## 测试命名

使用：

`given_<condition>_when_<action>_then_<result>`

## 备注

如果一个功能很难测试，这通常说明业务逻辑离 UI 太近了，是一个设计信号。
