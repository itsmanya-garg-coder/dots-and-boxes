extends Node


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

var players = [
	{"name": "Player 1", "color": Color(0.2, 0.4, 1, 1)},   # blue
	{"name": "Player 2", "color": Color(1, 0.2, 0.2, 1)}    # red
]

var current_player_index = 0

func get_current_player():
	return players[current_player_index]

func switch_turn():
	current_player_index = (current_player_index + 1) % players.size()
