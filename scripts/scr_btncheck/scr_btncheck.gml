/// @desc Checks if a button is being held.
/// @param {string} button One of the controls.
/// @returns {Bool} Whether the button is being held.
function btncheck(button) {
    return keyboard_check(global.controls[$ button].keyboard) || gamepad_button_check(0, global.controls[$ button].controller);
}

/// @desc Checks if a button has been pressed.
/// @param {string} button One of the controls.
/// @returns {Bool} Whether the button has been pressed.
function btncheck_pressed(button) {
    return keyboard_check_pressed(global.controls[$ button].keyboard) || gamepad_button_check_pressed(0, global.controls[$ button].controller);
}

/// @desc Checks if any button has been pressed, and returns which one.
/// @returns {String | undefined} The button being pressed, or undefined if none.
function btncheck_pressed_any() {
	var button = undefined;

	var controls = struct_get_names(global.controls);
	for (var i = 0; i < array_length(controls); i++) {
		if (btncheck_pressed(controls[i])) {
			button = controls[i];
			break;
		}
	}

	return button;
}