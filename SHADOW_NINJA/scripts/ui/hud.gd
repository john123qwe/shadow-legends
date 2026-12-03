extends CanvasLayer

@onready var health_bar: ProgressBar = $TopBar/HealthBar
@onready var status_label: Label = $TopBar/StatusLabel

func bind_player(player: ShadowNinja) -> void:
    player.health_changed.connect(_on_health_changed)
    player.died.connect(_on_player_died)
    _on_health_changed(player.health, player.max_health)

func _on_health_changed(current: int, maximum: int) -> void:
    health_bar.max_value = maximum
    health_bar.value = current
    status_label.text = "SHADOW NINJA  |  HP %d/%d" % [current, maximum]

func _on_player_died() -> void:
    status_label.text = "DEFEATED  -  Restart the level"
