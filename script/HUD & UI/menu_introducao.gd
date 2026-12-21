extends Control

# Arraste aqui a cena do seu jogo (a fase) no Inspector
@export var game_scene: PackedScene

@onready var titulo: Label = $Centro/Menu/Titulo

@onready var jogar: Button = $Centro/Menu/Jogar
@onready var credito: Button = $Centro/Menu/Credito
@onready var sair: Button = $Centro/Menu/Sair


func _ready() -> void:
	jogar.pressed.connect(_on_jogar_pressed)
	sair.pressed.connect(_on_sair_pressed)
	credito.pressed.connect(_on_credito_pressed)


func _on_jogar_pressed() -> void:
	if game_scene == null:
		push_warning("MainMenu: o campo 'game_scene' não foi preenchido no Inspector")
		return

	get_tree().change_scene_to_packed(game_scene)


func _on_sair_pressed() -> void:
	get_tree().quit()

func _on_credito_pressed() -> void:
	print("Já pode gozar?")
