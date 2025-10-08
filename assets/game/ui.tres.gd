extends CanvasLayer

@onready var HP_bar: TextureProgressBar = $HP/MarginContainer2/TextureProgressBar
@onready var HP_bar2: TextureProgressBar = $HP2/MarginContainer2/TextureProgressBar

func update_hp():

	if Globals.HP1 <= 0:
		var thor = $"../player/thor"
		if thor and thor.material:
			thor.material.set_shader_parameter("progress", 0.8)
			await get_tree().create_timer(0.5).timeout
			thor.material.set_shader_parameter("progress", 0.0)
			await get_tree().create_timer(0.5).timeout
			thor.material.set_shader_parameter("progress", 0.8)
			thor.hide()
		await get_tree().create_timer(0.5).timeout

		call_deferred("_change_scene_safe", "res://scenes/last_dialogue_loki_wins.tscn")
		return  

	if Globals.HP1 <= 100:
		HP_bar.value = Globals.HP1
	else:
		Globals.HP1 = 100
		HP_bar.value = Globals.HP1

	if Globals.HP2 <= 0:
		var iron_aura = $"../ironman/ironman_aura"
		if iron_aura and iron_aura.material:
			iron_aura.material.set_shader_parameter("progress", 0.8)
			await get_tree().create_timer(0.5).timeout
			iron_aura.material.set_shader_parameter("progress", 0.0)
			await get_tree().create_timer(0.5).timeout
			iron_aura.material.set_shader_parameter("progress", 0.8)
			iron_aura.hide()
		await get_tree().create_timer(0.5).timeout

		call_deferred("_change_scene_safe", "res://scenes/last_dialogue_thor_wins.tscn")
		return

	if Globals.HP2 <= 100:
		HP_bar2.value = Globals.HP2
	else:
		Globals.HP2 = 100
		HP_bar2.value = Globals.HP2


func _change_scene_safe(scene_path: String) -> void:
	var tree = get_tree()
	if tree:
		tree.change_scene_to_file(scene_path)
