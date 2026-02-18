extends Control

var coins = 2;

func _ready():
	$textAnim.play("anim");
	$Timer.start();
	
	if (Global.items.fan.enabled): coins += 1;
	if (Global.items.binnitoy.enabled): coins += 2;
	$coins.text = "COINS EARNED: " + str(coins);
	Global.money += coins;
	

func save_data():
	var file = File.new();
	var _json = {};
	if (file.file_exists("user://save.json")):
		file.open("user://save.json",File.READ);
		_json = JSON.parse(file.get_as_text()).result;
		file.close();
	if (!_json.has("night") || _json.night < Global.current_night): _json.night = Global.current_night;
	_json.money = Global.money;
	file.open("user://save.json",File.WRITE);
	file.store_string(to_json(_json));
	file.close();

func winTimeout():
	Global.current_night += 1;
	save_data();
	get_tree().change_scene("res://scenes/menu/menu.tscn");
