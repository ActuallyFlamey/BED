/// @desc Get the width of a character for a certain font.
/// @param {String} char The character.
/// @param {Asset.GMFont} font The font.
/// @returns {Real} The character width.
function get_char_width(char, font) {
	var divider = 1;

	if      (ord(char) <= 383)  divider = 1.5;
	else if (ord(char) <= 1279) divider = 1;
	else                        divider = 0.8;
	
	return max(font_get_size(font) / divider, string_width(char));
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

/// @desc Gets the color based on a single-character code.
/// @param {String} char The character code.
/// @returns {Constant.Color} The color.
function char_to_color(char) {
	switch (char) {
		case "w":
			return c_white;
		case "y":
			return c_yellow;
		case "r":
			return c_red;
		case "g":
			return c_lime;
		case "b":
			return c_blue;
		case "x":
			return c_black;
	}
}

/// @desc Cleans text for display.
/// @param {String} line The line to clean.
/// @returns {String} The cleaned up line.
function text_clean(line) {
	var clean = line;
	
	var i = 1;
	while (i <= string_length(clean)) {
		var currchar = string_char_at(clean, i);
		
		if      (currchar == "^")  clean = string_delete(clean, i, 2);
		else if (currchar == "\\") clean = string_delete(clean, i, 3);
		else if (currchar == "@") {
			var close_bracket = string_pos_ext("]", clean, i + 1);
			
			if (close_bracket > 0) clean = string_delete(clean, i, close_bracket - i + 1);
			else i++;
		}
		else i++;
	}

	return clean;
}