# ThinkWeather Agent 入口

这个文件是所有编码代理使用的轻量入口。

项目规则本身不在这里维护。唯一可信来源是 `docs/` 和 `ai-loop/` 的组合。

## 阅读顺序

开始任何任务前，请按以下顺序阅读：

1. `/docs/PRODUCT.md`
2. `/docs/ROADMAP.md`
3. `/docs/ARCHITECTURE.md`
4. `/docs/API_SPEC.md`
5. `/docs/ACCEPTANCE.md`
6. `/ai-loop/common.md`
7. `/ai-loop/improve.md`
8. 一个任务专用规则文件：
   - 产品或设计工作：`/ai-loop/product.md`
   - 实现类工作：`/ai-loop/dev.md`
   - 测试或验证：`/ai-loop/test.md`
   - 代码评审：`/ai-loop/review.md`
   - 评审裁定：`/ai-loop/judge.md`

## 核心原则

1. ThinkWeather 是天气优先，而不是地图优先。
2. 首发区域是中国大陆。
3. 应用必须保持无广告。
4. 地图提供方与天气提供方必须解耦。
5. UI 层绝不能直接调用第三方 SDK 或 API。
6. 未经明确批准，不要扩大 MVP 范围。
7. 每个面向用户的流程都必须具备加载、错误和空状态。
8. 所有面向用户的文案都必须支持本地化。
9. API Key 绝不能硬编码。
10. 优先采用小而可组合的改动，而不是大范围的推测性修改。
