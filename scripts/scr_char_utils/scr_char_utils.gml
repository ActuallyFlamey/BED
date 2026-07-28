/// @desc Get the width of a character for a certain font.
/// @param {String} char The character.
/// @param {Asset.GMFont} font The font.
/// @returns {Real} The character width.
function get_char_width(char, font) {
	var divider = 1;

	if      (ord(char) <= 383)  divider = 1.5;
	else if (ord(char) <= 1279) divider = 1;
	else                        divider = 0.8;
	
	return font_get_size(font) / divider;
}

/// @desc Checks if a character is punctuation.
/// @param {String} char The character to check.
/// @returns {Bool} Whether the character is punctuation.
function char_is_punctuation(char) {
	return real_in_any_range(
		ord(char),
		[32, 47],
		[58, 64],
		[91, 96],
		[123, 126]
	)
}