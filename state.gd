@abstract
extends Node
class_name State

var character
var state_machine: StateMachine

func _ready() -> void:
	set_physics_process(false)
	set_process(false)

func enter_state() -> void:
	set_physics_process(true)
	set_process(true)
	
func exit_state() -> void:
	set_physics_process(false)
	set_process(false)
	
func enter() -> void:
	pass

func exit() -> void:
	pass
