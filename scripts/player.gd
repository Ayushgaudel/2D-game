extends CharacterBody2D
@onready var coin: AudioStreamPlayer = $coin
@onready var die: AudioStreamPlayer = $die
@onready var jump: AudioStreamPlayer = $jump
@onready var sprite: AnimatedSprite2D = $AnimatedSprite2D
@onready var camera_2d: Camera2D = $Camera2D


@onready var score: Label = %score
@onready var spawn_point = global_position
@onready var dust = preload("res://scenes/dust.tscn")
func respawn():
	global_position = spawn_point
	velocity = Vector2.ZERO
	
const SPEED = 300.0
const JUMP_VELOCITY = -600


var start_position = Vector2(0, 0)
var coin_cointer = 0 

var is_in_ground = true

func _physics_process(delta: float) -> void:
	
	if is_in_ground == false and is_on_floor() == true:
		var instance = dust.instantiate()
		instance.global_position = $Marker2D.global_position 
		get_parent().add_child(instance)
	
	is_in_ground = is_on_floor()
	# Add the gravity.
	if not is_on_floor():
		
		velocity += get_gravity() * delta
		sprite.flip_v = velocity.y < 0
	# Handle jump.
	if Input.is_action_just_pressed("jump") and is_on_floor():
		velocity.y = JUMP_VELOCITY
		jump.play()
		camera_2d.trigger_shake()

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
