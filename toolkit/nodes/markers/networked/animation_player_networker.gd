@tool
extends CCKMarker
## Syncs the current animation and time of the [AnimationPlayer].
class_name AnimationPlayerNetworker

## The target node.
@export var target: AnimationPlayer


func get_uploader_warnings() -> Array[BaseRoot.Warning]:
	var warnings: Array[BaseRoot.Warning] = get_universal_warnings()

	if !target:
		warnings.append(
			BaseRoot
			.Warning
			.new(
				BaseRoot.Warning.WarningLevel.Error,
				"AnimationPlayerNetworker has no target",
				"Make sure you have assigned one in the scene.",
				self,
				false,
			)
		)

	return warnings


func prep_for_upload() -> bool:
	get_parent().set_meta(
		"AnimationPlayerNetworkerMarker_%s" % name,
		{ "version": get_marker_version_string(), "target": get_parent().get_path_to(target) },
	)

	queue_free()

	return true


func get_marker_version_string() -> String:
	return "1"
