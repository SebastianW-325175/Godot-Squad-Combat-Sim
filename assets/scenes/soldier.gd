extends Node2D

signal inspected(soldier : Node2D);
const SUPPRESSION_THRESHOLD := 0.2;
const EFFECTIVE_ACCURACY := 0.4;
const PUSH_SPEED := 20.0;

@export_enum("Polish", "German") var side : int = Side.POLISH;
var action := Action.IDLE;
var target : Node2D;
@export var weapon : Weapon;
var initiative : float;
var health := 100.0;
var awareness := 1.0;
var suppression := 0.0;
var cover := 0.0;
@export_enum("Defend", "Attack") var task : int = Task.DEFEND;
var being_inspected := false;

func update_animation() -> void:
	var action_name = Action.action_to_string(action);
	$AnimationPlayer.play("action_animations/%s" % action_name);

func update_action() -> void:
	if(health == 0):
		action = Action.DEAD;
		return;
	if(suppression > SUPPRESSION_THRESHOLD):
		action = Action.COVER;
		return;
	if(target != null):
		if(task != Task.ATTACK):
			action = Action.SHOOT;
			return;
		else:
			if(
				weapon.get_accuracy().sample(
					target.global_position.distance_to(global_position) / weapon.get_range()
				) < EFFECTIVE_ACCURACY
			):
				action = Action.PUSH;
				return;
			else:
				action = Action.SHOOT;
				return;
	action = Action.WATCH;
	return;

func set_weapon(new_weapon : Weapon) -> void:
	weapon = new_weapon;

func attack() -> void:
	var hit_roll = randf_range(0.0, 1.0);
	$AnimationPlayer.play("action_animations/shoot");
	if(
		weapon.get_accuracy().sample(
			target.global_position.distance_to(global_position) / weapon.get_range()
		) > hit_roll
	):
		target.take_damage(weapon.get_damage());
	else:
		play_bullet_miss_particles();
	target.suppression += weapon.get_suppression();

func take_damage(damage: float) -> void:
	if(action == Action.COVER):
		var cover_roll = randf_range(0.0, 1.0);
		if(cover_roll > cover):
			health = max(0, health - damage);
			play_bullet_hit_particles();
	else:
		health = max(0, health - damage);
		play_bullet_hit_particles();
	if(health == 0):
		action = Action.DEAD;
		update_animation();

func play_bullet_miss_particles() -> void:
	var particles = $BulletMissParticles;
	particles.global_position = target.global_position;
	particles.emitting = true;

func play_bullet_hit_particles() -> void:
	var particles = $BulletHitParticles;
	particles.emitting = true;

func has_valid_target() -> bool:
	var result : bool = (target != null and target.side != side and target.health > 0 and target.action != Action.COVER);
	return result;

func update_inspector() -> void:
	if(not being_inspected): return;
	var inspector : Control = $SoldierInspector;
	if(inspector == null):
		push_warning("Attempted updating inspector of soldier %s, but no inspector present." % self);
		return;
	inspector.set_side(side);
	inspector.set_action(action);
	inspector.set_target(target);
	inspector.set_weapon(weapon);
	inspector.set_initiative(initiative);
	inspector.set_health(health);
	inspector.set_suppression(suppression);
	inspector.set_cover(cover);
	inspector.set_effective_accuracy(EFFECTIVE_ACCURACY);
	inspector.queue_redraw();

func _on_button_pressed() -> void:
	inspected.emit(self);
