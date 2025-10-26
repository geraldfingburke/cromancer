extends Node2D

@onready var ui = $Character/Camera2D/UI
@onready var skeleton = $Skeleton
@onready var surge = $SwitchPuzzle/Surge
@onready var switch_puzzle = $SwitchPuzzle
@onready var monty = $MontyHallPuzzle/Monty
@onready var monty_hall_puzzle = $MontyHallPuzzle
@onready var chests = [$MontyHallPuzzle/Chest1, $MontyHallPuzzle/Chest2, $MontyHallPuzzle/Chest3]
@onready var blow = $SokobanPuzzle/Blow
@onready var luck_spell = $Character/Camera2D/UI/LuckSpell
@onready var esp_spell = $Character/Camera2D/UI/ESPSpell
@onready var mind_control_spell = $Character/Camera2D/UI/MindControlSpell
@onready var skeleton_soul = $Character/Camera2D/UI/Skeleton
@onready var knight_soul = $Character/Camera2D/UI/Knight
@onready var dwarf_soul = $Character/Camera2D/UI/Dwarf
@onready var knight = $Knight
@onready var dwarf = $Dwarf
@onready var guess_box = $Character/Camera2D/UI/LineEdit
@onready var chasm = $Chasm
@onready var master = $Master
@onready var game_panel = $Character/Camera2D/UI/GameEndPanel

@onready var mimic_sprite = preload("res://0x72_DungeonTilesetII_v1.7/frames/chest_mimic_open_anim_f2.png")

@export var spells = {
	"luck" : "This spell makes you feel very lucky",
	"esp" : "This spell grants you the power to peer into someone's mind",
	"mind_control" : "This spell allows you to force someone to make a decision"
}
@export var luck_spell_flag = false
@export var esp_spell_flag = false
@export var mind_control_flag = false

@export var skeleton_flag = false
@export var knight_flag = false
@export var dwarf_flag = false

var deaths = {
	"monty" : "You got eaten by a mimic.\nYour master slays the mimic and reanimates your corpse.\nBack to work.",
	"blow" : "You were killed by an American game developer that is not a depiction of any real game developer. \nAny allegations that Jonathan Blow is a serial killer are completely unfounded.\nYour master brings you back to life and there is no way to prove that Jonathan Blow will kill again.",
	"knight" : "That 'knight' that just wrecked you was a cosplayer that died eating a hot dog at a convention\nYou should be ashamed\nYour master was for sure\nYou're lucky she resurrected you",
	"chasm" : "You leap into the chasm\nYou die\nDoesn't matter, your master is the greatest necromancer\nShe resurrects you and sends you back out for souls",
	"master" : "You did what you were asked\nSure you could have done a better job. That's why your master kills you.\nShe puts you in storage until she needs more souls\nWhich is just about now..."
}

var playing_monty_hall = false
var dueling = false
var guessing = false

var active_node

func _ready():
	await get_tree().create_timer(10).timeout
	game_panel.visible = false

func open_dialog(dialog = {}):
	ui.open_dialog(dialog)

func close_dialog():
	ui.close_dialog()

func interact_with_node(node):
	match node:
		"skeleton":
			skeleton.interact()
			active_node = skeleton
		"surge":
			surge.interact()
			active_node = surge
			if surge.quest_stage == 1:
				esp_spell_flag = true
				esp_spell.visible = true
		"monty":
			monty.interact()
			active_node = monty
		"chest1":
			if monty.quest_stage == 1:
				playing_monty_hall = true
				monty.quest_stage = 2
				monty.interact()
				active_node = chests[0]
				chests[2].find_child("Sprite2D").texture = mimic_sprite
		"chest2":
			if monty.quest_stage == 1:
				playing_monty_hall = true
				monty.quest_stage = 2
				monty.interact()
				active_node = chests [1]
				chests[2].find_child("Sprite2D").texture = mimic_sprite
		"chest3":
			if monty.quest_stage == 1:
				playing_monty_hall = true
				monty.quest_stage = 2
				monty.interact()
				active_node = chests [2]
				chests[1].find_child("Sprite2D").texture = mimic_sprite
		"blow":
			blow.interact()
			active_node = blow
		"knight":
			knight.interact()
			active_node = knight
		"dwarf":
			dwarf.interact()
			active_node = dwarf
		"chasm":
			chasm.interact()
			active_node = chasm
		"master":
			if skeleton_flag and knight_flag and dwarf_flag:
				master.quest_stage = 1
			master.interact()
			active_node = master

func flip_switch(switch):
	switch_puzzle.throw_switch(switch)

