# 📋 我的 AI 指挥卡片《遗迹骑士》

## 六步循环

想清楚 → 写清楚 → 让 AI 做 → 跑起来看 → 验收与反馈 → Git 存档点

## 六要素

角色 / 目标（只一件事）/ 上下文 / 约束 / 验收标准 / 输出形式（先计划）

## 四个常用开头

- **新功能**：先不要修改文件，只输出计划……
- **修 Bug**：期望 · 实际 · 证据 · 复现步骤
- **调参数**：只改 `<文件>` 中的 `<参数>`，A → B
- **问 API**：use context7……不确定就说不确定

## 每次都要追加的一句

改完通过 Godot MCP 运行并读取调试输出，贴出原文；无 ERROR 再汇报。

## 三条红线

- 同一问题修 3 轮不好 → 回滚
- 改了无关文件 / 看不懂 → 回滚
- 对话太长、又出现 Godot 3 写法 → 交接摘要 + 新对话

## 规格写法

`GIVEN 前提` → `WHEN 触发（动作名）` → `THEN 可观测结果`

## Godot 4 速查

`CharacterBody2D` | `@export` | `@onready` | `await` | `sig.connect(_m)` | `sig.emit()` | `instantiate()` | `randf_range()` | `TileMapLayer` | `Parallax2D`
