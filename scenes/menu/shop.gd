extends Panel

func _process(_delta):
	$coins.text = "Coins: " + str(Global.money);
	

func save_data():
	var file = File.new();
	var _json = {};
	if (file.file_exists("user://save.json")):
		file.open("user://save.json",File.READ);
		_json = JSON.parse(file.get_as_text()).result;
		file.close();
	_json.money = Global.money;
	_json.items = Global.items;
	file.open("user://save.json",File.WRITE);
	file.store_string(to_json(_json));
	file.close();

func _on_backButton_pressed():
	save_data();
	get_parent().get_node("initial").visible = true;
	visible = false;

func _on_Button_pressed(): $adPanel.visible = false;
