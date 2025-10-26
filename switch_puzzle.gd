extends Node2D

@onready var game_manager = get_tree().root.get_child(0);
@onready var surge = $Surge
@onready var switch1 = $Switch1/Sprite2D
@onready var switch2 = $Switch2/Sprite2D
@onready var switch3 = $Switch3/Sprite2D
@onready var switch4 = $Switch4/Sprite2D
@onready var switch5 = $Switch5/Sprite2D
@onready var switch6 = $Switch6/Sprite2D

var bool1 = false;
var bool2 = false;
var bool3 = false;
var bool4 = false;
var bool5 = false;
var bool6 = false;

func throw_switch(switch):
	print('called with: %s' %switch)
	match switch:
		1:
			print('hit condition 1')
			if not bool1:
				switch1.flip_h = true
				bool1 = true
		2:
			if not bool2:
				switch2.flip_h = true
				bool2 = true
		3:
			if not bool3:
				switch3.flip_h = true
				bool3 = true
		4:
			if not bool4:
				switch4.flip_h = true
				bool4 = true
		5:
			if not bool5:
				switch5.flip_h = true
				bool5 = true
		6:
			if not bool6:
				switch6.flip_h = true
				bool6 = true
		_:
			pass
	if bool1 and bool2 and bool3 and bool4 and bool5 and bool6:
		surge.quest_stage = 1
