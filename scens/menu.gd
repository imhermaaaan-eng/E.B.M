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
	$ColorRect2.visible = true
	$Tween.interpolate_property($ColorRect2, "modulate:a", 1, 0, 2.0)
	$Tween.start()
	yield(get_tree().create_timer(2.0), "timeout")
	get_tree().change_scene("res://scens/decadence.tscn")


func _on_settings_pressed():
	$TextureButton.visible = false
	$PanelContainer.visible = true
	$SOUND.visible = true
	$panelcross.visible = true
	$soundslider.visible = true


func _on_credits_pressed():
	$TextureButton.visible = false
	$PanelContainer.visible = true
	$cr_texxt.visible = true
	$panelcross.visible = true


func _on_exit_pressed():
	pass # Replace with function body.


func _on_soundslider_value_changed(value):
	if value == 0:
		$soundslider/procent.text = "0%"
		AudioServer.set_bus_volume_db(0, -80)
	if value == 25:
		$soundslider/procent.text = "25%"
		AudioServer.set_bus_volume_db(0, -30)
	if value == 50:
		$soundslider/procent.text = "50%"
		AudioServer.set_bus_volume_db(0, -15)
	if value == 75:
		$soundslider/procent.text = "75%"
		AudioServer.set_bus_volume_db(0, -10)
	if value == 100:
		$soundslider/procent.text = "100%"
		AudioServer.set_bus_volume_db(0, 0)


func _on_panelcross_pressed():
	$TextureButton.visible = true
	$PanelContainer.visible = false
	$SOUND.visible = false
	$panelcross.visible = false
	$soundslider.visible = false
	$cr_texxt.visible = false
