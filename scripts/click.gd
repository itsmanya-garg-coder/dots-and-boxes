extends Area2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$Line.modulate = Color(0,0,0,.2)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

var is_selected = false 

func _input_event(viewport, event, shape_idx):
	if is_selected:
		return
		
	if event is InputEventMouseButton:
		if event.button_index == MOUSE_BUTTON_LEFT and event.pressed:
			
			var game = get_tree().get_root().get_node("game")
			var player = game.get_current_player()
			
			#change color 
			$Line.modulate = player.color
			#switch turn 
			game.switch_turn()
			
			is_selected=true
