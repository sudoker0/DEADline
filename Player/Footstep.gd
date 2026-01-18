extends AudioStreamPlayer3D
class_name FootstepPlayer

@export var footsteps: Array[AudioStream] = []
var is_walking = false

func start_walk():
	is_walking = true
func stop_walk():
	is_walking = false

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	if is_walking:
		if not self.playing:
			var idx = randi() % footsteps.size()
			self.stream = footsteps[idx]
			self.play()
