extends Node2D

@onready var carro: Sprite2D = $Carro
@onready var menino: AnimatedSprite2D = $Menino
@export var cutcine: int
var texto = "Oh no, your car's here! Run as fast as you can 
                before your car drives away."
const POS_ESQUERDA_FORA = -200.0
const POS_PORTAO_ESCOLA = 576
const POS_DIREITA_FORA = 1500.0
const POS_CARRO = Vector2(562, 401)
const POS_RUA = 465
const POS_FORA = 530
@export var camera: Camera2D
func _ready() -> void:
	cutcine = Walls.cuticine
	match cutcine:
		1:
			#get_tree().change_scene_to_file("res://cenas/mapa.tscn")
			tocar_cutscene_chegada()
		2:
			#get_tree().change_scene_to_file("res://cenas/menu.tscn")
			tocar_cutscene_perdeu()
		3:
			tocar_cutscene_vitoria()

func tocar_cutscene_chegada() -> void:
	carro.position.x = POS_ESQUERDA_FORA
	carro.position.y = POS_FORA - 40
	carro.visible = true
	menino.visible = false
		
	var tween = create_tween()
	tween.set_trans(Tween.TRANS_QUAD).set_ease(Tween.EASE_OUT)
	tween.tween_property(carro, "position", Vector2(POS_PORTAO_ESCOLA, POS_RUA - 40), 3)
		
	await tween.finished
	$Label2.visible = true
	for i in texto:
		$Label2.text += i
		if i != " ":
			await get_tree().create_timer(0.1).timeout
		
	get_tree().change_scene_to_file("res://cenas/mapa.tscn")

func tocar_cutscene_perdeu() -> void:
	carro.position.x = POS_PORTAO_ESCOLA
	carro.position.y = POS_RUA - 40
	carro.visible = true
	menino.visible = false
	
	var tween = create_tween()
	tween.set_trans(Tween.TRANS_QUAD).set_ease(Tween.EASE_IN)
	tween.tween_property(carro, "position", Vector2(POS_DIREITA_FORA, POS_FORA), 2.8)
	
	await tween.finished
	
	$Button.disabled = false
	$Button.visible = true
	$Button2.disabled = false
	$Button2.visible = true
	$Label.visible = true


func tocar_cutscene_vitoria() -> void:
	if Walls.pular:
		carro.position.x = POS_PORTAO_ESCOLA
		carro.position.y = POS_RUA - 40
		carro.visible = true
		menino.visible = true
		
		var tween_menino = create_tween()
		tween_menino.tween_property(menino, "position", POS_CARRO, 1.5)
		menino.play("andar")
		await tween_menino.finished
		menino.stop()
		
		menino.visible = false
		await get_tree().create_timer(0.2).timeout
	
		var tween_carro = create_tween()
		tween_carro.set_trans(Tween.TRANS_QUAD).set_ease(Tween.EASE_IN)
		tween_carro.tween_property(carro, "position", Vector2(POS_DIREITA_FORA, POS_FORA), 1.8)
		
		await tween_carro.finished
		Walls.pular = false
		get_tree().change_scene_to_file("res://cenas/creditos.tscn")
	else:
		Walls.pular = true
		$Button.disabled = false
		$Button.visible = true
		$Button2.disabled = false
		$Button2.visible = true
		$Label.text = "YOU WIN!"
		$Label.modulate = Color.ORANGE
		$Label.visible = true

func _on_button_pressed() -> void:
	get_tree().change_scene_to_file("res://cenas/mapa.tscn")
	MusicaFundo.pitch_scale = 1


func _on_button_2_pressed() -> void:
	get_tree().change_scene_to_file("res://cenas/menu.tscn")
	MusicaFundo.pitch_scale = 1
func ajustar_zoom_tela() -> void:
	var tamanho_tela = get_viewport_rect().size
	var largura_base = float(ProjectSettings.get_setting("display/window/size/viewport_width"))
	var altura_base = float(ProjectSettings.get_setting("display/window/size/viewport_height"))
	var fator = min(tamanho_tela.x / largura_base, tamanho_tela.y / altura_base)
	camera.zoom = Vector2(fator, fator)	
