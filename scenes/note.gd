extends Node2D

var dons = []
var kas = []

func init_notes() -> void:
	dons = [1, 17, 33]
	kas = [9, 25, 41]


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
			if Global.is_don_pressed() == true:
				print("Hit (don)")
			else:
				print("Miss (don)")  
			dons.remove_at(0)
	
	if kas.is_empty() == false:
		if Global.beat == kas[0]:
			if Global.is_ka_pressed() == true:
				print('Hit (ka)')
			else:
				print('Miss (ka)')
			kas.remove_at(0)
	
	else:
		Global.is_started = false
		Global.beat = 0
		Global.measure = 0

		
