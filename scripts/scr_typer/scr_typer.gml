/// @desc Data for typing text.
/// @param {Struct.TyperConfig} config Typer configuration.
function Typer(_config = {}) constructor {
	config = _config;

	static set_sounds = function (new_sounds) { sounds = new_sounds; }
	static set_font = function (new_font) { font = new_font; }
	static set_grid = function (new_grid) { grid = new_grid; }
	static set_speed = function (new_speed) { speed = new_speed; }
	static set_effect = function (new_effect) { effect = new_effect; }
	static set_color = function (new_color) { color = new_color; }
	static set_pitch = function (new_pitch) { pitch = new_pitch; }

	static reset = function () {
		sounds = config[$ "sounds"] ?? [snd_text_generic];
		font = config[$ "font"] ?? global.fonts.main;
		grid = config[$ "grid"] ?? TEXT_GRID;
		speed = config[$ "speed"] ?? 1;
		effect = config[$ "effect"] ?? undefined;
		color = config[$ "color"] ?? c_white;
		pitch = config[$ "pitch"] ?? 1;
	}
	
	reset();
}

/// @desc Details a Typer configuration.
/// @param {Array} sound [Optional] The text sound to use. Default is `snd_text_generic`.
/// @param {Asset.GMFont} font [Optional] The font to write in. Default is `global.main.font`.
/// @param {Real} grid [Optional] Minimum character width as a fraction of the font size. Default is `TEXT_GRID`. Use 0 for natural spacing.
/// @param {Real} speed [Optional] The typing speed. Default is `1`.
/// @param {Function} effect [Optional] Special text effect.
/// @param {Constant.Color} color [Optional] Default typing color. Default is `c_white`.
/// @param {Real} pitch [Optional] Text sound pitch. Default is `1`.
function TyperConfig() constructor {
	sound = undefined;
	font = undefined;
	grid = undefined;
	speed = undefined;
	effect = undefined;
	color = undefined;
	pitch = undefined;
}

global.typers.generic = new Typer();