extends Node

var cam_status = false;
onready var obj : MeshInstance = get_tree().get_nodes_in_group("goldenFreddy")[0];
onready var player : Camera = get_tree().get_nodes_in_group("PlayerCam")[0];
onready var game = get_tree().current_scene;
var random : RandomNumberGenerator = RandomNumberGenerator.new();
var safe = false;

func _ready(): random.randomize();

func _process(_delta):
	if (!Global.items.golden.enabled): return;
	if (cam_status != (!player.current)):
		cam_status = !player.current;
		
		if (cam_status):
			if (obj.visible): $Timer.start(0.75);
		else:
			if (!obj.visible && !safe):
				obj.visible = (random.randi_range(1,3) == 1);
			if (obj.visible): $Timer.start(1.5);
			safe = false;

func _on_Timer_timeout():
	obj.visible = false;
	if (cam_status): safe = true;
	else: game.show_jumpscare("golden");
