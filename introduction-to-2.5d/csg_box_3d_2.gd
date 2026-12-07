@tool
extends Node3D

@export var Billboard : bool
@export var XLock : bool = false
@export var YLock : bool = false
@export var ZLock : bool = false


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	var CameraPos : Vector3
	var viewport := EditorInterface.get_editor_viewport_3d(0)
	var viewportCam = viewport.get_camera_3d().position
	if Engine.is_editor_hint():
		CameraPos = viewportCam
	if XLock == true:
		CameraPos.x = 0
	if YLock == true:
		CameraPos.y = 0
	if ZLock == true:
		CameraPos.z = 0
	
		
	if Billboard == true:
		self.look_at(CameraPos)
	if Billboard == false:
		self.rotation = Vector3(0,0,0)
	
