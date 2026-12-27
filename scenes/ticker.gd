extends Node2D



# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func _physics_process(delta: float) -> void:
	# $counterControl/tickerLabel.text = str(Engine.get_physics_frames())
	
	$counter_control/beat_label.text = "Beat: " + str(Global.beat)

	
