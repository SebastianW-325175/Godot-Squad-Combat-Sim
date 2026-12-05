extends Control

func set_time_display(timestring : String) -> void:
	var time_strings = timestring.rsplit(":", false);
	$HourArm.rotation = fmod( float(time_strings[0])/12.0, 2.0 ) * PI*2;
	$MinuteArm.rotation = float(time_strings[1])/60.0 * PI*2;
	$SecondArm.rotation = float(time_strings[2])/60.0 * PI*2;
	$Label.text = timestring;


func _on_mouse_entered() -> void:
	var tween := get_tree().create_tween();
	tween.tween_property($Label, "modulate", Color("FFFFFFFF"), 1.0);

func _on_mouse_exited() -> void:
	var tween := get_tree().create_tween();
	tween.tween_property($Label, "modulate", Color("FFFFFF00"), 1.0);
