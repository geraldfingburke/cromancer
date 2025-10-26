extends Control

@onready var dialog_panel = $DialogPanel
@onready var dialog_text = $DialogPanel/Text
@onready var camera = get_parent()
@onready var confirm_button = $ConfirmButton
@onready var deny_button = $DenyButton
@onready var popup_text = $PopupPanel/RichTextLabel
@onready var popup_panel = $PopupPanel
@onready var game_end_panel = $GameEndPanel
@onready var game_end_text = $GameEndPanel/RichTextLabel

func open_dialog(dialog={}):
	if dialog['message']:
		dialog_text.text = dialog['message']
		dialog_panel.visible = true
	if dialog['choices']:
		confirm_button.text = dialog['choices']['confirm']
		deny_button.text = dialog['choices']['deny']
		confirm_button.visible = true
		deny_button.visible = true
	else:
		confirm_button.visible = false
		deny_button.visible = false

func close_dialog():
	dialog_panel.visible = false
	confirm_button.visible = false
	deny_button.visible = false
	close_popup()

func open_popup(text):
	popup_text.text = str(text)
	popup_panel.visible = true

func close_popup():
	popup_panel.visible = false

func open_game_end_panel(text):
	game_end_text.text = text
	game_end_panel.visible = true
	await get_tree().create_timer(10).timeout
	get_tree().reload_current_scene()



	
