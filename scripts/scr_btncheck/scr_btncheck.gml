/// @desc Checks if a button is being held.
/// @param {string} button One of the controls.
/// @return {Bool} Whether the button is being held.
function btncheck(button) {
    return keyboard_check(global.controls.keyboard[$ button]) || gamepad_button_check(0, global.controls.controller[$ button]);
}

/// @desc Checks if a button has been pressed.
/// @param {string} button One of the controls.
/// @return {Bool} Whether the button has been pressed.
function btncheck_pressed(button) {
    return keyboard_check_pressed(global.controls.keyboard[$ button]) || gamepad_button_check_pressed(0, global.controls.controller[$ button]);
}