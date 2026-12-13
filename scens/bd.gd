extends Node2D


# Declare member variables here. Examples:
# var a = 2
# var b = "text"


# Called when the node enters the scene tree for the first time.
func _ready():
	$Tween.interpolate_property($Label, "modulate:a", 0, 1, 2.0)
	$Tween.start()


# Called every frame. 'delta' is the elapsed time since the previous frame.
#func _process(delta):
#	pass


func _on_Area2D_body_exited(body):
	$Tween.interpolate_property($KinematicBody2D, "position:y", $KinematicBody2D.position.y, 477, 1.5)
	$Tween.start()


func _on_Area22_body_entered(body):
	$Tween.interpolate_property($Label2, "modulate:a", 0, 1, 2.0)
	$Tween.start()
	yield(get_tree().create_timer(2.5), "timeout")
	get_tree().change_scene("res://scens/FINAL GMAE(ALMOST).tscn")
