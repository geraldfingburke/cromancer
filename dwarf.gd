extends Area2D

var dialog = {
	"branches": [
		{
			"message": "I've been trying to get rid of my soul for years",
			"choices": {
				"confirm" : "Sweet!",
				"deny" : "What?"
			}
		},
		{
			"message" : "I'm an atheist. I would love nothing more than to stop existing\nBut I was cursed by a non-atheist witch\nHer curse gave me a soul and locked it with a password\nYou have to guess the password",
			"choices": {
				"confirm" : "Is it this?",
				"deny" : "That's dumb"
			}
		},
		{
			"message" : "No, that isn't it. I can think it, but I can't say it. If only you could read minds. With the spell that Lt. Surge has. Go get that spell and come back.",
			"choices" : {
				"confirm" : "Lt. Who?",
				"deny" : "Dr. Pepper?"
			}
		},
		{
			"message" : "Sweet! I cannot wait to stop existing forever. Eternity only works on paper, man.",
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
