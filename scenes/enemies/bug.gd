extends CharacterBody2D

var player_nearby_fatal = false
var player_noticed = false


var health: int = 30
var invulnerable: bool = false

func _process(_delta):
	
	if player_noticed == true:
		look_at(Globals.player_pos)
		print("player noticed")
		var move_direction: Vector2 = (Globals.player_pos - position).normalized()
		velocity = move_direction*400
		
		move_and_slide()
		
	
	if player_nearby_fatal == true:
		
		print("player nearby fatal!")
		

			
func _on_attack_area_body_entered(_body) -> void:
	player_nearby_fatal = true
	$AnimatedSprite2D.play("attacking")

func _on_attack_area_body_exited(_body) -> void:
	player_nearby_fatal = false
	$AnimatedSprite2D.play("walking", 1.0, false)
	
func _on_notice_area_body_entered(_body) -> void:
	player_noticed = true
	$AnimatedSprite2D.play("walking", 1.0, false)
	
func _on_notice_area_body_exited(_body) -> void:
	player_noticed = false
	$AnimatedSprite2D.stop()



func _on_invulnerable_timeout() -> void:
	invulnerable = false
	$AnimatedSprite2D.material.set_shader_parameter("progress",0)

func hit():
	if not invulnerable:
		print("damage to bug")
		invulnerable = true
		$timers/Invulnerable.start()
		health -= 10
		
		$AnimatedSprite2D.material.set_shader_parameter("progress",1)
	if health <= 0:
		queue_free()
	
	


func _on_animated_sprite_2d_animation_finished() -> void:
	if player_nearby_fatal:
		Globals.health -= 10
		$timers/AttackTimer.start()


func _on_attack_timer_timeout() -> void:
	$AnimatedSprite2D.play("attacking")
