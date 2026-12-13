extends KinematicBody2D
var velocity = Vector2.ZERO

# Declare member variables here. Examples:
# var a = 2
# var b = "text"


# Called when the node enters the scene tree for the first time.



func _physics_process(delta):
	velocity = Vector2.ZERO
	if Input.is_action_pressed("lefft!"):
		velocity.x = -300
	elif Input.is_action_pressed("rright"):
		velocity.x = 300
	if Input.is_action_pressed("rotatte-up"):
		velocity.y = -300
	elif Input.is_action_pressed("rottate-down"):
		velocity.y = 300
	if $"../mes-port/AnimatedSprite2".animation == "чсчс" and $"../mes-port/AnimatedSprite2".is_playing():
		velocity *= 2
	if velocity.x != 0:
		$Sprite.rotation_degrees += 360 * delta
	velocity = move_and_slide(velocity)


# Called every frame. 'delta' is the elapsed time since the previous frame.
#func _process(delta):
#	pass
