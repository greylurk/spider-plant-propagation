extends Sprite2D

func _ready() -> void:
	Input.set_mouse_mode(Input.MOUSE_MODE_HIDDEN)
	
	self.scale = Vector2(2,2)
	
func _process(delta) -> void:
	self.global_position = get_global_mouse_position()
