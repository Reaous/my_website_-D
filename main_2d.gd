extends Control
@onready var control: Control = $"."
@onready var scroll_container: ScrollContainer = $VBoxContainer/ScrollContainer
@onready var current_page: Control = $VBoxContainer/ScrollContainer/Control
@onready var history :Array[String] = []
@onready var current_scene_name :String = "yourwebsite.com"
@onready var is_going_back : bool = false
@onready var menu_button: MenuButton = $VBoxContainer/PanelContainer/GridContainer/MenuButton
@onready var bookmark_scenes : Dictionary ={0 : "yourwebsite.com"}
@onready var searchbad: LineEdit = $VBoxContainer/PanelContainer/GridContainer/searchbad


##the webpages scenes uh uh uh im tired asf fuck me
const HACKERNEWS_COM = preload("uid://dgvl78i7ergf8")
const _1 = preload("uid://d0gqsw6r0731o")
const ANNAS_ARCHIVE = preload("uid://53tk1yktbqsc")
const WIKIPEDIA_COM = preload("uid://cwa05epn3hskr")
const CROSSAINT = preload("uid://dsq3m08rx37rr")
const CAT = preload("uid://c2va60k41v351")
const HACKCLUB = preload("uid://b4gccy4714esx")
const _1979 = preload("uid://b3x81megnufac")
const END = preload("uid://bw0mdyi75n1ku")


var dict_names = {"hackernews.com":HACKERNEWS_COM , "yourwebsite.com":_1,"annasarchive.com":ANNAS_ARCHIVE,"wikipedia.com":WIKIPEDIA_COM ,
					"croissant.com":CROSSAINT , "cat.com":CAT, "hackclub.com":HACKCLUB, "1979.com":_1979 , "end.com":END}

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	var popup: PopupMenu = menu_button.get_popup()
	popup.id_pressed.connect(_on_menu_button_pressed)
	Globals.scene_change.connect(change_the_scene)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func change_the_scene(scene_name) :
	if dict_names.has(scene_name):
		if not is_going_back and current_scene_name != scene_name:
			history.push_back(current_scene_name)
		if current_page != null:
			scroll_container.remove_child(current_page)
			current_page.queue_free()
		var scene_dict = (dict_names[scene_name])
		var scene_to_be_inst = scene_dict.instantiate()
		scroll_container.add_child(scene_to_be_inst)
		current_page = scene_to_be_inst
		scroll_container.scroll_vertical = 0
		current_scene_name = scene_name
		searchbad.placeholder_text = scene_name
		is_going_back = false


func _on_back_pressed() -> void:
	if history.is_empty():
		return
	is_going_back = true
	change_the_scene(history.pop_back())
	
func _on_menu_button_pressed(id:int)-> void:
	var popup :PopupMenu = menu_button.get_popup()
	var index :int = popup.get_item_index(id)
	for i in popup.item_count:
		popup.set_item_checked(i,i==index)
	if bookmark_scenes.has(id):
		change_the_scene(bookmark_scenes[id])


func _on_button_2_text_submitted(new_text: String) -> void:
	if dict_names.has(new_text):
		change_the_scene(new_text)
	elif dict_names.has(new_text +"com"):
		change_the_scene(new_text + "com")
