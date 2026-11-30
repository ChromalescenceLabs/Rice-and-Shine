extends TextureButton
@onready var hover: AnimationPlayer = $Hover


func _on_mouse_entered() -> void: hover.play("hover")
func _on_mouse_exited() -> void: hover.play_backwards("hover")
