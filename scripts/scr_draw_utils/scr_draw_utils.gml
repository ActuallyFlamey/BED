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
		args[$ "cbr"] ?? c_white, args[$ "cbl"] ?? c_white,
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
	sep = undefined;
	w = undefined;
	xscale = undefined;
	yscale = undefined;
	angle = undefined;
	ctl = undefined;
	ctr = undefined;
	cbr = undefined;
	cbl = undefined;
	alpha = undefined;
}

/// @desc draw_sprite_args Arguments
function DrawSpriteArgs() constructor {
	xscale = undefined;
	yscale = undefined;
	rot = undefined;
	col = undefined;
	alpha = undefined;
}