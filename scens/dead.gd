extends Node2D


# Declare member variables here. Examples:
# var a = 2
# var b = "text"


# Called when the node enters the scene tree for the first time.
func _ready():
	$ColorRect.visible = true
	$Tw.interpolate_property($ColorRect, "modulate:a", 1, 0, 3.0)
	$Tw.start()
	yield(get_tree().create_timer(3.0), "timeout")
	$ColorRect.visible = false

# Called every frame. 'delta' is the elapsed time since the previous frame.
#func _process(delta):
#	pass




func _on_replay_pressed():
	yield(get_tree().create_timer(1.0), "timeout")
	get_tree().change_scene("res://scens/g-gammee.tscn")

