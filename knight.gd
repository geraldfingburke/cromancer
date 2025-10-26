extends Area2D

var dialog = {
	"branches": [
		{
			"message": "Only a warrior capable of defeating me in battle can have my soul.",
			"choices": {
				"confirm" : "En garde!",
				"deny" : "That's scary!"
			}
		},
		{
			"message" : "The knight gets into a pose that suggests he's ready for anything",
			"choices": {
				"confirm" : "Strike Left",
				"deny" : "Strike Right"
			}
		},
		{
			"message" : "Your blow misses and you feel his blade sink into your gut",
			"choices" : {
				"confirm" : "Why?",
				"deny" : "You suck, so hard..."
			}
		},
		{
			"message" : "You find a hole in his defense. He drops to one knee. 'You have defeated me, great warrior. My soul is yours'",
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
