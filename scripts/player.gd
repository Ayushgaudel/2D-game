extends CharacterBody2D
@onready var coin: AudioStreamPlayer = $coin
@onready var die: AudioStreamPlayer = $die
@onready var jump: AudioStreamPlayer = $jump
@onready var sprite: AnimatedSprite2D = $AnimatedSprite2D


@onready var score: Label = %score

const SPEED = 300.0
const JUMP_VELOCITY = -800

var start_position = Vector2(0, 0)
var coin_cointer = 0 


func respawn():
	velocity = Vector2.ZERO
	self.global_position = Vector2(0, 0)





func _physics_process(delta: float) -> void:
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta
		sprite.flip_v = velocity.y < 0
	# Handle jump.
	if Input.is_action_just_pressed("jump") and is_on_floor():
		velocity.y = JUMP_VELOCITY
		jump.play()

	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var direction := Input.get_axis("left", "right")
	if direction > 0:
		sprite.flip_h = false
	elif direction < 0:
		sprite.flip_h = true
	
			
		
	if direction:
		velocity.x = direction * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)

	move_and_slide()
	if direction != 0:
		sprite.play("run")
	else:
		sprite.play("idle")


	if position.y > 1000:
		
		position = start_position
 


func _on_area_2d_area_entered(area: Area2D) -> void:
	if area.is_in_group("coin"):
		set_coin(coin_cointer + 1 )
	


func set_coin(new_coin_coint: int) -> void:
	coin_cointer = new_coin_coint
	score.text = "COIN COUNT: " + str(coin_cointer)
	coin.play()
