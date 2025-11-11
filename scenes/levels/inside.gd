extends Level_Parent




func _on_exit_gate_area_body_entered(_body) -> void:
	var tween = create_tween()
	tween.tween_property($player,"speed", 0, 0.5)
	#get_tree().change_scene_to_file("res://scenes/levels/outside.tscn")
	TransitionLayer.change_scene("res://scenes/levels/outside.tscn")
