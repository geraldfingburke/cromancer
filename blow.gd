extends Area2D

var dialog = {
	"branches": [
		{
			"message": "I've designed this sokoban puzzle. But really it's an exploration of self as it relates to Eastern Spritualism and the fallout of the nuclear age.",
			"choices": {
				"confirm" : "Solve it",
				"deny" : "Have fun with it"
			}
		},
		{
			"message" : "You didn't understand my game at all",
			"choices": {
				"confirm" : "I was just trying to have fun by playing a game",
				"deny" : "The Looker was better"
			}
		},
		{
			"message" : "You solved it? Oh well. I'm working on a programming language that will make it so no one can ever play my games.",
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
		_:
			pass
