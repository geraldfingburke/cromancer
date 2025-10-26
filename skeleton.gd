extends Area2D

var dialog = {
	"branches": [
		{
			"message": "My soul? Sure. I'm not using it. But I'm bored to tears. Play me for it?",
			"choices": {
				"confirm" : "Sure!",
				"deny" : "What's the game?"
			}
		},
		{
			"message" : "It's blackjack, but to win, you have to pull blackjack on the first draw",
			"choices": {
				"confirm" : "Let's do this thing!",
				"deny" : "I'm good. My dad was a gambling skeleton. Too eery."
			}
		},
		{
			"message" : "Are you here to try again?",
			"choices" : {
				"confirm" : "I guess so",
				"deny" : "I'm better than this"
			}
		},
		{
			"message" : "Good job! You can have my soul, weirdo. Thanks for playing with me.",
			"choices" : null
		}
	]
}


# Quest Stages
# 0 - You have not spoken to the quest giver
# 1 - You have spoken to the quest giver, but have not played their game
# 2 - You have played and lost their game
# 3 - You have won their game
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
		_:
			pass
