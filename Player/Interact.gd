extends RayCast3D

@export var player: CharacterBody3D
@export var interact_label: Label
var current_obj: Interactable = null

func get_action_key_strings(action_name: String) -> String:
	var result: Array[String] = []
	for event in InputMap.action_get_events(action_name):
		result.append(event.as_text())
	return "[" + " / ".join(result) + "]"

func _physics_process(_delta: float) -> void:
	var interacted_obj = get_collider()
	if interacted_obj and interacted_obj is Interactable:
		current_obj = interacted_obj
		if current_obj.does_action():
			interact_label.text = get_action_key_strings("interact") + " " + current_obj.get_interaction_prompt()
		else:
			interact_label.text = current_obj.get_interaction_prompt()
	else:
		current_obj = null
		interact_label.text = ""

func _input(event: InputEvent) -> void:
	if event.is_action_pressed("interact") and current_obj and current_obj.does_action():
		current_obj.interact(player)
