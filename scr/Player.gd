class_name Player extends TileObject

const SPEED: float = 300.0
const JUMP_VELOCITY: float = -400.0

var frozen: bool = false
var bag_is_open : bool = false


@onready var hud_label: Label = $PlayerHUD/HUDBg/Label

func _ready() -> void:
	super()
	update_hud()

func _physics_process(_delta: float) -> void:
	var movement_dir: Vector2i = Vector2i(0, 0)
	if frozen:
		return
	if Input.is_action_pressed("ui_left"):
		movement_dir = Vector2i(-1, 0)
	elif Input.is_action_pressed("ui_right"):
		movement_dir = Vector2i(1, 0)
	elif Input.is_action_pressed("ui_up"):
		movement_dir = Vector2i(0, -1)
	elif Input.is_action_pressed("ui_down"):
		movement_dir = Vector2i(0, 1)
	if movement_dir:	
		if can_move_on_grid(movement_dir):
			move_on_grid(movement_dir)
			movementBounce()
			$MoveSFX.play()
		elif can_interact_on_grid(movement_dir):
			get_interacted_tileobject_from_dir(movement_dir).interact(self)
			attackBounce(movement_dir)
		elif can_attack_grid(movement_dir):
			$AttackSFX.play()
			get_attacked_tileobject_from_dir(movement_dir).hurt(self, 1)
			attackBounce(movement_dir)
		frozen = true
		await get_tree().create_timer(0.05).timeout
		level_grid.do_tick()
		await get_tree().create_timer(0.05).timeout
		frozen = false

func hurt(attacker : TileObject, amount : int) -> void:
	super(attacker, amount)
	Console.combat(attacker.internal_name + " attacks you for " + str(amount) + " damage.")
	$Camera2D.shake()
	$HurtSFX.play()
	update_hud()
	
func update_hud() -> void:
	var hud_updated_string: String = str(hp) + " / " + str(max_hp)
	hud_updated_string += "\n" + str(gold) + " gold"
	hud_label.text = hud_updated_string

func gain_gold(amount : int):
	super(amount)
	update_hud()
	