func _on_confirm_button_button_down() -> void:
	if active_node == skeleton:
		match skeleton.quest_stage:
			0:
				skeleton.quest_stage = 1
				skeleton.interact()
			1, 2:
				var rand = randi() % 21 + 1
				if luck_spell_flag:
					rand = 21
				ui.open_popup(rand)
				if rand == 21:
					skeleton.quest_stage = 3
					skeleton_flag = true
					skeleton_soul.visible = true
					skeleton.interact()
				else:
					skeleton.quest_stage = 2
					skeleton.interact()
	if active_node == monty:
		match monty.quest_stage:
			0:
				monty.quest_stage = 1
				monty.interact()
			3:
				trigger_game_over(deaths["monty"])
	if active_node == chests[0] or active_node == chests[1] or active_node == chests[2]:
		if active_node == chests[0]:
			monty.quest_stage = 3
			monty.interact()
			chests[1].find_child("Sprite2D").texture = mimic_sprite
			active_node = monty
		elif active_node == chests[1]:
			monty.quest_stage = 4
			monty.interact()
			playing_monty_hall = false
			active_node = monty
			for chest in chests:
				chest.queue_free()
			luck_spell_flag = true
			luck_spell.visible = true
			playing_monty_hall = false
		else:
			monty.quest_stage = 4
			monty.interact()
			playing_monty_hall = false
			active_node = monty
			for chest in chests:
				chest.queue_free()
			luck_spell_flag = true
			luck_spell.visible = true
			playing_monty_hall = false
	if active_node == blow:
		match blow.quest_stage:
			0:
				blow.quest_stage = 2
				blow.interact()
				mind_control_flag = true
				mind_control_spell.visible = true
			1:
				trigger_game_over(deaths["blow"])
	if active_node == knight:
		match knight.quest_stage:
			0:
				knight.quest_stage = 1
				knight.interact()
				dueling = true
			1:
				var rand = randi() % 5 + 1
				if rand == 5 or mind_control_flag == true:
					knight.quest_stage = 3
					knight.interact()
					knight_flag = true
					knight_soul.visible = true
					dueling = false
				else:
					knight.quest_stage = 2
					knight.interact()
			2:
				trigger_game_over(deaths["knight"]) 
	if active_node == dwarf:
		match dwarf.quest_stage:
			0:
				dwarf.quest_stage = 1
				dwarf.interact()
				guessing = true
				guess_box.visible = true
			1:
				if guess_box.text == 'tree' or esp_spell_flag:
					dwarf.quest_stage = 3
					dwarf.interact()
					dwarf_flag = true
					dwarf_soul.visible = true
					guessing = false
					guess_box.visible = false
				else:
					dwarf.quest_stage = 2
					dwarf.interact()
					guess_box.visible = false
					guessing = false
			2:
				ui.close_dialog()
				guess_box.visible = false
				dwarf.quest_stage = 1
	if active_node == chasm:
		trigger_game_over(deaths["chasm"])
	if active_node == master and master.quest_stage == 1:
		trigger_game_over(deaths["master"])
	elif active_node == master:
		close_dialog()


func _on_deny_button_button_down() -> void:
	if active_node == skeleton:
		match skeleton.quest_stage:
			0:
				skeleton.quest_stage = 1
				skeleton.interact()
			1, 2:
				ui.close_dialog()
	if active_node == monty:
		match monty.quest_stage:
			0:
				monty.quest_stage = 1
				monty.interact()
			3:
				trigger_game_over(deaths["monty"])
	if active_node == chests[0] or active_node == chests[1] or active_node == chests[2]:
		if active_node == chests[0]:
			monty.quest_stage = 4
			monty.interact()
			active_node = monty
			luck_spell_flag = true
			luck_spell.visible = true
			playing_monty_hall = false
		elif active_node == chests[1]:
			monty.quest_stage = 3
			monty.interact()
			active_node = monty
			chests[1].find_child("Sprite2D").texture = mimic_sprite
		else:
			monty.quest_stage = 3
			monty.interact()
			active_node = monty
			chests[2].find_child("Sprite2D").texture = mimic_sprite
	if active_node == blow:
		match blow.quest_stage:
			0:
				blow.quest_stage = 1
				blow.interact()
			1:
				trigger_game_over(deaths["blow"])
	if active_node == knight:
		match knight.quest_stage:
			0:
				knight.quest_stage = 1
				knight.interact()
				dueling = true
			1:
				var rand = randi() % 5 + 1
				if rand == 5 or mind_control_flag == true:
					knight.quest_stage = 3
					knight.interact()
					knight_flag = true
					knight_soul.visible = true
					dueling = false
				else:
					knight.quest_stage = 2
					knight.interact()
			2:
				trigger_game_over(deaths["knight"]) 
	if active_node == dwarf:
		match dwarf.quest_stage:
			0:
				dwarf.quest_stage = 1
				dwarf.interact()
				guessing = true
				guess_box.visible = true
			1:
				guessing = false
				guess_box.visible = false
			2:
				ui.close_dialog()
				guess_box.visible = false
	if active_node == chasm:
		close_dialog()
	if active_node == master and master.quest_stage == 1:
		trigger_game_over(deaths["master"])
	elif active_node == master:
		close_dialog()

func trigger_game_over(event):
	ui.close_dialog()
	ui.open_game_end_panel(event)
