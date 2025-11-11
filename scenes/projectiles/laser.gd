extends Area2D

@export var speed: int=1000
var direction = 0


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$self_destruct_timer.start()
	


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	position += direction*speed*delta


func _on_body_entered(body) -> void:

	#if body.has_method("hit"):
	if "hit" in body:
		body.hit()

	queue_free()


func _on_self_destruct_timer_timeout() -> void:
	queue_free()
