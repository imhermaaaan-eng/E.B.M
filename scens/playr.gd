extends KinematicBody2D
var velocity = Vector2.ZERO

# Declare member variables here. Examples:
# var a = 2
# var b = "text"


# Called when the node enters the scene tree for the first time.
func _ready():
	set_physics_process(false)
	yield(get_tree().create_timer(2.0), "timeout")
	set_physics_process(true)
func _process(delta):
	$Sprite.rotation_degrees += 360 * delta

func _physics_process(delta):
	if Input.is_action_pressed("lefft!"):
		velocity.x = -200
	if Input.is_action_pressed("rright"):
		velocity.x = 200
	if !Input.is_action_pressed("lefft!") and !Input.is_action_pressed("rright"):
		velocity.x = 0
	if Input.is_action_pressed("rotatte-up"):
		velocity.y = 200
	elif Input.is_action_pressed("rotatte-down"):
		velocity.y = -200
	else:
		velocity.y = 0
	if !Input.is_action_pressed("rotatte-up") and !Input.is_action_pressed("rotatte-down"):
		velocity.y = 0
	if velocity.x != 0:
		$Sprite.rotation_degrees += 360 * delta
	move_and_slide(velocity)
# Called every frame. 'delta' is the elapsed time since the previous frame.
#func _process(delta):
#	pass
