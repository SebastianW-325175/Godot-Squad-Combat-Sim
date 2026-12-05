extends Control

func _ready() -> void:
	$CenterPivot/Battlefield/TimeTracker.second_changed.connect(_on_time_tracker_second_changed);

func _on_time_tracker_second_changed() -> void:
	$TopRightPivot/Watch.set_time_display($CenterPivot/Battlefield/TimeTracker.to_string());
	$CenterPivot/Battlefield.run_turn();

func _on_button_pressed() -> void:
	$CenterPivot/Battlefield/TimeTracker.start();
	$StartButtonAnchor/Button.visible = false;
