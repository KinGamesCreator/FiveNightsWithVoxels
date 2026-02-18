extends TextureRect

onready var text_item = get_tree().get_nodes_in_group("shop_data_item")[0];
export var help_text = "";

func _ready():
	connect("mouse_entered",self,"_mouse_entered");

func _mouse_entered():
	if (text_item.text != help_text):
		text_item.text = help_text;
		$"../../../../../../../../../option".play();
