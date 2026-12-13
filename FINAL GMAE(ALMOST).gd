extends Node2D


# Declare member variables here. Examples:
# var a = 2
# var b = "text"


# Called when the node enters the scene tree for the first time.
func _ready():
	yield(get_tree().create_timer(2.0), "timeout")
	$AnimatedSprite.play("SM")
	$Tween.interpolate_property($Label, "modulate:a", 0, 1, 1.0)
	$Tween.start()
	yield(get_tree().create_timer(3.0), "timeout")
	$AnimatedSprite.play("default")
	yield(get_tree().create_timer(0.5), "timeout")
	$Tween.interpolate_property($dis, "modulate:a", 0, 1, 1.0)
	$Tween.interpolate_property($agr, "modulate:a", 0, 1, 1.0)
	$Tween.start()
# Called every frame. 'delta' is the elapsed time since the previous frame.
#func _process(delta):
#	pass


func _on_dis_pressed():
	$agr
	$AnimatedSprite.play("SM")
	$Label.text = ".....OKAY"
	yield(get_tree().create_timer(2.0), "timeout")
	$AnimatedSprite.play("idc")
	$ColorRect2.visible = true
	$Tween.interpolate_property($ColorRect2, "modulate:a", 0, 1, 3.0)
	$Tween.start()
	yield(get_tree().create_timer(3.0), "timeout")
	get_tree().change_scene("res://scens/g-gammee.tscn")

func _on_agr_pressed():
	$AnimatedSprite.play("SM")
	$Label.text = "Smart choise!))"
	$ColorRect2.visible = true
	yield(get_tree().create_timer(1.0), "timeout")
	$AnimatedSprite.play("idc")
	$Tween.interpolate_property($ColorRect2, "modulate:a", 0, 1, 3.0)
	$Tween.start()
	yield(get_tree().create_timer(4.0), "timeout")
	get_tree().change_scene("res://scens/dead.tscn")
