extends Node

var selectedCode: String
var htmlBase = "https://www.agroTek.com/game?s="
var prefix = "AGRO"

var code: String

func _generateCode(score: int) -> String:
	selectedCode = htmlBase + prefix + "-" + str(score)
	return selectedCode

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	if PointManager.points > 100000:
		code = _generateCode(PointManager.points)
		$Code.text = code;
	else :
		$Code.text = "Not high enough score, try again";
		$Button2.visible = false
	pass


func _on_button_2_pressed() -> void:
	DisplayServer.clipboard_set(code)
