extends CanvasLayer

signal reinicia
signal acabou_tempo

@export var tempo_maximo: int = 30
var tempo_atual: int

func reinicia_tempo():
	tempo_atual = tempo_maximo
	$TempoLabel.text = str(tempo_atual)
	$TempoTimer.start()


func _ready():
	tempo_atual = tempo_maximo
	$TempoLabel.text = str(tempo_atual)
	$TempoTimer.start()

func _on_Button_pressed():
	emit_signal("reinicia")

func _on_TempoTimer_timeout():
	tempo_atual -= 1
	$TempoLabel.text = str(tempo_atual)
	
	if tempo_atual <= 0:
		$TempoTimer.stop()
		emit_signal("acabou_tempo")
