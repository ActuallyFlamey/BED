/// @desc Makes sure a value works the same at any FPS by dividing it.
/// @param {Real} value The value to fix for time.
/// @returns {Real} The value fixed for time.
function timediv(value) {
	return value / global.main.speed;
}

/// @desc Makes sure a value works the same at any FPS by multiplying it.
/// @param {Real} value The value to fix for time.
/// @returns {Real} The value fixed for time.
function timemul(value) {
	return value * global.main.speed;
}