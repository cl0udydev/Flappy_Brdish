extends Node2D

@export var pipeScene: PackedScene	

func _process(_delta: float) -> void:
	$Timer.wait_time = Gamemanager.spawnSpeed

func _on_timer_timeout() -> void:
	if Gamemanager.isGameOver:
		return
	var pipe = pipeScene.instantiate()
	pipe.position.y = randf_range(-50, 50)
	add_child(pipe)
	
