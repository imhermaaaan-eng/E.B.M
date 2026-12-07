extends Node2D


# Declare member variables here. Examples:
# var a = 2
# var b = "text"


# Called when the node enters the scene tree for the first time.
func _ready():
	Input.set_custom_mouse_cursor(
		load("res://uv ui idc/cursor-prosto.png"),
		Input.CURSOR_ARROW,
		Vector2(0, 0)
	)
   

# Called every frame. 'delta' is the elapsed time since the previous frame.
#func _process(delta):
#	pass


func _on_TextureButton_pressed():
	$TextureButton.texture_normal = ("res://sprits/messir/mes-blush.png")
	yield(get_tree().create_timer(1.0), "timeout")
	$TextureButton.texture_normal = old_texture
