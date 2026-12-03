extends CharacterBody2D
class_name ShadowNinja

signal health_changed(current: int, maximum: int)
signal died

@export var move_speed: float = 330.0
@export var acceleration: float = 1800.0
@export var jump_velocity: float = -560.0
@export var max_health: int = 100
@export var attack_damage: int = 25
@export var attack_duration: float = 0.18
@export var attack_cooldown: float = 0.32

var health: int
var jumps_remaining: int = 2
var facing: int = 1
var attacking: bool = false
var attack_timer: float = 0.0
var cooldown_timer: float = 0.0
var invulnerability_timer: float = 0.0

@onready var attack_area: Area2D = $AttackArea
@onready var sprite: Polygon2D = $Visual/Body

func _ready() -> void:
    health = max_health
    health_changed.emit(health, max_health)
    attack_area.monitoring = false

func _physics_process(delta: float) -> void:
    if health <= 0:
        return

    if not is_on_floor():
        velocity.y += get_gravity().y * delta
    else:
        jumps_remaining = 2

    var direction := Input.get_axis("move_left", "move_right")
    if direction != 0.0:
        facing = sign(direction)
        velocity.x = move_toward(velocity.x, direction * move_speed, acceleration * delta)
    else:
        velocity.x = move_toward(velocity.x, 0.0, acceleration * delta)

    if Input.is_action_just_pressed("jump") and jumps_remaining > 0:
        velocity.y = jump_velocity
        jumps_remaining -= 1

    if Input.is_action_just_pressed("attack"):
        perform_attack()

    if attack_timer > 0.0:
        attack_timer -= delta
        if attack_timer <= 0.0:
            attacking = false
            attack_area.monitoring = false

    if cooldown_timer > 0.0:
        cooldown_timer -= delta
    if invulnerability_timer > 0.0:
        invulnerability_timer -= delta

    attack_area.position.x = 34.0 * facing
    move_and_slide()

func perform_attack() -> void:
    if cooldown_timer > 0.0 or attacking:
        return
    attacking = true
    attack_timer = attack_duration
    cooldown_timer = attack_cooldown
    attack_area.monitoring = true
    for target in attack_area.get_overlapping_bodies():
        if target.has_method("take_damage"):
            target.take_damage(attack_damage, facing)

func take_damage(amount: int) -> void:
    if invulnerability_timer > 0.0 or health <= 0:
        return
    health = maxi(0, health - amount)
    invulnerability_timer = 0.7
    health_changed.emit(health, max_health)
    if health == 0:
        died.emit()

func heal(amount: int) -> void:
    health = mini(max_health, health + amount)
    health_changed.emit(health, max_health)
