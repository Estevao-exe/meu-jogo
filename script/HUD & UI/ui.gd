extends CanvasLayer

func _process(_delta):
	
	if Input.is_action_just_pressed("inventory"):
		$SelectorWheel.show()
	elif Input.is_action_just_released("inventory"):
		$SelectorWheel.hide()

	if $SelectorWheel.visible and Input.is_action_just_pressed("whall_selector"):
		var tool = $SelectorWheel.close()
		$Label.text = "Player equipou: " + tool
