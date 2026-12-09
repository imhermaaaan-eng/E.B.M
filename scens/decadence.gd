extends Node2D


# Declare member variables here. Examples:
# var a = 2
# var b = "text"


# Called when the node enters the scene tree for the first time.
func _ready():
	yield(get_tree().create_timer(2.0), "timeout")
	$Tween.interpolate_property($ColorRect2, "modulate:a", 1, 0, 3.0)
	$Tween.start()
	yield(get_tree().create_timer(4.0), "timeout")
	$ColorRect/messr.rect_size = Vector2(550, 680)
	$ColorRect/messr.rect_position = Vector2(650, 168)
	yield(get_tree().create_timer(2.0), "timeout")
	$ColorRect/messr2.visible = true
	$ColorRect/messr.visible = false
	$Label.text = "I           THIS VINYL RECORD"
	$Label2.visible = true
	yield(get_tree().create_timer(4.0), "timeout")
	$ColorRect/messr2.visible = false
	$ColorRect/messr.visible = true
	yield(get_tree().create_timer(2.0), "timeout")
	$Tween.interpolate_property($ColorRect/messr, "modulate:a", 1, 0, 2.0)
	$Tween.interpolate_property($Label2, "modulate:a", 1, 0, 2.0)
	$Tween.interpolate_property($Label, "modulate:a", 1, 0, 2.0)
	$Tween.start()
	yield(get_tree().create_timer(2.0), "timeout")
	$Tween.interpolate_property($ColorRect, "modulate:a", 1, 0, 2.0)
	$Tween.start()
	yield(get_tree().create_timer(3.0), "timeout")
	$Label.text = "I found it in one of the abandoned factories!"
	$Tween.interpolate_property($Label, "modulate:a", 0, 1, 2.0)
	$Tween.start()
	yield(get_tree().create_timer(3.0), "timeout")
	get_tree().change_scene("res://scens/bd.tscn")
#func _process(delta):
#	pass
