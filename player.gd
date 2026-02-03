extends CharacterBody3D

@export var movement_speed 		:= 5.0
@export var maxSpeed 			:= 5
@export var turnSpeed			:= 1.5
@export var jumpForce			:= 3.0
@export var gravity				:= 6.5

var force = Vector3.ZERO
#var massMultiplier = mass * 100

func _physics_process(delta: float) -> void:
	var input_z = Input.get_axis("ui_up", "ui_down") * movement_speed
	var input_x = Input.get_axis("ui_left", "ui_right") * movement_speed
	
	var direction = Vector3(input_x, 0, input_z).normalized()
	
	velocity.z = direction.z * movement_speed
	velocity.x = direction.x * movement_speed
	
	if not is_on_floor():
		velocity.y -= gravity * delta
	
	if Input.is_action_pressed("ui_accept") and is_on_floor():
		print("Jump")
		velocity.y = jumpForce
	
		
		
	move_and_slide()
