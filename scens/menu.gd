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
	$TextureButtonblushed.visible = true 
	yield(get_tree().create_timer(2.0), "timeout")
	$TextureButtonblushed.visible = false


func _on_play_pressed():
	pass # Replace with function body.


func _on_settings_pressed():
	$TextureButton.visible = false


func _on_credits_pressed():
	pass # Replace with function body.


func _on_exit_pressed():
	pass # Replace with function body.


func _on_soundslider_value_changed(value):
	AudioServer.set_bus_volume_db(0, value * 40 - 40)
