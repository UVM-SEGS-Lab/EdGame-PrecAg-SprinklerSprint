extends Node

@export var star1: TextureRect
@export var star2: TextureRect
@export var star3: TextureRect
@export var star4: TextureRect
@export var star5: TextureRect
@export var banner: Label

var selectedCode: String
var htmlBase = "https://segsedu.w3.uvm.edu/"
var prefix = "ATPA"
var gameNumber = 5

var code: String
var starScore = 0

func _generateCode(starCount: int, score: int) -> String:
	var letter
	if starCount == 3:
		letter = "A"
	elif starCount == 4:
		letter = "B"
	elif starCount == 5:
		letter = "C"
	
	selectedCode = htmlBase + prefix + str(gameNumber) + "-" + str(score) + "-" + letter
	return selectedCode

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	
	var combinedScore = PointManager.get_points()
	
	if combinedScore >= 290000:
		starScore = 5
	elif combinedScore >= 205000:
		starScore = 4
	elif combinedScore >= 135000:
		starScore = 3
	elif combinedScore >= 80000:
		starScore = 2
	elif combinedScore >= 40000:
		starScore = 1
	else :
		starScore = 0
	
	var starArray = [star1, star2, star3, star4, star5]
	var count = 0
	for star in starArray:
		count += 1
		if count > starScore:
			star.self_modulate = Color.BLACK
	
	if(starScore >= 3):
		code = _generateCode(int (starScore), int(combinedScore))
		$Code.text = code;
	else:
		$Code.text = "Did not recieve a passing Score, try again";
		$Button2.visible = false
		$Code2.visible = false
		pass
	
	banner.text = "Star Score: " + str(starScore) + "/5"


func _on_button_2_pressed() -> void:
	DisplayServer.clipboard_set(code)
