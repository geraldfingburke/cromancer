extends CharacterBody2D

@export var speed = 400

@onready var sprite = $Sprite2D
@onready var game_manager = get_tree().root.get_child(0);

var in_interaction_zone = false

func get_input():
	if not game_manager.playing_monty_hall and not game_manager.dueling and not game_manager.guessing:
		var input_direction = Input.get_vector("left", "right", "up", "down")
		velocity = input_direction * speed
		if Input.is_action_just_pressed("left"):
			sprite.flip_h = true
		elif Input.is_action_just_pressed("right"):
			sprite.flip_h = false

func _physics_process(delta):
	get_input()
	move_and_slide()
	
func _on_skeleton_body_entered(body: Node2D) -> void:
	game_manager.interact_with_node("skeleton")
	in_interaction_zone = true

func _on_skeleton_body_exited(body: Node2D) -> void:
	game_manager.close_dialog()
	in_interaction_zone = false


func _on_surge_body_entered(body: Node2D) -> void:
	game_manager.interact_with_node("surge")
	in_interaction_zone = true


func _on_surge_body_exited(body: Node2D) -> void:
	game_manager.close_dialog()
	in_interaction_zone = false


func _on_switch_1_body_entered(body: Node2D) -> void:
	game_manager.flip_switch(1)

func _on_switch_2_body_entered(body: Node2D) -> void:
	game_manager.flip_switch(2)

func _on_switch_3_body_entered(body: Node2D) -> void:
	game_manager.flip_switch(3)

func _on_switch_4_body_entered(body: Node2D) -> void:
	game_manager.flip_switch(4)

func _on_switch_5_body_entered(body: Node2D) -> void:
	game_manager.flip_switch(5)

func _on_switch_6_body_entered(body: Node2D) -> void:
	game_manager.flip_switch(6)


func _on_monty_body_entered(body: Node2D) -> void:
	game_manager.interact_with_node("monty")


func _on_monty_body_exited(body: Node2D) -> void:
	game_manager.close_dialog()


func _on_chest_1_body_entered(body: Node2D) -> void:
	game_manager.interact_with_node("chest1")


func _on_chest_2_body_entered(body: Node2D) -> void:
	game_manager.interact_with_node("chest2")


func _on_chest_3_body_entered(body: Node2D) -> void:
	game_manager.interact_with_node("chest3")


func _on_blow_body_entered(body: Node2D) -> void:
	game_manager.interact_with_node("blow")


func _on_blow_body_exited(body: Node2D) -> void:
	game_manager.close_dialog()


func _on_knight_body_entered(body: Node2D) -> void:
	game_manager.interact_with_node("knight")


func _on_knight_body_exited(body: Node2D) -> void:
	game_manager.close_dialog()


func _on_dwarf_body_entered(body: Node2D) -> void:
	game_manager.interact_with_node("dwarf")


func _on_dwarf_body_exited(body: Node2D) -> void:
	game_manager.close_dialog()


func _on_chasm_body_entered(body: Node2D) -> void:
	game_manager.interact_with_node("chasm")


func _on_chasm_body_exited(body: Node2D) -> void:
	game_manager.close_dialog()


func _on_master_body_entered(body: Node2D) -> void:
	game_manager.interact_with_node("master")


func _on_master_body_exited(body: Node2D) -> void:
	game_manager.close_dialog()
