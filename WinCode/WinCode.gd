extends Node

@export var star1: TextureRect
@export var star2: TextureRect
@export var star3: TextureRect
@export var star4: TextureRect
@export var star5: TextureRect
@export var banner: Label

var selectedCode: String
var htmlBase = "https://segsedu.w3.uvm.edu/agrotek/node/add/score?edit[field_score_stars][widget][0][value]="
var htmlPostStars = "&edit[field_score_points][widget][0][value]="
var htmlPostScore = "&edit[field_score_chapter][widget][0][target_id]="
var gameNumber = 7


var code: String
var starScore = 0

func _generateCode(starCount: int, score: int) -> String:
	selectedCode = htmlBase + str(starCount) + htmlPostStars + str(score) + htmlPostScore + str(gameNumber)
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
		$Code2.text = "Did not recieve a passing Score, try again";
		$Button2.visible = false
		#$Code2.visible = false
		pass
	
	banner.text = "Star Score: " + str(starScore) + "/5"


func _on_button_2_pressed() -> void:
	DisplayServer.clipboard_set(code)
