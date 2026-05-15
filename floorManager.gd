extends Node3D
@export var initialGridWeight: int = 5
@export var initialGridHeight: int = 5
@export var block_scene: PackedScene
@export var block_distance: float = 2
var floor: Array[Array] = []
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	_generateFloor(initialGridWeight, initialGridHeight);
		
func _generateFloor(weight: int, height: int) -> void:
	print("Generating Floor...")
	floor.resize(weight)
	for x in range(weight):
		floor[x] = []
		floor[x].resize(height)
		
	for x in range(weight):
		for y in range(height):
			var newBlock = block_scene.instantiate()
			newBlock.position = Vector3(x*block_distance, 0, y*block_distance)
			
			add_child(newBlock)
			floor[x][y] = newBlock
	
	
	
