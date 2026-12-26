extends Control
@onready var cat = $cat
const JOB_APPLICATION :Texture2D = preload("uid://cnea3rytieeb7")
const CAT_LAUGH :Texture2D = preload("uid://2di4w0cs3ktr")
var  job :bool= false

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_titles__meta_clicked(meta: Variant) -> void:
	if job == false :
		job = true
		cat.visible = true
		cat.texture =CAT_LAUGH
		var tween = get_tree().create_tween()
		tween.tween_property(cat,"scale",Vector2(1,1),1)
		await tween.finished 
		await get_tree().create_timer(0.4).timeout
		cat.texture = JOB_APPLICATION
		await get_tree().create_timer(1).timeout
		cat.visible =false
		job = false


func _on_button_pressed() -> void:
	Globals.scene_change.emit("yourwebsite.com")
