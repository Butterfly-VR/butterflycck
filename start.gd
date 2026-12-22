@tool
extends EditorPlugin

const MAINPANEL = preload("res://addons/butterflycck/uploader/uploader.tscn")
const GIZMO_FOLDER: String = "res://addons/butterflycck/toolkit/gizmos/"

var main_panel_dock:EditorDock = EditorDock.new()


func _ready() -> void:
	add_to_group("ButterflyCCKPlugin")

	# setup uplaod panel
	main_panel_dock.add_child(MAINPANEL.instantiate())
	
	main_panel_dock.available_layouts = EditorDock.DOCK_LAYOUT_ALL
	main_panel_dock.default_slot = EditorDock.DOCK_SLOT_MAIN_SCREEN
	main_panel_dock.allow_switch_screen = true
	main_panel_dock.icon_name = "Node"
	main_panel_dock.name = "CCK Uploader"
	
	add_dock(main_panel_dock)
	_make_visible(false)

	# register gizmos
	if DirAccess.dir_exists_absolute(GIZMO_FOLDER):
		for file in DirAccess.get_files_at(GIZMO_FOLDER):
			if file.ends_with(".gd"):
				add_node_3d_gizmo_plugin(load(GIZMO_FOLDER + file).new())


func _exit_tree() -> void:
	remove_dock(main_panel_dock)
	main_panel_dock.queue_free()


func _make_visible(visible):
	main_panel_dock.visible = visible


func _get_plugin_name():
	return "Upload"


func _get_plugin_icon():
	return EditorInterface.get_editor_theme().get_icon("Node", "EditorIcons")
