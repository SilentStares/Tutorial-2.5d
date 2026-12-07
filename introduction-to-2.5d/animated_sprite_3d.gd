extends AnimatedSprite3D
var animationame = "default"

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$".".play(animationame)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
