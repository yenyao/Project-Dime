extends CharacterBody3D

# character speed
@export var speed = 10

var target_velocity = Vector3.ZERO

func _physics_process(delta):
	# input direction vector
	var direction = Vector3.ZERO
	
	# amount moved when keys are pressed
	if Input.is_action_pressed("move_left"):
		direction.z += -1
	if Input.is_action_pressed("move_right"):
		direction.z += 1
	if Input.is_action_pressed("move_forward"):
		direction.x += 1
	if Input.is_action_pressed("move_back"):
		direction.x += -1

	# normalising direction for diagonal movement
	if direction != Vector3.ZERO:
		direction = direction.normalized()
		# setting the basis property will affect the rotation of the node.
		#$Libero.basis = Basis.looking_at(direction)
		
	target_velocity.x = direction.x * speed
	target_velocity.z = direction.z * speed
	
	# moving the character
	velocity = target_velocity
	move_and_slide()
	changeScore()

# TODO - Remove key input once we can begin implementing ball/player/court interaction
# TODO - Also means removing key input from project settings
func changeScore() -> void:
	if Input.is_action_just_pressed("add_score"):
		ScoreManager.increaseScore()
	if Input.is_action_just_pressed("subtract_score"):
		ScoreManager.decreaseScore()
	if Input.is_action_just_pressed("reset_score"):
		ScoreManager.resetScore()
