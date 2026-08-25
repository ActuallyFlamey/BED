global.movelock = true;

children = [];

array_push(
	children,
	layout_create([
		new LayoutItem(obj_ui_dw_menu_button),
		new LayoutItem(obj_ui_dw_menu_button)
	], 0, 0, true, {
		margin_between: 32,
		vieww: display_get_gui_width(),
		viewh: display_get_gui_height() / 8
	})
)