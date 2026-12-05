class_name Task

enum {
	DEFEND,
	ATTACK,
}

static func int_to_enum(value: int):
	match(value):
		0: return DEFEND;
		1: return ATTACK;
