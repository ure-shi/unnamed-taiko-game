extends Node2D

var dons = []

func init_notes() -> void:
	dons = [1, 17, 33]


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	Global.note = self
	init_notes()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func _physics_process(delta: float) -> void:
	if dons.is_empty() == false:
		if Global.beat == dons[0]:
			if Global.get_don_pressed() == true:
				print("Hit")
			else:
				print("Miss")  
			dons.remove_at(0)
	else:
		Global.is_started = false
		Global.beat = 0
		Global.measure = 0

		
