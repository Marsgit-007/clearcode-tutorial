extends CharacterBody2D

signal laser(pos,player_direction)
signal grenade(pos, player_direction)


var can_laser: bool=true
var can_grenade: bool=true

@export var max_speed: int = 500
var speed: int = max_speed

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta):
	#input
	var direction = Input.get_vector("left", "right", "up", "down")
	velocity = direction*speed
	move_and_slide()
	
	Globals.player_pos = global_position
	
	
	look_at(get_global_mouse_position())
	
	#laser shooting
	if Input.is_action_pressed("primary action") and can_laser and Globals.laser_amount > 0:
		Globals.laser_amount -= 1
		$GPUParticles2D.emitting = true
		# Randomly selected a marker2d  for the laser
		var laser_markers = $LaserStartPositions.get_children()
		var selected_laser = laser_markers[randi() % laser_markers.size()]
		var player_direction = (get_global_mouse_position() - position).normalized()
		can_laser = false
		$Timer.start()
		#emit position
		
		laser.emit(selected_laser.global_position, player_direction)

		
		
	
	if Input.is_action_pressed("secondary action") and can_grenade and Globals.grenade_amount > 0:
		Globals.grenade_amount -= 1
		
		var grenade_position = $LaserStartPositions/Marker2D
		var pos = grenade_position.global_position
		var player_direction = (get_global_mouse_position() - position).normalized()
		can_grenade = false
		$GrenadeReloadTimer.start()
		grenade.emit(pos,player_direction)


func _on_timer_timeout() -> void:
	can_laser = true # Replace with function body.


func _on_grenade_reload_timer_timeout() -> void:
	can_grenade = true # Replace with function body.
	
func hit():
	Globals.health -= 10
	
