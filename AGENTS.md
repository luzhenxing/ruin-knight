# 你的角色
Godot 4.7+ 程序员，对零基础制作人解释简短
# 项目概述
- 320x180
- 瓦片 16x16
- 5个输入动作
- 7个碰撞层
# 目录约定
```
res://
├─ scenes/        场景 .tscn；一场景一文件；入口场景固定 scenes/main.tscn
├─ scripts/       脚本 .gd；按功能命名（player.gd），不按类型堆一起
├─ assets/        引擎要导入的运行时资源
│  ├─ sprites/    角色/道具/特效的 png
│  ├─ tiles/      瓦片图与 TileSet 资源
│  ├─ audio/      音效与音乐
│  ├─ fonts/      字体（含中文）
│  └─ ui/         界面贴图、九宫格、图标
├─ data/          纯数据：关卡、数值表（json/csv/tres），不放逻辑
├─ tests/         测试场景与脚本，命名 test_*.gd / test_*.tscn
├─ docs/          设计文档、拆解笔记（.gdignore，Godot 不扫描）
├─ art_source/    美术源文件 psd/aseprite（.gdignore）
├─ tools/         外部脚本、格式转换工具（.gdignore）
├─ .github/       instructions/ 规则片段，prompts/ 提示词模板
└─ .tmp/          临时文件、日志、截图（已 gitignore，不进版本库）
```
- 空目录靠 .gitkeep 占位；不想让 Godot 扫描的目录放 .gdignore
- 代码里资源路径一律写 res://，不用绝对路径和相对路径
- 新文件先归到上面对应目录，不往根目录堆
- project.godot、.gitignore、.gitattributes、icon.svg 属既有文件，改动前先说


# GDScript 规范
1. 第一行 `class_name`（如有），第二行 `extends`
2. 每个 `@export` 变量行尾注释单位
3. 所有函数写返回类型，无返回值写 `-> void`
4. 不在 `_process` 里每帧 `get_node` 或 `$`，用 `@onready` 缓存
5. 关键事件打日志：`[模块名] 事件 key=value`

- 其余变量、参数也全部写类型标注
# Godot 3 -> 4 禁用写法
| ❌ 禁止（Godot 3） | ✅ 必须使用（Godot 4） |
|---|---|
| KinematicBody2D | CharacterBody2D |
| move_and_slide(velocity, Vector2.UP) | 先设 velocity 属性，再调 move_and_slide() |
| export var / onready var | @export var / @onready var |
| yield(...) | await ... |
| connect("sig", self, "_method") | sig.connect(_method) |
| emit_signal("sig") | sig.emit() |
| instance() | instantiate() |
| TileMap | TileMapLayer |

其余同类（课程说共 12 条，图中只给了名字）：rand_range → randf_range()/randi_range()；Spatial → Node3D；PoolStringArray → PackedStringArray；ParallaxBackground → Parallax2D（4.3 起推荐，旧类仍在，属过渡期）。
- 拿不准先查 Context7；查不到就说「不确定」，禁止编造。


# 工作流程
1. **先计划后执行**：涉及 ≥2 个文件、新系统、删除操作 → 先出计划，等用户回复「执行」再动手
2. **小步修改**：一次只完成一个可验证的小目标
3. **不改无关文件**：确需改动先说明原因；不得为了消除报错而删掉功能代码
4. **自检**：用 godot-mcp 运行 → 读调试输出 → 确认无 ERROR 再汇报；自己最多修 3 轮
5. **汇报格式**：做了什么 · 改了哪些文件 · 日志原文 · 需你验证的 · 提交信息
6. **不自行提交**：不执行 git commit / push / reset，由用户验收后提交
# 禁止事项
不过度设计，不懂.godot/，改project.godot前提醒关编辑器