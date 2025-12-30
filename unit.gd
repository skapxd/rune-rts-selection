extends CharacterBody2D

var is_selected = false:
	set(value):
		is_selected = value
		$SelectionVisual.visible = value

var target_position = Vector2.ZERO
var is_moving = false
@export var speed = 200.0

func _ready():
	add_to_group("units")
	$SelectionVisual.visible = is_selected
	target_position = global_position

func move_to(pos):
	target_position = pos
	is_moving = true

func _physics_process(_delta):
	if is_moving:
		var direction = (target_position - global_position).normalized()
		var distance = global_position.distance_to(target_position)
		
		if distance > 5:
			velocity = direction * speed
			move_and_slide()
		else:
			velocity = Vector2.ZERO
			is_moving = false

func play_selected_sound():
	print("Honk! (Audio played)")
	if $AudioStreamPlayer2D.stream:
		$AudioStreamPlayer2D.play()

