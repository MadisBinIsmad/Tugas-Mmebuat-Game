extends Label

@onready var timer: Timer = $Timer

var countdown: int = 15

# Called when the node enters the scene tree for the first time.
func UpdateLabelText() -> void:
	text = str(countdown)

func _ready() -> void:
	UpdateLabelText()
	timer.start()
	timer.wait_time = 1 
	timer.autostart = true	
	

func _on_timer_timeout() -> void:
	if countdown > 0:
		countdown -= 1
		UpdateLabelText()
	else:
		timer.stop()
		Controller.reset_coin()
		get_tree().reload_current_scene()
		
	
