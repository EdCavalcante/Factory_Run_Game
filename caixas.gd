extends RigidBody2D

func _ready():
	# se quiser deixar com animação aleatória
	if $Animacao:
		var tipos = $Animacao.sprite_frames.get_animation_names()
		var tipo = tipos[randi() % tipos.size()]
		$Animacao.animation = tipo

func _on_Notificador_screen_exited():
	queue_free()
