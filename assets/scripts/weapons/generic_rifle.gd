class_name GenericRifle extends Weapon

var accuracy_curve : Curve = preload("res://assets/scripts/weapons/generic_rifle_accuracy_curve.tres");

func get_weapon_name() -> String:
	return "Generic Rifle";

func get_range() -> float:
	return 200.0;

func get_accuracy() -> Curve:
	return accuracy_curve;

func get_suppression() -> float:
	return 0.15;

func get_damage() -> float:
	return 100.0;
