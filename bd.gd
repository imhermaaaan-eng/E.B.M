extends KinematicBody2D

var velocity = Vector2.ZERO
# Declare member variables here. Examples:
# var a = 2
# var b = "text"


# Called when the node enters the scene tree for the first time.
func _ready():
	pass

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta):
	if Input.is_action_pressed("lefft!"):
		velocity.x = -200
	if Input.is_action_pressed("rright"):
		velocity.x = 200
	if !Input.is_action_pressed("lefft!") and !Input.is_action_pressed("rright"):
		velocity.x = 0
	if velocity.x != 0:
		$Sprite.rotation_degrees += 360 * delta
	move_and_slide(velocity)
