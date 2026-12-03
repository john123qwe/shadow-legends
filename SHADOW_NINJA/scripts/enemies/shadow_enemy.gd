extends CharacterBody2D
class_name ShadowEnemy

@export var max_health: int = 60
@export var move_speed: float = 95.0
@export var detection_range: float = 360.0
@export var attack_range: float = 48.0
@export var damage: int = 12
@export var attack_interval: float = 1.1

var health: int
var attack_timer: float = 0.0
var player: Node2D
var direction: float = -1.0

func _ready() -> void:
    health = max_health
    player = get_tree().get_first_node_in_group("player") as Node2D

func _physics_process(delta: float) -> void:
    if not is_on_floor():
        velocity.y += get_gravity().y * delta

    if player and is_instance_valid(player):
        var distance := global_position.distance_to(player.global_position)
        if distance <= detection_range:
            direction = sign(player.global_position.x - global_position.x)
            if distance > attack_range:
                velocity.x = direction * move_speed
            else:
                velocity.x = 0.0
                attack_timer -= delta
                if attack_timer <= 0.0 and player.has_method("take_damage"):
                    player.take_damage(damage)
                    attack_timer = attack_interval
        else:
            velocity.x = move_toward(velocity.x, 0.0, move_speed * delta)
    move_and_slide()

func take_damage(amount: int, knockback_direction: int = 1) -> void:
    health -= amount
    velocity.x = float(knockback_direction) * 260.0
    velocity.y = -150.0
    if health <= 0:
        queue_free()
