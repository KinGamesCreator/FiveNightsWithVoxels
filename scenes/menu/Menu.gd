extends Control

var current_night = 1;

var night_levels = [[3,4,0,0],[5,4,1,0],[6,6,2,1],[5,5,6,3],[5,7,5,5],[10,12,16,4]];

"""INIT"""
func _ready():
	reset_menu();

"""RESTART MENU"""
func reset_menu():
	load_data();
	refresh_buttons();
	for i in get_children():
		i.visible = false;
	$initial.visible = true;
	$initial/btn_shop/AnimationPlayer.play("titilear");
	#$shop.visible = true;

"""LOAD AND SAVE GAME DATA"""
func load_data():
	var _json = {};
	var file = File.new();
	if (file.file_exists("user://save.json")):
		file.open("user://save.json",File.READ);
		_json = JSON.parse(file.get_as_text()).result;
		file.close();
	if (_json.has("night")): current_night = _json.night;
	if (_json.has("items")): Global.items = _json.items;
	if (_json.has("money")): Global.money = _json.money;
	else: current_night = 1;

"""RESET INITIAL MENU BUTTONS"""
func refresh_buttons():
	$initial/btn_continue.disabled = false;
	$initial/btn_extra_night.disabled = false;
	$initial/btn_custom_night.disabled = false;
	
	$initial/btn_continue/Label.text = "Night " + str(min(5,current_night));
	if (current_night == 1): $initial/btn_continue.disabled = true;
	if (current_night < 6): $initial/btn_extra_night.disabled = true;
	if (current_night < 7): $initial/btn_custom_night.disabled = true;

"""NEW GAME"""
func new_game():
	current_night = 1;
	Global.current_night = 1;
	Global.IAs_default = night_levels[0];
	game_ready();
"""CONTINUE"""
func continue_game():
	current_night = min (current_night,5);
	Global.current_night = current_night;
	Global.IAs_default = night_levels[current_night-1];
	game_ready();
"""SIX NIGHT"""
func six_night():
	current_night = 6;
	Global.current_night = current_night;
	Global.IAs_default = night_levels[current_night-1];
	game_ready();
"""CUSTOM NIGHT"""
func custom_night():
	$initial.visible = false;
	$customNight.visible = true;
"""START NIGHT"""
func game_ready():
	get_tree().change_scene("res://scenes/loading/loading.tscn");

func _on_skip_timer_timeout():
	if (current_night < 7 && !$initial/AspectRatioContainer.visible):
		$initial/AspectRatioContainer/TextureRect.texture.current_frame = 0;
		$initial/AspectRatioContainer.visible = true;

func _on_skip_nights_pressed():
	if ($initial/AspectRatioContainer/TextureRect.texture.current_frame > 10):
		Global.current_night = 7;
		save_data();
		get_tree().reload_current_scene();

func save_data():
	var file = File.new();
	var _json = {};
	if (file.file_exists("user://save.json")):
		file.open("user://save.json",File.READ);
		_json = JSON.parse(file.get_as_text()).result;
		file.close();
	if (!_json.has("night") || _json.night < Global.current_night): _json.night = Global.current_night;
	file.open("user://save.json",File.WRITE);
	file.store_string(to_json(_json));
	file.close();


func _on_btn_shop_pressed():
	$initial.visible = false;
	$shop.visible = true;

func _on_close_pressed(): $initial/aviso.visible = false;
