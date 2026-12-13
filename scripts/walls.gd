extends CharacterBody2D

var pausado = false
var começou = false
var pode = true
var acabou = false
var passou = false
var lv = 1
var pular = true
var modo = {
	"iniciante": false,
	"multidao": false, # v
	"cronometro": false, # v
	"encerado": false, # v
	"dash": false, # v
	"apagao": false, # v
	"panico": false, # v
	"espelho": false, # v
	"1dash": false, # v
	"turbo": false # v
}
@export var timer: Timer
@export var label: Label
@export var camera: Camera2D
@export var node: Node2D
@export var canvas: CanvasModulate
@export var estudante: PackedScene
var cuticine = 3
var tempos = {
	1: 15,
	2: 14,
	3: 10,
	4: 8,
	5: 7,
	6: 6,
	7: 5,
	8: 4,
	9: 3,
	10: 2,
	11: 1.5
}
var fase = 1
var tremendo = false
var estudantesp = [Vector2(177.5, 289.25), Vector2(54.25, 288.25), Vector2(-24, 101.25), Vector2(481.5, 150.25), Vector2(542, 201.5), Vector2(654.75, 283), Vector2(2625/4, 700/4), Vector2(1400/4, 1200/4)]
var estudantesd = [Vector2.UP, Vector2.UP, Vector2.RIGHT, Vector2.LEFT, Vector2.DOWN, Vector2.UP, Vector2.DOWN, Vector2.UP]
var pos3 = [Vector2(79.5, 251.5), Vector2(75, 167.75), Vector2(504, 283.75), Vector2(607.5, 136), Vector2(492.5, 172.75), Vector2(347.25, 233.5)]
func _ready() -> void:
	if estudante == null:
		await estudante != null
	if estudante == null:
		return
	var n = 0
	if Walls.modo["multidao"]:
		n = 2
	for i in range(6+n):
		if estudante == null:
			return
		var e = estudante.instantiate()
		e.position = estudantesp[i]
		e.mudar(estudantesd[i], randi_range(1,4), i)
		add_child(e)

func _process(delta: float) -> void:
	if Walls.modo["turbo"] and not acabou and not passou:
		Engine.time_scale = 1.4
	else:
		Engine.time_scale = 1
	if Walls.modo["panico"] and label != null:
		label.visible = false
	if Walls.modo["espelho"] and camera != null:
		camera.zoom.x = abs(camera.zoom.x) * -1
	if Walls.modo["apagao"] and canvas != null:
		canvas.visible = true
	Walls.lv = fase
	if timer != null:
		timer.paused = Walls.pausado
	if Walls.pausado: 
		return
	if Walls.começou and pode and timer != null:
		pode = false
		if Walls.modo["iniciante"]:
			timer.start(tempos[fase] + 1.5)
		elif Walls.modo["cronometro"]:
			if fase < 10:
				timer.start(tempos[fase] - 1)
			else:
				timer.start(tempos[fase] - 0.8)
		elif Walls.modo["dash"]:
			timer.start(tempos[fase] + 1)
		else:
			timer.start(tempos[fase])
	if timer != null and label != null and Walls.começou and not acabou:
		label.text = "%.1f" % timer.time_left
		if float("%.1f" % timer.time_left) < 10:
			label.position.x = 238.25
		if float("%.1f" % timer.time_left) <= 3:
			label.modulate = Color.RED
			if fase == 11:
				MusicaFundo.pitch_scale = 2
			else:
				MusicaFundo.pitch_scale = 1.5
			
			tremer()


func _on_timer_timeout() -> void:
	acabou = true
	timer.stop()
	MusicaFundo.pitch_scale = 0.5
	Walls.cuticine = 2
	get_tree().change_scene_to_file("res://cenas/cutcines.tscn")
func tremer():
	if tremendo:
		return
	tremendo = true
	$Camera2D.position.x += 10
	await get_tree().create_timer(0.1).timeout
	$Camera2D.position.x -= 20
	await get_tree().create_timer(0.1).timeout
	$Camera2D.position.x += 10
	tremendo = false
