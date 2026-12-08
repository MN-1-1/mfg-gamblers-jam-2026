extends Control

@onready var texto_creditos: Label = $TextoCreditos

@export var duracao_segundos: float = 17.0

func _ready() -> void:
	var altura_tela = get_viewport_rect().size.y
	texto_creditos.position.y = altura_tela
	
	var destino_y = -texto_creditos.size.y
	
	var tween = create_tween()
	tween.tween_property(texto_creditos, "position:y", destino_y, duracao_segundos)
	
	await tween.finished
	if Walls.pular:
		get_tree().change_scene_to_file("res://cenas/menu.tscn")
	else:
		get_tree().change_scene_to_file("res://cenas/cutcines.tscn")
		
func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("ui_accept") or (event is InputEventMouseButton and event.pressed):
		if Walls.pular:
			get_tree().change_scene_to_file("res://cenas/menu.tscn")
		else:
			get_tree().change_scene_to_file("res://cenas/cutcines.tscn")
