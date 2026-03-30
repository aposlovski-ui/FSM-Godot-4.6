@abstract
extends Node
class_name StateMachine

var initial_state: State
var current_state: State
var states: Dictionary = {}

func _ready() -> void:
	var children: Array = get_children()
	initial_state = children[0]
	for i in get_children():
		if i is State:
			states[i.name] = i
			i.state_machine = self
			i.character = get_parent().get_parent()
	#if initial_state:
	#	change_state(initial_state.name)
	
func change_state(change_state_name: String):
	if current_state:
		current_state.exit_state()
		current_state.exit()
	current_state = states.get(change_state_name)
	if current_state:
		current_state.enter_state()
		current_state.enter()

func enter_state_machine() -> void:
	change_state(initial_state.name)
	
func exit_state_machine() -> void:
	if current_state:
		current_state.exit_state()
		current_state.exit()
