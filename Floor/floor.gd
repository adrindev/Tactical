extends CSGBox3D

enum FloorType { BASE, WATER, MUD, FIRE }

var block_type: FloorType = FloorType.BASE

func changeType(type: FloorType) -> void:
	pass
