#macro TEXT_GRID (1 / 1.5)

/// @desc Get the width of a character for a certain font.
///      The font must already be set as the current draw font.
/// @param {String} char The character.
/// @param {Asset.GMFont} font The font.
/// @param {Real} grid [Optional] Minimum character width as a fraction of the font size. Default is `TEXT_GRID`. Use 0 for natural spacing.
/// @returns {Real} The character width.
function get_char_width(char, font, grid = TEXT_GRID) {
	return max(string_width(char), font_get_size(font) * grid);
}

/// @desc Checks if a character is punctuation.
/// @param {String} char The character to check.
/// @returns {Bool} Whether the character is punctuation.
function char_is_punctuation(char) {
	return real_in_any_range(
		ord(char),
		tuple(32, 47),
		tuple(58, 64),
		tuple(91, 96),
		tuple(123, 126)
	)
}

/// @desc Gets a color from a string.
/// @param {String} colstr The string to parse for a color.
/// @returns {Constant.Color} The color.
function parse_color(colstr) {
	switch (colstr) {
		case "white": return c_white;
		case "red": return c_red;
		case "yellow": return c_yellow;
		case "green": return c_lime;
		case "aqua": return c_aqua;
		case "blue": return c_blue;
		case "purple": return c_purple;
		case "fuchsia": return c_fuchsia;
		case "black": return c_black;
		default:
			var red = string_copy(colstr, 1, 2);
			var green = string_copy(colstr, 3, 2);
			var blue = string_copy(colstr, 5, 2);
			
			return real("0x" + blue + green + red);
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
		
		if      (currchar == "^") clean = string_delete(clean, i, 2);
		else if (currchar == "@") {
			var close_bracket = string_pos_ext("]", clean, i + 1);
			
			if (close_bracket > 0) clean = string_delete(clean, i, close_bracket - i + 1);
			else i++;
		}
		else i++;
	}

	return clean;
}

/// @desc Checks a line for a command.
/// @param {String} line The line to check.
/// @param {Real} i The current character's index.
/// @param {Function} callback The callback to run if found.
/// @returns {Real} How many characters to skip.
function check_command(line, i, callback) {
	var advance = 0;

	var currchar = string_char_at(line, i);
	
	var cmd = "";
	var args = [];

	switch (currchar) {
		case "^":
			cmd = "w";
			array_push(args, string_pos(line, i + 1));
			advance = 1;
			break;
		case "@":
			var close_bracket = string_pos_ext("]", line, i + 1);
				
			if (close_bracket > 0) {
				cmd = string_char_at(line, i + 1);
				
				var argstr = string_copy(line, i + 3, close_bracket - i - 3);
				var argsplit = string_split(argstr, ", ");

				array_copy(args, 0, argsplit, 0, array_length(argsplit));
				
				advance = close_bracket - i;
			} else advance = 1;

			break;
	}
	
	if (cmd != "") {
		method_call(callback, [cmd, args]);
	}
	
	return advance;
}