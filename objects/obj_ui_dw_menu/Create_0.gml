global.movelock = true;

children = [];

array_push(
	children,
	layout_create([
		new LayoutItem(obj_ui_dw_menu_button),
		new LayoutItem(obj_ui_dw_menu_button),
		new LayoutItem(obj_ui_dw_menu_button),
		new LayoutItem(obj_ui_dw_menu_button),
		new LayoutItem(obj_ui_dw_menu_button),
		new LayoutItem(obj_ui_dw_menu_button),
		new LayoutItem(obj_ui_dw_menu_button),
		new LayoutItem(obj_ui_dw_menu_button),
		new LayoutItem(obj_ui_dw_menu_button),
		new LayoutItem(obj_ui_dw_menu_button),
		new LayoutItem(obj_ui_dw_menu_button),
		new LayoutItem(obj_ui_dw_menu_button)
	], display_get_gui_width() / 2, 0, false, {
		valign: fa_top,
		margin_between: 32,
		vieww: display_get_gui_width() / 2,
		viewh: display_get_gui_height() / 8,
		scroll: true
	})
)