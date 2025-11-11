extends PathFollow2D

var player_near: bool = false

@onready var line1: Line2D = $Turret/RayCast2D/Line2D
@onready var line2: Line2D = $Turret/RayCast2D2/Line2D2

func fire():
	if player_near:
		Globals.health -= 10

func _ready() -> void:
	line2.add_point($Turret/RayCast2D2.target_position)
	


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	progress_ratio += 0.02*delta
	if player_near:
		$Turret.look_at(Globals.player_pos)



func _on_area_2d_body_entered(_body):
	player_near = true
	$AnimationPlayer.play("LaserLoad")


func _on_area_2d_body_exited(_body):
	player_near = true
	$AnimationPlayer.stop()
	line1.width = 0
	line2.width = 0
	
