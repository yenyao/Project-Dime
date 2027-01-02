extends StaticBody3D

#@export var curve = Curve3D

var rng = RandomNumberGenerator.new()

@onready var mesh_net: MeshInstance3D = $"../CbCourt/Net/Mesh_Net"
var netHeight: float

var ballDiameter: float
var ballPosition_initial: Vector3
var ballPosition_final: Vector3
var ballTrajectory_xzGradient: float
var trajectoryAngleScale: float
var directionVector_final: Vector3
var post_ballPosition_final: Vector3
var directionVector_initial: Vector3
var pre_ballPosition_initial: Vector3

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	
	ballDiameter = $SbBall_collisionShape.scale.x
	
	netHeight = mesh_net.scale.y
	
	ballPosition_initial = Vector3(
		10.0, # x fixed at 10
		2.0, # y fixed at 2 (serve height)
		rng.randf_range(-3.0,3.0) # z as random number along the width of the court
	)
	
	ballPosition_final = Vector3(
		rng.randf_range(-8.9,-1.0), # x as random number along length of (half)court
		ballDiameter / 2.0, # y being the ball on the floor so floor height (0) + ball radius
		rng.randf_range(-4.4,4.4) # z as random number along width of court
	)
	
	ballTrajectory_xzGradient = (ballPosition_final.z - ballPosition_initial.z)/(ballPosition_final.x - ballPosition_initial.x)
	
	trajectoryAngleScale = rng.randf_range(-8.9,-1.0)
	
	directionVector_final = Vector3(
		ballPosition_final.x - trajectoryAngleScale,
		(ballDiameter/2) - (netHeight + ballDiameter),
		ballPosition_final.z - (ballPosition_final.z/(ballTrajectory_xzGradient*ballPosition_final.x))
	)
	
	post_ballPosition_final = ballPosition_initial - directionVector_final
	
	directionVector_initial = Vector3(
		directionVector_final.x,
		-directionVector_final.y,
		directionVector_final.z
	)
	
	pre_ballPosition_initial = ballPosition_final - directionVector_initial
	
	position = ballPosition_initial

var serve_duration = 3.0
var time_elapsed: float

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if Input.is_action_just_pressed("ball_serve"):
		#position = ballPosition_final
		time_elapsed = 0.0
		
	if time_elapsed <= serve_duration:
		time_elapsed += delta
		position = ballPosition_initial.cubic_interpolate(ballPosition_final, pre_ballPosition_initial, post_ballPosition_final, time_elapsed/serve_duration)
