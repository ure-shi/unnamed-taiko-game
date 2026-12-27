extends Node
var note: Node2D = null


var points: int = 0
var beat: int = 0
var measure: int = 0
var is_started: bool = false

func reset_notes():
	if is_instance_valid(note):
		note.init_notes()
	

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if Input.is_action_just_pressed("ui_accept"):
		is_started = true
		reset_notes()
		

func _physics_process(delta: float) -> void:
	if is_started == true:
		beat += 1
		if beat % 16 == 1:
			measure += 1
	else:
		beat = 0

func is_don_pressed() -> bool:
	var pressed: bool = false
	if Input.is_action_just_pressed("don_1") || Input.is_action_just_pressed("don_2"):
		pressed = true
	return pressed

func is_ka_pressed() -> bool:
	var pressed: bool = false
	if Input.is_action_just_pressed("ka_1") || Input.is_action_just_pressed("ka_2"):
		pressed = true
	return pressed
