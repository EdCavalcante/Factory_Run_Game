extends Node
const CENA_CAIXA = preload("res://caixas.tscn")

var score = 0

# Posições fixas das esteiras
var y_esteira_horizontal = 200   # 2 dedos abaixo do topo
var x_esteira_vertical_esquerda = 50   # 3 dedos da esquerda
var x_esteira_vertical_direita = 750   # 3 dedos da direita
var tela_altura = 600   # ajuste de acordo com sua tela
var tela_largura = 800  # ajuste de acordo com sua tela


func _ready():
	$AudioTema.play()
	$HUD/Mensagem.text = ""
	$HUD/Button.hide()
	randomize()


# 1. Caixas da esquerda → direita
func _on_timer_caixas_esquerda_timeout():
	var caixa = CENA_CAIXA.instantiate()
	add_child(caixa)
	caixa.position = Vector2(-10, y_esteira_horizontal + 50)  # posição já ajustada
	caixa.linear_velocity = Vector2(300, 0)  # velocidade apenas para a direita
	caixa.linear_damp = -1
	
	# Sorteia novo intervalo aleatório entre 1.5 e 3 segundos
	$TimerCaixasEsquerda.wait_time = randf_range(0.5, 0.6)
	$TimerCaixasEsquerda.start()


# 2. Caixas de cima → baixo
func _on_timer_caixas_cima_timeout():
	var caixa = CENA_CAIXA.instantiate()
	add_child(caixa)
	caixa.position = Vector2(350, -10)  # posição já ajustada
	caixa.linear_velocity = Vector2(0, 300)  # velocidade pra baixo
	caixa.linear_damp = -1
	
	# Sorteia novo intervalo aleatório entre 1.5 e 3 segundos
	$TimerCaixasCima.wait_time = randf_range(0.5, 0.7)
	$TimerCaixasCima.start()


# 3. Caixas de baixo → cima
func _on_timer_caixas_baixo_timeout():
	var caixa = CENA_CAIXA.instantiate()
	add_child(caixa)
	caixa.position = Vector2(x_esteira_vertical_direita + 230, tela_altura + 80)  # posição já ajustada
	caixa.linear_velocity = Vector2(0, -300)  # velocidade pra cima
	caixa.linear_damp = -1
	
	# Sorteia novo intervalo aleatório entre 1.5 e 3 segundos
	$TimerCaixasBaixo.wait_time = randf_range(0.5, 0.6)
	$TimerCaixasBaixo.start()


	
func _on_player_2_pontua():
	score += 1
	
	if score >= 1:
		$AudioTema.stop()
		$AudioVitoria.play()
		$TimerCaixasEsquerda.stop()
		$TimerCaixasCima.stop()
		$HUD/TempoTimer.stop()
		$HUD/Mensagem.text = "WIN!"
		$HUD/Button.show()
	else:
		$HUD/Placar.text = str(score)
		$AudioPonto.play()
		
func _on_player_pontua():
	score += 1
	
	if score >= 1:
		$AudioTema.stop()
		$AudioVitoria.play()
		$TimerCaixasEsquerda.stop()
		$TimerCaixasCima.stop()
		$TimerCaixasBaixo.stop()
		$HUD/TempoTimer.stop()
		$HUD/Mensagem.text = "GANHOU!"
		$HUD/Button.show()
	else:
		$HUD/Placar.text = str(score)
		$AudioPonto.play()		
		
func _on_hud_reinicia():
	score = 0
	$Player.position = $Player.posicao_inicial
	$Player2.position = $Player2.posicao_inicial
	$AudioTema.play()
	$TimerCaixasEsquerda.start()
	$TimerCaixasCima.start()
	$TimerCaixasBaixo.start()
	$HUD/Mensagem.text = ""
	$HUD/Placar.text = "0"
	$HUD/Button.hide()
	
	# Reinicia o Timer do HUD
	$HUD.reinicia_tempo()
	
func _on_hud_acabou_tempo():
	# Para tudo do jogo
	$AudioTema.stop()
	$TimerCaixasEsquerda.stop()
	$TimerCaixasCima.stop()
	$TimerCaixasBaixo.stop()
	

	# Mostra mensagem de derrota
	$HUD/Mensagem.text = "GAME OVER"
	$HUD/Button.show()

	# Reseta posição de ambos os players
	$Player.position = $Player.posicao_inicial
	$Player2.position = $Player2.posicao_inicial

	
