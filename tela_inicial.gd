extends Node2D

@onready var botao_jogar = $BotaoJogar
@onready var botao_sair = $BotaoSair

func _ready():
	# Conectar sinais dos botões
	botao_jogar.pressed.connect(_on_botao_jogar_pressed)
	botao_sair.pressed.connect(_on_botao_sair_pressed)

func _on_botao_jogar_pressed():
	# Troca para a cena Main
	get_tree().change_scene_to_file("res://main_novo.tscn")

func _on_botao_sair_pressed():
	# Fecha o jogo
	get_tree().quit()
