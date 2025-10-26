extends Area2D

var dialog = {
	"branches": [
		{
			"message": "Hello! The name is Monty!",
			"choices": {
				"confirm" : "Hi Monty!",
				"deny" : "What do you want from me?"
			}
		},
		{
			"message" : "There are three chests here. Two of them are mimics, the other contains a spell that will make you very lucky.",
			"choices": null
		},
		{
			"message" : "I'll show you a mimic. You can either stick with that chest or switch. The choice is yours.",
			"choices" : {
				"confirm" : "Switch",
				"deny" : "Stay"
			}
		},
		{
			"message" : "Too bad, kid. You know what mimics eat, don't you?",
			"choices" : {
				"confirm" : "Oh, no...",
				"deny" : "Not Good..."
			}
		},
		{
			"message" : "Great job! Although I'd say you were already pretty lucky. Here's your spell",
			"choices" : null
		}
	]
}


# Quest Stages
# 0 - Greeting
# 1 - Rules
# 2 - Switch or stay
# 3 - Lose
# 4 - Win
@export_range(0, 3) var quest_stage = 0

@onready var game_manager = get_tree().root.get_child(0)

func interact():
	match quest_stage:
		0:
			game_manager.open_dialog(dialog["branches"][0])
		1:
			game_manager.open_dialog(dialog["branches"][1])
		2:
			game_manager.open_dialog(dialog["branches"][2])
		3:
			game_manager.open_dialog(dialog["branches"][3])
		4:
			game_manager.open_dialog(dialog["branches"][4])
		_:
			pass
