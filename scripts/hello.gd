extends Node2D

## 环境连通测试用的最小脚本：HelloLabel 每 0.5 秒在显示/隐藏之间切换。

const GREETING: String = "[Hello] Hello from Godot 4!"

@onready var _label: Label = $HelloLabel
@onready var _timer: Timer = $BlinkTimer

var _started_at_msec: int = 0


func _ready() -> void:
	_started_at_msec = Time.get_ticks_msec()
	print(GREETING)
	_timer.timeout.connect(_on_blink_timer_timeout)


func _on_blink_timer_timeout() -> void:
	_label.visible = not _label.visible
	var elapsed: float = (Time.get_ticks_msec() - _started_at_msec) / 1000.0
	print("[Hello] blink visible=%s t=%.3f" % [_label.visible, elapsed])
