extends Node

var IAs_default = [0,0,0,0];
var current_night = 1;
var first_open = true;

var money = 0;
var items = {
	"fan" : {
		"bought" : false,
		"enabled" : false
	},
	"binnitoy" : {
		"bought" : false,
		"enabled" : false
	},
	"clock" : {
		"bought" : false,
		"enabled" : false
	},
	"generator" : {
		"bought" : false,
		"enabled" : false
	},
	"golden" : {
		"bought" : false,
		"enabled" : false
	}
}

func _input(event):
	if (event.is_action_pressed("fullscreen")):
		OS.window_fullscreen = !OS.window_fullscreen;


