extends Area2D

func _ready():
	body_entered.connect(on_body_entered)
func _draw():
	draw_circle(Vector2.ZERO, 5, Color.WHITE)
func on_body_entered(body):
	if body.name == "player":
		get_tree().current_scene.add_score()
		queue_free()
