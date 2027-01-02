extends StaticBody3D

var rng = RandomNumberGenerator.new()

@onready var mesh_net: MeshInstance3D = $"../CbCourt/Net/Mesh_Net"
var netHeight: float

var ballDiameter: float
var ballPosition_initial: Vector3
var ballPosition_final: Vector3
var ballTrajectory_xzGradient: float
var vectorAboveNet: Vector3

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	ballPosition_initial = Vector3(
		10.0, # x fixed at 10
		2.0, # y fixed at 2 (serve height)
		rng.randf_range(-3.0,3.0) # z as random number along the width of the court
	)
	position = ballPosition_initial # setting the position of the ball at the start of the game to be randomised
	
	ballDiameter = $SbBall_collisionShape.scale.x
	netHeight = mesh_net.scale.y
	
	ballPosition_final = Vector3(
		rng.randf_range(-8.9,-1.0), # x as random number along length of (half)court
		ballDiameter / 2.0, # y being the ball on the floor so floor height (0) + ball radius
		rng.randf_range(-4.4,4.4) # z as random number along width of court
	)
	
	# the math here is taking the path of the ball on the x-z plane (top-down view) and finding 
	# the z value of where the path of the ball crosses the net. I've set the net to be at x=0,
	# so this z value would just be the z-intercept (c) on a z = mx + c straight line.
	ballTrajectory_xzGradient = (ballPosition_final.z - ballPosition_initial.z)/(ballPosition_final.x - ballPosition_initial.x)
	# for a quadratic bezier (parabola), three points need to be defined. The below is the second 
	# point - this will dictate the height of the curve. I've set this vector to be at the net (x=0),
	# at a random height above net height (y), and at the z-intercept determined above
	vectorAboveNet = Vector3(0, netHeight + rng.randf_range(netHeight, 5), ballPosition_final.z/(ballTrajectory_xzGradient*ballPosition_final.x))
	
	

var serve_duration = rng.randf_range(0.5,3.0) # time from serve to the ball landing on the other side
var time_elapsed: float
var serving: bool

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if Input.is_action_just_pressed("ball_serve"): # press B for this action
		serving = true
		
	if serving:
		time_elapsed += delta
		if time_elapsed <= serve_duration:
			var percentageTravelled = time_elapsed/serve_duration
			# lerp takes a "weight" input defined between 0 and 1 that dictates where the object will
			# be positioned along the defined path. 0 means start of the path. 1 means end of the path.
			# so we want the ball to go from 0 to 1 by amount delta every frame. Our "weight", which
			# I've labelled as percentage travelled, is therefore the fraction of the time elapsed over
			# the total duration of the serve we defined earlier
			
			# see section "Quadratic Bezier" in this link: https://docs.godotengine.org/en/stable/tutorials/math/beziers_and_curves.html
			var q0 = ballPosition_initial.lerp(vectorAboveNet,percentageTravelled)
			var q1 = vectorAboveNet.lerp(ballPosition_final,percentageTravelled)
			position = q0.lerp(q1,percentageTravelled)
			serving = true
