extends Control

var weapon_range := 0.0;
var effective_accuracy := 1.0;

func _draw() -> void:
	draw_circle(Vector2.ZERO, weapon_range, Color.RED, false, 1.0, false);
	draw_circle(Vector2.ZERO, weapon_range * effective_accuracy, Color.YELLOW, false, 1.0, false);

func set_side(side) -> void:
	$PanelContainer/MarginContainer/VBoxContainer/LabelSide.text = "Side: %s" % Side.side_to_string(side);

func set_action(action) -> void:
	$PanelContainer/MarginContainer/VBoxContainer/LabelAction.text = "Action: %s" % Action.action_to_string(action);

func set_target(target: Node2D) -> void:
	var text : String;
	if(target == null):
		text = "none";
		$TargetBox.position = Vector2.ZERO;
		$TargetBox.visible = false;
	else: 
		text = target.to_string();
		$TargetBox.global_position = target.global_position;
		$TargetBox.visible = true;
	$PanelContainer/MarginContainer/VBoxContainer/LabelTarget.text = "Target: %s" % text

func set_weapon(weapon: Weapon) -> void:
	$PanelContainer/MarginContainer/VBoxContainer/LabelWeapon.text = "Weapon: %s" % weapon.get_name();
	weapon_range = weapon.get_range();

func set_initiative(initiative: float) -> void:
	$PanelContainer/MarginContainer/VBoxContainer/LabelInitiative.text = "Initiative: %s" % initiative;

func set_health(health: float) -> void:
	$PanelContainer/MarginContainer/VBoxContainer/LabelHealth.text = "Health: %s" % health;

func set_suppression(suppression: float) -> void:
	$PanelContainer/MarginContainer/VBoxContainer/LabelSuppression.text = "Suppression: %s" % suppression;

func set_cover(cover: float) -> void:
	$PanelContainer/MarginContainer/VBoxContainer/LabelCover.text = "Cover: %s" % cover;

func set_effective_accuracy(new_effective_accuracy: float) -> void:
	effective_accuracy = new_effective_accuracy;
