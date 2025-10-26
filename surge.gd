extends Area2D

@export_range(0, 3) var quest_stage = 0

var dialog = {
	"branches": [
		{
			"message": "I'm literally just Lt. Surge from the Pokemon Games. Come at me Nintendo. \nOh, solve this puzzle. Flip all the switches or something. I'll give you a spell.",
			"choices": null
		},
		{
			"message": "Good job. You did it. You solved a puzzle so easy it wasn't even a puzzle. \nLike the time I put those switches under those trash cans and you just had to click each one until the door opened.",
			"choices": null
		}
	]
  }

@onready var game_manager = get_tree().root.get_child(0)

func interact():
	match quest_stage:
		0:
			game_manager.open_dialog(dialog["branches"][0])
		1:
			game_manager.open_dialog(dialog["branches"][1])
			game_manager.mind_control_flag = true
		_:
			pass
