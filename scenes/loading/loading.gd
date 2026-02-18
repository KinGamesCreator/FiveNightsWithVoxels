extends Control

func _on_Timer_timeout(): get_tree().change_scene("res://scenes/game/game.tscn");

func _ready():
	$nightNumber/ResizeLabel.text = "Night " + str(Global.current_night);
	$nightNumber.visible = true;
