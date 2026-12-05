extends Node2D

@export var initial_polish_soldiers := 0;
@export_enum("Defend", "Attack") var polish_task;
@export_enum("Defend", "Attack") var german_task;
@export var initial_german_soldiers := 0;
var action_queue = [];
var polish_soldiers = [];
var german_soldiers = [];
var inspector_instance : Control;

func _ready() -> void:
	polish_task = Task.int_to_enum(polish_task);
	german_task = Task.int_to_enum(german_task);
	spawn_soldier(Side.GERMAN, german_task, initial_german_soldiers);
	spawn_soldier(Side.POLISH, polish_task, initial_polish_soldiers);
	action_queue.sort_custom(func(a, b): return a.initiative > b.initiative);

func run_turn() -> void:
	for soldier in action_queue:
		soldier.update_action();
	for soldier in action_queue:
		handle_action(soldier);

func handle_action(soldier: Node2D) -> void:
	match(soldier.action):
		Action.DEAD:
			action_queue.remove_at(action_queue.find(soldier));
			pass;
		Action.WATCH:
			soldier.target = get_nearest_enemy(soldier);
		Action.SHOOT:
			if(soldier.has_valid_target()): soldier.attack();
			else: soldier.target = null;
		Action.COVER:
			soldier.cover = 0.95;
			soldier.suppression = min(soldier.suppression * 0.7, soldier.suppression - 0.1);
		Action.PUSH:
			var new_tween := get_tree().create_tween();
			new_tween.tween_property(soldier, "position",
				soldier.position + Vector2.RIGHT.rotated(
					soldier.global_position.angle_to_point(
						soldier.target.global_position)
					) * soldier.PUSH_SPEED,
					1.0
				)
		_:
			pass;
	soldier.update_animation();
	if(soldier.inspected): soldier.update_inspector();

func spawn_soldier(side, task, count : int = 1) -> void:
	while(count > 0):
		var soldier_scene : PackedScene;
		match(side):
			Side.POLISH:
				soldier_scene = load("res://assets/scenes/polish_soldier.tscn");
			Side.GERMAN:
				soldier_scene = load("res://assets/scenes/german_soldier.tscn")
		var instance = soldier_scene.instantiate();
		instance.inspected.connect(_on_soldier_inspected);
		instance.initiative = randf_range(0.0, 1.0);
		if(side == Side.POLISH):
			instance.position.x = randi_range(-100, -50);
			polish_soldiers.append(instance);
		else:
			instance.position.x = randi_range(50, 100);
			german_soldiers.append(instance);
		instance.position.y = randi_range(-50, 50);
		instance.task = task;
		action_queue.append(instance);
		add_child(instance);
		count = count - 1;

func get_nearest_enemy(source_soldier : Node2D) -> Node2D:
	var closest_enemy : Node2D = null;
	var closest_distance : float = 9223372036854775807.0;
	for target_soldier in action_queue:
		if(
			target_soldier == source_soldier or 
			target_soldier.side == source_soldier.side or 
			target_soldier.action == Action.DEAD or
			target_soldier.action == Action.COVER
		): continue;
		var distance = source_soldier.position.distance_to(target_soldier.position);
		if( distance < closest_distance):
			closest_enemy = target_soldier;
			closest_distance = distance;
	return closest_enemy;

func get_inspector_instance() -> Control:
	if(inspector_instance == null):
		var inspector_resource := load("res://assets/scenes/soldier_inspector.tscn");
		inspector_instance = inspector_resource.instantiate();
	return inspector_instance;

func _on_soldier_inspected(soldier: Node2D) -> void:
	var inspector := get_inspector_instance();
	var parent := inspector.get_parent();
	if(parent != null):
		parent.being_inspected = false;
		inspector.reparent(soldier, false);
	else:
		soldier.add_child(inspector)
	soldier.being_inspected = true;

func _on_deadzone_button_pressed() -> void:
	var inspector := get_inspector_instance();
	var parent := inspector.get_parent();
	if(parent != null):
		parent.being_inspected = false;
		parent.remove_child(inspector);
