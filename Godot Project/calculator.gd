extends Control

func _ready() -> void:
	for row in %ButtonsRows.get_children():
		for child in row.get_children():
			child.pressed.connect(_handle_button.bind(child.text))

func _handle_button(value : String):
	match value:
		"1", "2", "3", "4", "5", "6", "7", "8", "9", "X", "E", "0":
			%ScreenDisplay.text += value
		"+":
			pass
		"-":
			pass
		"×":
			pass
		"÷":
			pass
		";":
			pass
		"±":
			pass
		"%":
			pass
		"()":
			pass
		"=":
			pass
		"C":
			pass
		"CE":
			%ScreenDisplay.text = ""
