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
	$playr.position = Vector2(200, 450)




func _on_Area2D2_body_entered(body):
	$playr.position = Vector2(1100, 450)


func _on_AreaButton_body_entered(body):
	$Path2D/PathFollow2D/TextureButton.visible = false
	if $"mes-port/AnimatedSprite".animation in ["an-tell", "an-s"]:
		return
	$"mes-port/AnimatedSprite".play("say")
	$"mes-port/Label".text = "Oh? Really?"
	yield(get_tree().create_timer(3.0), "timeout")
	if $"mes-port/AnimatedSprite".animation != "say":
		return
	$"mes-port/Label".text = "Take this"
	yield(get_tree().create_timer(3.0), "timeout")
	$"mes-port/Label".text = ""
	$"mes-port/AnimatedSprite".play("irritated")
	yield(get_tree().create_timer(25.0), "timeout")
	if $"mes-port/Label".text != "" or $"mes-port/AnimatedSprite".animation != "irritated":
		return
	$"mes-port/AnimatedSprite".play("say")
	$"mes-port/Label".text = "Amazing! You so stubborn"
	yield(get_tree().create_timer(3.0), "timeout")
	$"mes-port/Label".text = "We can speed up your capitulation"
	yield(get_tree().create_timer(3.0), "timeout")
	$"mes-port/AnimatedSprite".play("irritated")
	$Tween.interpolate_property($"mes-port/TextureRect2", "modulate:a", 0, 1, 1.0)
	$Tween.interpolate_property($"mes-port/AnimatedSprite2", "modulate:a", 0, 1, 1.0)
	$Tween.start()
	yield(get_tree().create_timer(2.0), "timeout")
	$"mes-port/AnimatedSprite2".play("чсчс")
	yield(get_tree().create_timer(2.0), "timeout")
	$"mes-port/AnimatedSprite".play("say")
	$"mes-port/Label".text = "Give up"
	yield(get_tree().create_timer(2.0), "timeout")
	$"mes-port/AnimatedSprite".play("irritated")
	$"mes-port/Label".text = ""
	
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


func _on_arch2_body_entered(body):
	set_physics_process(false)
	get_tree().change_scene("res://scens/dead.tscn")


func _on_gregre_body_entered(body):
	set_physics_process(false)
	get_tree().change_scene("res://scens/dead.tscn")


func _on_gfdg_body_entered(body):
	set_physics_process(false)
	get_tree().change_scene("res://scens/dead.tscn")


func _on_fgfdsg_body_entered(body):
	set_physics_process(false)
	get_tree().change_scene("res://scens/dead.tscn")


func _on_teryrg_body_entered(body):
	$Path2D4/grgfdg/TextureButton.visible = false
	$"mes-port/AnimatedSprite".play("an-tell")
	yield(get_tree().create_timer(2.0), "timeout")
	$"mes-port/Label".text = "WHAT..? So...Rude"
	yield(get_tree().create_timer(3.0), "timeout")
	$"mes-port/Label".text = "I DONT NEED RUDE VINYL."
	yield(get_tree().create_timer(3.0), "timeout")
	$"mes-port/Label".text = "AUF WIEDERSEHEN!!!!"
	yield(get_tree().create_timer(3.0), "timeout")
	$"mes-port/Label".text = ""
	$"mes-port/AnimatedSprite".play("an-s")
	$ColorRect.visible = true
	$Tween.interpolate_property($ColorRect, "modulate:a", 0, 1, 1.0)
	$Tween.start()


