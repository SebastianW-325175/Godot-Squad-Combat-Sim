extends Node2D

@export var hour := 12;
@export var minute := 0;
@export var second := 0;
signal hour_changed;
signal minute_changed;
signal second_changed;

func set_time(timestring : String) -> void:
	var time_strings = timestring.rsplit(":", false);
	if(time_strings.size() > 0):
		hour = int(time_strings[0]);
	if(time_strings.size() > 1):
		minute = int(time_strings[1])
	if(time_strings.size() > 2):
		second = int(time_strings[2])

func start() -> void:
	$Timer.start();

func stop() -> void:
	$Timer.stop();

func add_seconds(seconds : int) -> void:
	second += seconds;
	second_changed.emit();
	if(second >= 60):
		var second_overflow := second - 59;
		second = 0;
		minute += ceil(second_overflow/60.0);
		minute_changed.emit();
		if(minute >= 60):
			var minute_overflow := minute - 59;
			minute = 0;
			hour += ceil(minute_overflow/60.0);
			if(hour >= 24):
				hour = 0;
			hour_changed.emit()

func _on_timer_timeout() -> void:
	add_seconds(1);

func _to_string() -> String:
	return "%02d:%02d:%02d" % [hour, minute, second];
