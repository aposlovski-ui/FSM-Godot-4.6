This is my vision of an FSM as of today. It works with Godot 4.6. If get rid of @abstract in the code it should work wth previous versions of Godot.
You can rename and modify it to your liking.

how it works with 4.6:
MainMachine

create blank instances of the StateMachine class. give them their own class names. add to MainMachine

create states that extend from states, give them class names, and add them to state machines (not aggro state machine, aggro state machine, whatever it may be state machine)
use enter(), exit(), _process(), _physics_process() inside !!!!!!!!!!!!NOT enter_state() and NOT exit_state()!!!!!!!!!
change states by passing "StateName" in change_state()

Statics class is just a utility class. rename it, add more functionality. At this point it only switches state machines
change state machine by passing "StateMachineName" in change_state_machine()
