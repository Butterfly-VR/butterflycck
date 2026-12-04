@tool
extends CCKAction
## When triggered, changes the animation of the target [AnimationPlayer].
## [br]
## for more complex behavior you should use an [AnimationTree] and 
## control it with [ParameterAction] and [TransitionAction].
class_name AnimationSetAction

## The target [AnimationPlayer].
@export var target: AnimationPlayer:
	set(x):
		target = x
		notify_property_list_changed()
## Determines which animation will play when triggered. If set to
## [code]From Parameter[/code], the first parameter will be used as the name
## of the target animation. Does nothing if the first parameter is not a
## String or is not the name of an animation.
@export_enum("From Parameter") var animation: String


func _validate_property(property: Dictionary) -> void:
	if property.name == "animation" and target:
		property.hint = PropertyHint.PROPERTY_HINT_ENUM

		var result: String = "From Parameter,"
		for animation in target.get_animation_list():
			result += animation + ","

		property.hint_string = result.trim_suffix(",")


func get_action_info() -> Dictionary[String, Variant]:
	var values: Dictionary[String, Variant] = { }

	values["target"] = get_parent().get_path_to(target)
	if animation != "From Parameter":
		values["animation"] = animation

	return values


func get_action_version_string() -> String:
	return "1"


func get_action_name() -> String:
	return "AnimationSetAction_%s" % name


func get_uploader_warnings() -> Array[BaseRoot.Warning]:
	var warnings: Array[BaseRoot.Warning] = get_universal_warnings()

	if !target:
		warnings.append(
			BaseRoot
			.Warning
			.new(
				BaseRoot.Warning.WarningLevel.Error,
				"AnimationSetAction has no target",
				"The Target should be the AnimationPlayer to set the animation for.",
				self,
				false,
			)
		)

	if animation.is_empty():
		warnings.append(
			BaseRoot
			.Warning
			.new(
				BaseRoot.Warning.WarningLevel.Error,
				"AnimationSetAction has no animation",
				"The animation parameter should be set to the target animation or to 'From Parameter' \
			to take a parameter as the target.",
				self,
				false,
			)
		)

	return warnings
