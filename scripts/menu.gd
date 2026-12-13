extends Control
@export var sinal: AudioStreamPlayer
@export var painel: PanelContainer
@onready var botoes_mods: Dictionary = {
	"iniciante": $PanelContainer/VBoxContainer/GridContainer/CheckBox,
	"multidao": $PanelContainer/VBoxContainer/GridContainer/CheckBox2,
	"cronometro": $PanelContainer/VBoxContainer/GridContainer/CheckBox3,
	"dash": $PanelContainer/VBoxContainer/GridContainer/CheckBox4,
	"apagao": $PanelContainer/VBoxContainer/GridContainer/CheckBox5,
	"panico": $PanelContainer/VBoxContainer/GridContainer/CheckBox6,
	"espelho": $PanelContainer/VBoxContainer/GridContainer/CheckBox7,
	"1dash": $PanelContainer/VBoxContainer/GridContainer/CheckBox8,
	"turbo": $PanelContainer/VBoxContainer/GridContainer/CheckBox9,
	"encerado": $PanelContainer/VBoxContainer/GridContainer/CheckBox10
}
@export var camera: Camera2D

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	for chave in botoes_mods.keys():
		var chk: CheckBox = botoes_mods[chave]
		chk.button_pressed = Walls.modo[chave]
		chk.toggled.connect(_on_mod_toggled.bind(chave))

func _on_mod_toggled(ativado: bool, chave: String) -> void:
	Walls.modo[chave] = ativado
	if chave == "iniciante" and ativado:
		for outra_chave in botoes_mods.keys():
			if outra_chave != "iniciante":
				botoes_mods[outra_chave].button_pressed = false
	elif chave != "iniciante" and ativado:
		botoes_mods["iniciante"].button_pressed = false
	if chave == "cronometro" and ativado:
		botoes_mods["dash"].button_pressed = false
	if chave == "dash" and ativado:
		botoes_mods["cronometro"].button_pressed = false


# Called every frame. 'delta' is the elapsed time since the previous frame.


func ajustar_zoom_tela() -> void:
	var tamanho_tela = get_viewport_rect().size
	var largura_base = float(ProjectSettings.get_setting("display/window/size/viewport_width"))
	var altura_base = float(ProjectSettings.get_setting("display/window/size/viewport_height"))
	var fator = min(tamanho_tela.x / largura_base, tamanho_tela.y / altura_base)
	camera.zoom = Vector2(fator, fator)	


func _on_credits_pressed() -> void:
	get_tree().change_scene_to_file("res://cenas/creditos.tscn")


func _on_button_2_pressed() -> void:
	painel.visible = true


func _on_button_pressed() -> void:
	Walls.cuticine = 1
	get_tree().change_scene_to_file("res://cenas/cutcines.tscn")
