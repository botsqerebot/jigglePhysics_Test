extends CharacterBody3D

@export var movement_speed 		:= 5.0
@export var maxSpeed 			:= 5
@export var turnSpeed			:= 1.5
@export var jumpForce			:= 3.0
@export var gravity				:= 6.5

var force = Vector3.ZERO
var target_rotation
#var massMultiplier = mass * 100
var actionUp = "forward" if InputMap.has_action("forward") else "ui_up"
var actionDown = "down" if InputMap.has_action("down") else "ui_down"
var actionLeft = "left" if InputMap.has_action("left") else "ui_left"
var actionRight = "right" if InputMap.has_action("right") else "ui_right"

func _physics_process(delta: float) -> void:
	var input_z = Input.get_axis(actionUp, actionDown) * movement_speed
	var input_x = Input.get_axis(actionLeft, actionRight) * movement_speed
	
	var direction = Vector3(input_x, 0, input_z).normalized()
	if direction.length() > 0.0:
		var target_rotation = atan2(direction.x , direction.z)
		rotation.y = lerp_angle(rotation.y, target_rotation, 0.1)
	else:
		var target_rotation = rotation.y
	
		
	
	
	velocity.z = direction.z * movement_speed
	velocity.x = direction.x * movement_speed
	
	if not is_on_floor():
		velocity.y -= gravity * delta
	
	if Input.is_action_pressed("ui_accept") and is_on_floor():
		print("Jump")
		velocity.y = jumpForce
	
		
		
	move_and_slide()
