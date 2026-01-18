extends Area3D
class_name Interactable

func does_action():
	return true

func interact(player: CharacterBody3D):
	pass

func get_interaction_prompt() -> String:
	return "Interact"
