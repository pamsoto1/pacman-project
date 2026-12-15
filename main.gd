extends Node2D

var score = 0

var dot_scene = preload("res://dots.tscn")
var ghost_scene = preload("res://ghost.tscn")

var tile_size = 40
var maze_start = Vector2(100, 80)
#i couldnt figure out how to make the maze so i just googled and it said to do it like this
var maze = [
	"###############",
	"#.....#.......#",
	"#.###.#.###.#.#",
	"#.#...#...#.#.#",
	"#.#.#####.#.#.#",
	"#.............#",
	"###.#.###.#.###",
	"#...#.....#...#",
	"#.####.#.####.#",
	"#.............#",
    "###############"
]


func _ready():
	create_maze()
	create_dots()
	create_ghost()


func create_maze():
	for row in range(maze.size()):
		for col in range(maze[row].length()):

			if maze[row][col] == "#":
				create_wall(col, row)


func create_wall(col, row):
	var wall = StaticBody2D.new()

	wall.position = maze_start + Vector2(
		col * tile_size + tile_size / 2,
		row * tile_size + tile_size / 2
	)

	add_child(wall)

	var visual = Polygon2D.new()

	visual.polygon = PackedVector2Array([
		Vector2(-20, -20),
		Vector2(20, -20),
		Vector2(20, 20),
		Vector2(-20, 20)
	])

	visual.color = Color.DODGER_BLUE
	wall.add_child(visual)

	var collision = CollisionShape2D.new()
	var shape = RectangleShape2D.new()

	shape.size = Vector2(40, 40)
	collision.shape = shape

	wall.add_child(collision)


func add_score():
	score += 10
	$ScoreLabel.text = "Score: " + str(score)


func create_dots():
	for row in range(maze.size()):
		for col in range(maze[row].length()):

			if maze[row][col] == ".":
				var dot = dot_scene.instantiate()

				dot.position = maze_start + Vector2(
					col * tile_size + tile_size / 2,
					row * tile_size + tile_size / 2
				)

				add_child(dot)


func create_ghost():
	var ghost = ghost_scene.instantiate()

	ghost.position = Vector2(640, 460)

	add_child(ghost)
