#8 youtube tutorials and various google searches later...
extends CharacterBody2D
var speed = 200
var pacman = Color.YELLOW
func _draw():
	draw_circle(Vector2.ZERO, 15, pacman)
	var mouth = PackedVector2Array([
		Vector2(0,0),
		Vector2(15,-7),
		Vector2(15,7)
	])
	draw_colored_polygon(mouth, Color.BLACK)
func _physics_process(_delta):
	var direction = Vector2.ZERO
	if Input.is_action_pressed("ui_right"):
		direction.x = 1
	elif Input.is_action_pressed("ui_left"):
		direction.x = -1
	if Input.is_action_pressed("ui_down"):
		direction.y = 1
	elif Input.is_action_pressed("ui_up"):
		direction.y = -1
	direction = direction.normalized()
	velocity = direction*speed
	move_and_slide()
