extends CanvasLayer

func _process(delta):
	
	if Input.is_action_just_pressed("inventory"):
		$SelectorWheel.show()
	elif Input.is_action_just_released("inventory"):
		var tool = $SelectorWheel.close()
		$Label.text = "Player equipou: " + tool
