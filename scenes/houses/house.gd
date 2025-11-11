extends Area2D

signal player_entered
signal player_exitted

func _on_body_entered(_body) -> void:
	player_entered.emit()





func _on_body_exited(_body) -> void:
	player_exitted.emit()
