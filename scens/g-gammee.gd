extends Node2D
var velocity = Vector2.ZERO

# Declare member variables here. Examples:
# var a = 2
# var b = "text"


# Called when the node enters the scene tree for the first time.
func _ready():
	yield(get_tree().create_timer(2.0), "timeout")
	$"mes-port/Label".text = "Dont be silly darling"
	$"mes-port/AnimatedSprite".play("say")
	yield(get_tree().create_timer(5.0), "timeout")
	$"mes-port/Label".text = "Come here!1!"
	yield(get_tree().create_timer(3.0), "timeout")
	$"mes-port/Label".text = ""
	$"mes-port/AnimatedSprite".play("irritated")
# Called every frame. 'delta' is the elapsed time since the previous frame.
#func _process(delta):
#	pass


func _on_Area2D_body_entered(body):
	$osi.position = Vector2(200, 450)




func _on_Area2D2_body_entered(body):
	$osi.position = Vector2(1100, 450)


func _on_AreaButton_body_entered(body):
	$Path2D/PathFollow2D/TextureButton.visible = false
	$"mes-port/AnimatedSprite".play("say")
	$"mes-port/Label".text = "Oh? Really?"
	yield(get_tree().create_timer(3.0), "timeout")
	$"mes-port/Label".text = "Take this"
	yield(get_tree().create_timer(3.0), "timeout")
	$"mes-port/AnimatedSprite".play("irritated")


func _on_Areach1_body_entered(body):
	set_physics_process(false)
	get_tree().change_scene("res://scens/dead.tscn")


func _on_Areach2_body_entered(body):
	set_physics_process(false)
	get_tree().change_scene("res://scens/dead.tscn")


func _on_Areashesterenok_body_entered(body):
	set_physics_process(false)
	get_tree().change_scene("res://scens/dead.tscn")


func _on_znakarea_body_entered(body):
	set_physics_process(false)
	get_tree().change_scene("res://scens/dead.tscn")
