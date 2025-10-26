extends Area2D

var dialog = {
	"branches": [
		{
			"message": "It's an endless, gaping chasm",
			"choices": {
				"confirm" : "*Throw myself in*",
				"deny" : "*Don't throw myself in*"
			}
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
		_:
			pass
