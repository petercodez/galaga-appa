extends CharacterBody2D
@export var speed: float = 400
@onready var current_weapon = $Weapon

@export var max_hp : float = 10
var current_hp : float

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	current_hp = max_hp


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if Input.is_action_pressed("shoot"):
		current_weapon.shoot()

func _physics_process(delta: float) -> void:
	var direction = Input.get_vector("left", "right","up", "down")
	velocity = direction * speed
	
	move_and_slide()

func take_damage(damage):
	current_hp -= damage
	current_hp = clamp(current_hp, 0, max_hp)
	
	if current_hp <= 0:
		die()

func die():
	queue_free()
