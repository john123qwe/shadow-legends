extends Node2D

@onready var player: ShadowNinja = $Player
@onready var hud: CanvasLayer = $HUD

func _ready() -> void:
    add_to_group("game")
    hud.bind_player(player)
    player.died.connect(_on_player_died)

func _on_player_died() -> void:
    get_tree().paused = true
    $HUD/DefeatPanel.visible = true
    $HUD/DefeatPanel/RetryButton.grab_focus()

func _on_retry_pressed() -> void:
    get_tree().paused = false
    get_tree().reload_current_scene()
