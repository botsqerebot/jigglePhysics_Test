extends Camera3D

@export var target_path : NodePath
@export var offset : Vector3 = Vector3(0,1.5,5)
@export var smooth_speed := 5.0

var target: Node3D

func _ready() -> void:
	target = get_node(target_path)
	
func _physics_process(delta: float) -> void:
	if not target:
		return
		
	var desiredPosition = target.global_transform.origin + offset
	global_transform.origin = global_transform.origin.lerp(desiredPosition, smooth_speed * delta)
	
	look_at(target.global_transform.origin, Vector3.UP)
