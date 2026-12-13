extends CharacterBody2D


const SPEED = 300.0
const JUMP_VELOCITY = -400.0
var dash = true
var noDash = false
var dir = Vector2.ZERO
@export var dashs = 1
@onready var sprite = $AnimatedSprite2D
@export var lanterna: PointLight2D

func _physics_process(delta: float) -> void:
	if Walls.pausado: 
		if sprite != null:
			sprite.stop()
		return
	if Walls.modo["apagao"] and lanterna != null:
		lanterna.visible = true
	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var direction = Input.get_vector("esquerda", "direita", "cima", "baixo")
	if direction and not noDash:
		if direction.x == 0 and Walls.modo["encerado"]:
			velocity.x = move_toward(velocity.x, 0, SPEED/1000)
		else:
			velocity.x = direction.x * SPEED
		if direction.y == 0 and Walls.modo["encerado"]:
			velocity.y = move_toward(velocity.y, 0, SPEED/1000)
		else:
			velocity.y = direction.y * SPEED
		if sprite != null:
			sprite.play("andando")
			if direction.x != 0:
				sprite.flip_h = direction.x < 0
		if not Walls.começou:
			Walls.começou = true
	elif not noDash:
		if Walls.modo["encerado"]:
			velocity.y = move_toward(velocity.y, 0, SPEED/1000)
			velocity.x = move_toward(velocity.x, 0, SPEED/1000)
		else:
			velocity.y = move_toward(velocity.y, 0, SPEED)
			velocity.x = move_toward(velocity.x, 0, SPEED)
		if sprite != null:
			sprite.play("idle")
	if Input.is_action_pressed("dash") and not noDash and dash and dashs > 0 and not Walls.modo["dash"]:
		if Walls.modo["1dash"]:
			dashs -= 1
		if direction == Vector2.ZERO:
			if sprite.flip_h:
				dir = Vector2.LEFT
			else:
				dir = Vector2.RIGHT
		else:
			dir = direction
		dashar()
	if noDash:
		velocity = dir * SPEED * 2.1
	move_and_slide()
func dashar():
	sprite.play("dash")
	noDash = true
	dash = false
	await get_tree().create_timer(0.3).timeout
	noDash = false
	await get_tree().create_timer(1).timeout
	dash = true
