/// @desc Data for typing text.
/// @param {Asset.GMSound} _sound [Optional] The text sound to use. Default is `snd_text_generic`.
/// @param {Asset.GMFont} _font [Optional] The font to write in. Default is `global.main.font`.
/// @param {Real} _speed [Optional] The typing speed. Default is `1`. 
/// @param {Function} _effect [Optional] Special text effect.
/// @param {Real} _pitch [Optional] Text sound pitch. Default is `1`.
function Typer(_sound = snd_text_generic, _font = global.fonts.main, _speed = 1, _effect = undefined, _pitch = 1) constructor {
	speed = _speed;
	sound = _sound;
	font = _font;
	effect = _effect;
	pitch = _pitch;
	
	defaults = { speed, sound, font, effect, pitch };
	
	static set_sound = function (new_sound) { sound = new_sound; }
	static set_font = function (new_font) { font = new_font; }
	static set_speed = function (new_speed) { speed = new_speed; }
	static set_effect = function (new_effect) { effect = new_effect; }
	static set_pitch = function (new_pitch) { pitch = new_pitch; }
	
	static reset = function () {
		speed = defaults.speed;
		sound = defaults.sound;
		font = defaults.font;
		effect = defaults.effect;
		pitch = defaults.pitch;
	}
}

global.typers.generic = new Typer();