func ajustar_zoom_tela() -> void:
	var tamanho_tela = get_viewport_rect().size
	var largura_base = float(ProjectSettings.get_setting("display/window/size/viewport_width"))
	var altura_base = float(ProjectSettings.get_setting("display/window/size/viewport_height"))
	var fator = min(tamanho_tela.x / largura_base, tamanho_tela.y / altura_base)
	camera.zoom = Vector2(fator/3, fator/3)	
	


func _on_area_2d_body_entered(body: Node2D) -> void:
	if body.name == "player":
		passou = true
		timer.stop()
		if fase < 11:
			fase += 1
		else:
			Walls.cuticine = 3
			get_tree().change_scene_to_file("res://cenas/cutcines.tscn")
		$"../player".mudar_dash()
		label.text = str(tempos[fase])
		match fase:
			2:
				body.global_position = Vector2(2500, -900)
				position.y = -475
				$Area2D/CollisionShape2D.position = Vector2(-640, -17)	
			3:
				body.global_position = Vector2(930 * 4, 247 * 4)
				position = Vector2(900, 0)
				$Area2D/CollisionShape2D.position = Vector2(-580, 52)
				var estudantes = get_tree().get_nodes_in_group("estudantes")
				var c = 0
				for estudante1 in estudantes:
					estudante1.position = pos3[c]
					c += 1
			4:
				position = Vector2(900, -475)
				$Area2D/CollisionShape2D.position = Vector2(41, 130)
				$Area2D/CollisionShape2D.rotation = PI/2
				scale = Vector2(0.8,0.8)
				$Camera2D.zoom = Vector2(0.5, 0.5)
				body.global_position = Vector2(3500, -1750)
			5:
				position = Vector2(1800, 0)
				scale = Vector2(0.6,0.6)
				$Camera2D.zoom = Vector2(0.667, 0.667)
				body.global_position = Vector2(7200, 400)
				$Area2D/CollisionShape2D.scale = Vector2(2,2)
			6:
				position = Vector2(1800, -400)
				scale = Vector2(0.5,0.5)
				$Camera2D.zoom = Vector2(0.8, 0.8)
				body.global_position = Vector2(7200, -1200)
				$Area2D/CollisionShape2D.position.y = 145
				$Area2D/CollisionShape2D.scale = Vector2(2,2)
			7:
				position = Vector2(2300, 0)
				body.global_position = Vector2(9250, 400)
				$Area2D/CollisionShape2D.position.y = 110
			8:
				position = Vector2(2300, -400)
				scale = Vector2(0.4,0.4)
				$Camera2D.zoom = Vector2(1, 1)
				body.global_position = Vector2(9250, -1200)
				$Area2D/CollisionShape2D.position.y = 190
				$Area2D/CollisionShape2D.scale = Vector2(3,3)
			9:
				position = Vector2(2700, 0)
				scale = Vector2(0.2,0.2)
				$Camera2D.zoom = Vector2(2, 2)
				body.global_position = Vector2(10800, 150)
				$Area2D/CollisionShape2D.position = Vector2(-120, -110)
				$Area2D/CollisionShape2D.scale = Vector2(4,4)
				$Area2D/CollisionShape2D.rotation = 0
			10:
				position = Vector2(2700, -300)
				scale = Vector2(0.15,0.15)
				$Camera2D.zoom = Vector2(2.667, 2.667)
				body.global_position = Vector2(10800, -1100)
				$Area2D/CollisionShape2D.position = Vector2(25, 150)
				$Area2D/CollisionShape2D.scale = Vector2(7,7)
				$Area2D/CollisionShape2D.rotation = PI/2
			11:
				position = Vector2(3000, 0)
				body.global_position = Vector2(12000, 0)
				scale = Vector2(0.15,0.15)
				$Camera2D.zoom = Vector2(2.667, 2.667)
				$Area2D/CollisionShape2D.position = Vector2(25, 110)
				$Area2D/CollisionShape2D.scale = Vector2(10,10)
				$Area2D/CollisionShape2D.rotation = PI/2
				
		$Label.modulate = Color.WHITE
		pode = true
		Walls.começou = false
		MusicaFundo.pitch_scale = 1
		if self == null:
			set_process_input(false)
			await get_tree().create_timer(2).timeout
			set_process_input(true)


func _on_texture_button_pressed() -> void:
	Walls.pausado = !Walls.pausado
