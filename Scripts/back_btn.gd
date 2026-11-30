extends Button
@export var prev_scene : PackedScene
@export var loading_scene : PackedScene = preload("uid://chgdopktb0d2w")

func _on_pressed() -> void: 
	if prev_scene == null: prev_scene = load(GlobalVars.previous_scene)
	SceneLoader.load_scene(prev_scene.resource_path, 1.5, loading_scene)
