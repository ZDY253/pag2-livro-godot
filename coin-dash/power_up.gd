extends Area2D


var screensize = Vector2.ZERO

func pickup():
	$CollisionShape2D.set_deferred("disabled", true)
	queue_free()


func _on_life_timer_timeout() -> void:
	queue_free()
