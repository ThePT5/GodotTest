extends Node2D
class_name Spawner

var trashList : Array
var localPos = self.position
const TRASH = preload("res://Trash.tscn")

func _ready() -> void:
	for i in 20:
		var nTrash = TRASH.instantiate()
		trashList.append(nTrash)
		add_child(nTrash)

func _on_timer_timeout() -> void:
	var chosenTrash = trashList.front()
	trashList.pop_front()
	trashList.push_back(chosenTrash)
	print(trashList)
	chosenTrash.setNewLocation(Vector2(randf_range(5, self.scale.x), self.position.y))
