extends Control


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_rich_text_label_meta_clicked(meta: Variant) -> void:
	Globals.scene_change.emit("croissant.com")


func _on_rich_text_label_3_meta_clicked(meta: Variant) -> void:
	Globals.scene_change.emit("cat.com")


func _on_rich_text_label_4_meta_clicked(meta: Variant) -> void:
	Globals.scene_change.emit("hackclub.com")


func _on_rich_text_label_11_meta_clicked(meta: Variant) -> void:
	Globals.scene_change.emit("1979.com")
