# custom_cursor.gd
extends Sprite2D

# Drag your two cursor textures into these slots in the Inspector.
@export var default_texture: Texture2D
@export var clicked_texture: Texture2D

func _ready():
	# Hide the operating system's default mouse cursor.
	updateFertilizerCursor(0)
	
	self.scale = Vector2(2, 2)

func _process(delta):
	# Make the sprite's position follow the mouse's global position every frame.
	self.global_position = get_global_mouse_position()
	
	# Check if the left mouse button was just pressed.
	# "ui_accept" is the default input mapping for left-click and Enter.
	if Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT):
		self.texture = clicked_texture
	else:
		self.texture = default_texture
	
	hide_fertilizer_when_offscreen()
	
func hide_fertilizer_when_offscreen():
	var mouse_x = get_global_mouse_position() [0]
	if (mouse_x >= 1025):
		self.hide()
		Input.set_mouse_mode(Input.MOUSE_MODE_VISIBLE)
	else:
		updateFertilizerCursor(GameState.fertilizerCount)
	

func updateFertilizerCursor(fertilizerCount: int):
	if( fertilizerCount == 0 ):
		Input.set_mouse_mode(Input.MOUSE_MODE_VISIBLE)
		self.hide()
	else:
		Input.set_mouse_mode(Input.MOUSE_MODE_HIDDEN)
		self.show()
