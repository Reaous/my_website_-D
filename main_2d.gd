extends Control
@onready var control: Control = $"."
const HACKERNEWS_COM = preload("uid://dgvl78i7ergf8")
@onready var scroll_container: ScrollContainer = $VBoxContainer/ScrollContainer
@onready var current_page: Control = $VBoxContainer/ScrollContainer/Control
const _1 = preload("uid://d0gqsw6r0731o")

var dict_names = {"hackernews.com":HACKERNEWS_COM , "yourwebsite.com":_1}

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	Globals.scene_change.connect(change_the_scene)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func change_the_scene(scene_name) :
	if dict_names.has(scene_name):
		if current_page != null:
			scroll_container.remove_child(current_page)
			current_page.queue_free()
		var scene_dict = (dict_names[scene_name])
		var scene_to_be_inst = scene_dict.instantiate()
		scroll_container.add_child(scene_to_be_inst)
		current_page = scene_to_be_inst
		scroll_container.scroll_vertical = 0
