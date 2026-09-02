if (global.movelock) exit;

var button = btncheck_pressed_any();

switch (button) {
	case "menu":
		var menu = obj_ui_lw_menu;
		if (global.dark) menu = obj_ui_dw_menu
		
		instance_create_depth(0, 0, -1000, menu)

		break;
}
