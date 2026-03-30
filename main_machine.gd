extends Node
class_name MainMachine

var initial_state_machine: StateMachine
var active_state_machine: StateMachine
var state_machines: Dictionary = {}

func _ready() -> void:
	var children: Array = get_children()
	initial_state_machine = children[0]
	for i in get_children():
		if i is StateMachine:
			state_machines[i.name] = i
	if initial_state_machine:
		active_state_machine = initial_state_machine
		active_state_machine.enter_state_machine()
	
func change_state_machine(change_state_machine_name: String):
	if active_state_machine:
		active_state_machine.exit_state_machine()
	active_state_machine = state_machines.get(change_state_machine_name)
	if active_state_machine:
		active_state_machine.enter_state_machine()
