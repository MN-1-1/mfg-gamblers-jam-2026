extends CharacterBody2D

@export var dir: Vector2
@export var animaçao: int = 1
@export var numero: int = 1
var velocidade = 200
var contador = 0
var lado_parede = 0

func _physics_process(delta: float) -> void:
	if Walls.pausado: 
		if $AnimatedSprite2D != null:
			$AnimatedSprite2D.stop()
		return
	if Walls.lv >= 5 and not Walls.modo["multidao"]:
		queue_free()
	contador += 1	
	if $AnimatedSprite2D != null:
		$AnimatedSprite2D.play(str(animaçao))
		$AnimatedSprite2D.flip_h = dir.x < 0
		if Walls.lv >= 4:
			velocidade = 400
			$AnimatedSprite2D.speed_scale = 2
	if dir.x != 0:
		if dir.x != 0:
			velocity.x = dir.x * velocidade
		else:
			velocity.x = move_toward(velocity.x, 0, velocidade)
		if contador == 150:
			contador = 0
			dir.x *= -1
	else:
		if dir.y != 0:
			velocity.y = dir.y * velocidade
		else:
			velocity.y = move_toward(velocity.y, 0, velocidade)
		if contador == 150:
			contador = 0
			dir.y *= -1
	move_and_slide()
