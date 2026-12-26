extends Control
@onready var cat = $cat
const JOB_APPLICATION :Texture2D = preload("uid://cnea3rytieeb7")


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_titles__meta_clicked(meta: Variant) -> void:
	var tween = get_tree().create_tween()
	tween.tween_property(cat,"scale",Vector2(1,1),1)
	await tween.finished 
	await get_tree().create_timer(0.4).timeout
	cat.texture = JOB_APPLICATION
	await get_tree().create_timer(0.5).timeout
	cat.visible =false
