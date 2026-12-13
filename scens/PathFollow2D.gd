extends PathFollow2D


# Declare member variables here. Examples:
# var a = 2
# var b = "text"

func _ready():
	set_process(false)
	yield(get_tree().create_timer(9.0), "timeout")
	set_process(true)
# Called when the node enters the scene tree for the first time.
func _process(delta):
	offset += 200 * delta


# Called every frame. 'delta' is the elapsed time since the previous frame.
#func _process(delta):
#	pass


