/// @desc Draws text with any args necessary.
/// @param {Real} x The X position.
/// @param {Real} y The Y position.
/// @param {String} string The string to write.
/// @param {Struct.DrawTextArgs} args [Optional] Arguments for drawing.
function draw_text_args(x, y, string, args = {}) {
	draw_text_ext_transformed_color(
		x, y,
		string,
		args[$ "sep"] ?? -1,
		args[$ "w"] ?? -1,
		args[$ "xscale"] ?? 1, args[$ "yscale"] ?? 1,
		args[$ "angle"] ?? 0,
		args[$ "ctl"] ?? c_white, args[$ "ctr"] ?? c_white,
		args[$ "cbl"] ?? c_white, args[$ "cbr"] ?? c_white,
		args[$ "alpha"] ?? 1
	);
}

/// @desc Draws a sprite with any args necessary.
/// @param {Asset.GMSprite} sprite The sprite to draw.
/// @param {Real} subimg The subimg of the sprite to draw.
/// @param {Real} x The X position.
/// @param {Real} y The Y position.
/// @param {Struct.DrawSpriteArgs} args [Optional] Arguments for drawing.
function draw_sprite_args(sprite, subimg, x, y, args = {}) {
	draw_sprite_ext(
		sprite, subimg,
		x, y,
		args[$ "xscale"] ?? 1, args[$ "yscale"] ?? 1,
		args[$ "rot"] ?? 0,
		args[$ "col"] ?? c_white,
		args[$ "alpha"] ?? 1
	)
}

/// @desc draw_text_args Arguments
function DrawTextArgs() constructor {
	/// @type {Real}
	sep = undefined;
	/// @type {Real}
	w = undefined;
	/// @type {Real}
	xscale = undefined;
	/// @type {Real}
	yscale = undefined;
	/// @type {Real}
	angle = undefined;
	/// @type {Constant.Color}
	ctl = undefined;
	/// @type {Constant.Color}
	ctr = undefined;
	/// @type {Constant.Color}
	cbl = undefined;
	/// @type {Constant.Color}
	cbr = undefined;
	/// @type {Real}
	alpha = undefined;
}

/// @desc draw_sprite_args Arguments
function DrawSpriteArgs() constructor {
	/// @type {Real}
	xscale = undefined;
	/// @type {Real}
	yscale = undefined;
	/// @type {Real}
	rot = undefined;
	/// @type {Constant.Color}
	col = undefined;
	/// @type {Real}
	alpha = undefined;
}