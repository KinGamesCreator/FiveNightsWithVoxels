extends ResizeButton

export(String, "fan","binnitoy", "clock", "generator", "golden") var item = "fan";
export(int) var prize = 0;

func _ready():
	reset();
	connect("visibility_changed",self,"reset");

func _pressed():
	if (Global.items[item].bought):
		Global.items[item].enabled = !Global.items[item].enabled;
		reset();
	else:
		if (Global.money >= prize):
			Global.items[item].bought= true;
			Global.items[item].enabled= true;
			Global.money -= prize;
			reset();
		pass;

func reset():
	if (!Global.items[item].bought):
		text = "BUY " + str(prize) + "$";
		get("custom_styles/normal").bg_color = Color(2.0/255.0,36.0/255.0,0.0/255.0);
		get("custom_styles/normal").border_color = Color(63.0/255.0,101.0/255.0,56.0/255.0);
	else:
		if (Global.items[item].enabled):
			get("custom_styles/normal").bg_color = Color(50.0/255.0,140.0/255.0,50.0/255.0);
			get("custom_styles/normal").border_color = Color(70.0/255.0,200.0/255.0,50.0/255.0);
			text = "ENABLED";
			$"../../../../../../selection".play();
		else:
			get("custom_styles/normal").bg_color = Color(140.0/255.0,50.0/255.0,50.0/255.0);
			get("custom_styles/normal").border_color = Color(200.0/255.0,50.0/255.0,50.0/255.0);
			text = "DISABLED";
			$"../../../../../../selection".play();
