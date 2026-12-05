class_name Action

enum {
	IDLE,
	WATCH,
	AIM,
	SHOOT,
	COVER,
	DEAD,
	PUSH,
}

const action_dict := {
	Action.IDLE: "idle",
	Action.WATCH: "watch",
	Action.AIM: "aim",
	Action.SHOOT: "shoot",
	Action.COVER: "cover",
	Action.DEAD: "dead",
	Action.PUSH: "push",
}

static func action_to_string(action) -> String:
	return action_dict[action];
