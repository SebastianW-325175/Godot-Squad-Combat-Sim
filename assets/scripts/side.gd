class_name Side

enum {
	POLISH,
	GERMAN,
}
const side_dict := {
	Side.POLISH: "polish",
	Side.GERMAN: "german"
}

static func side_to_string(side) -> String:
	return side_dict[side];
