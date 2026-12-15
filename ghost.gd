extends CharacterBody2D

var speed = 100
var ghost = Color.RED
func _draw():
	draw_circle(Vector2.ZERO, 15, ghost)
func _physics_process(_delta):
	var player = get_parent().get_node("player")
	var direction = (player.position - position).normalized()
	velocity = direction * speed
	move_and_slide()
