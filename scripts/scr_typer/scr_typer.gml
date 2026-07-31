/// @desc Data for typing text.
/// @param {Struct.TyperConfig} config Typer configuration.
function Typer(_config = {}) constructor {
	config = _config;

	static set_sounds = function (new_sounds) { sounds = new_sounds; }
	static set_font = function (new_font) { font = new_font; }
	static set_speed = function (new_speed) { speed = new_speed; }
	static set_effect = function (new_effect) { effect = new_effect; }
	static set_color = function (new_color) { color = new_color; }
	static set_pitch = function (new_pitch) { pitch = new_pitch; }
	
	static reset = function () {
		sounds = config[$ "sounds"] ?? [snd_text_generic];
		font = config[$ "font"] ?? global.fonts.main;
		speed = config[$ "speed"] ?? 1;
		effect = config[$ "effect"] ?? undefined;
		color = config[$ "color"] ?? c_white;
		pitch = config[$ "pitch"] ?? 1;
	}
	
	reset();
}

/// @desc Details a Typer configuration.
function TyperConfig() constructor {
	/// @type {Array} [Optional] The text sound to use. Default is `snd_text_generic`.
	sound = undefined;
	/// @type {Asset.GMFont} [Optional] The font to write in. Default is `global.main.font`.
	font = undefined;
	/// @type {Real} [Optional] The typing speed. Default is `1`. 
	speed = undefined;
	/// @type {Function} [Optional] Special text effect.
	effect = undefined;
	/// @type {Constant.Color} [Optional] Default typing color. Default is `c_white`.
	color = undefined;
	/// @type {Real} [Optional] Text sound pitch. Default is `1`.
	pitch = undefined;
}

global.typers.generic = new Typer();