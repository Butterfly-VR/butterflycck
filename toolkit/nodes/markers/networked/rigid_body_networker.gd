@tool
extends CCKMarker
## Syncs the position, rotation, and velocity of a [rigidbody3D].
class_name RigidBodyNetworker

## The target node.
@export var target: RigidBody3D


func get_uploader_warnings() -> Array[BaseRoot.Warning]:
	var warnings: Array[BaseRoot.Warning] = get_universal_warnings()

	if !target:
		warnings.append(
			BaseRoot
			.Warning
			.new(
				BaseRoot.Warning.WarningLevel.Error,
				"RigidBodyNetworker has no target",
				"Make sure you have assigned one in the scene.",
				self,
				false,
			)
		)

	return warnings


func prep_for_upload() -> bool:
	var parent:Node = get_parent()
	parent.remove_child(self)
	parent.set_meta(
		"RigidBodyNetworkerMarker_%s" % name,
		{ "version": get_marker_version_string(), "target": parent.get_path_to(target) },
	)

	queue_free()

	return true


func get_marker_version_string() -> String:
	return "1"
