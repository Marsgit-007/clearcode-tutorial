extends Node2D
class_name Level_Parent

var laser_scene = preload("res://scenes/projectiles/laser.tscn")
var grenade_scene = preload("res://scenes/projectiles/grenade.tscn")
var item_scene = preload("res://scenes/items/item.tscn")


func _ready():
	for container in get_tree().get_nodes_in_group("Container"):
		container.connect("open", on_container_opened)
	for scout in get_tree().get_nodes_in_group("scouts"):
		scout.connect("laser", on_scout_laser)


func on_container_opened(pos, direction):
	var item = item_scene.instantiate()
	item.position = pos
	item.direction = direction
	$Items.call_deferred("add_child", item)
	

func _on_player_laser(pos, player_direction) -> void:
	create_laser(pos, player_direction)


func create_laser(pos, direction):
	var laser = laser_scene.instantiate()
	laser.position = pos
	laser.rotation_degrees = rad_to_deg(direction.angle()) + 90
	laser.direction = direction
	# 3. I want to add the laser instance to a node2d
	$Projectiles.add_child(laser)
	

func _on_player_grenade(pos,player_direction) -> void:
	var grenade = grenade_scene.instantiate() as RigidBody2D
	grenade.position = pos
	grenade.linear_velocity = player_direction * grenade.speed
	$Projectiles.add_child(grenade)
	
	
func on_scout_laser(pos, direction):
	create_laser(pos, direction)
	
	
