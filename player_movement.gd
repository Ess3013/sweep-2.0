extends RigidBody2D
@export var SPEED = 0

var direction = 0
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	direction = int(Input.is_action_pressed("ui_right")) - int(Input.is_action_pressed("ui_left"))
	
func _physics_process(delta: float) -> void:
	move_and_collide(direction * Vector2.RIGHT * SPEED)
