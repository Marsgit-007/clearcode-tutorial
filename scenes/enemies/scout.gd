extends CharacterBody2D

var player_nearby = false
var can_laser: bool = true
var right_gun_use: bool = true
signal laser(pos, direction)

var health: int = 30
var invulnerable: bool = false

func _process(_delta):
	if player_nearby == true:
		look_at(Globals.player_pos)
		if can_laser:
			var laser_position = $LaserSpawnPositions.get_child(right_gun_use)
			right_gun_use = not right_gun_use
			var pos: Vector2 = laser_position.global_position
			var direction: Vector2 = (Globals.player_pos - position).normalized()
			laser.emit(pos, direction)
			can_laser = false
			$LaserCoolDown.start()
		


func _on_attack_area_body_entered(_body) -> void:
	player_nearby = true

func _on_attack_area_body_exited(_body) -> void:
	player_nearby = false


func _on_laser_cool_down_timeout() -> void:
	can_laser = true # Replace with function body.



func hit():
	if not invulnerable:
		print("damage to scout")
		health -= 10
		invulnerable = true
		$Invulnerable.start()
		$Sprite2D.material.set_shader_parameter("progress",1)
	if health <= 0:
		queue_free()


func _on_invulnerable_timeout() -> void:
	invulnerable = false
	$Sprite2D.material.set_shader_parameter("progress",0)
