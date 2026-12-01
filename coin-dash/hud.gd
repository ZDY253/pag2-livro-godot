extends CanvasLayer

signal start_game

func update_score(value):
	$MarginContainer/score.text = str(value)
	
func update_timer(value):
	$MarginContainer/timer.text = str(value)
	
func show_menssage(text):
	$Menssage.text = text
	$Menssage.show()
	$Timer.start()
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_timer_timeout() -> void:
	$Menssage.hide()




func _on_button_pressed() -> void:
	$StartButton.hide()
	$Menssage.hide()
	start_game.emit()
	
func show_game_over():
	show_menssage("Game Over")
	await $Timer.timeout
	$StartButton.show()
	$Menssage.text = "Coin Dash!"
	$Menssage.show()
