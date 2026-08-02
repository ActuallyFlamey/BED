/// @desc Reads entire content of a given file as a string, or returns undefined if the file doesn't exist.
/// @param {String} filename The path of the file to read the content of.
function file_read_all_text(filename) {
	if (!file_exists(filename)) {
		return undefined;
	}
	
	var buffer = buffer_load(filename);
	var result = buffer_read(buffer, buffer_string);
	buffer_delete(buffer);
	return result;
}

/// @desc Load the lines in a language as a struct.
/// @param {String} lang Language string.
/// @return {Struct} The lines.
function load_lines(lang) {
	var jstring = file_read_all_text($"lang/{lang}.json");
	
    return json_parse(jstring);
}

/// @desc Get a line from a line struct. WARNING: Recursive function.
/// @param {String} path Path to the line in "key1/key2/key3/..." format.
/// @param {Struct} lines [Optional] Line struct. Default is `global.main.lines`.
/// @return {Any} The line.
function get_line(path, lines = global.main.lines) {
    var deconstructed_path = string_split(path, "/", true, 1);
	
	var inner = lines[$ deconstructed_path[0]];
    
    if   (array_length(deconstructed_path) == 1) return inner;
    else                                         return get_line(deconstructed_path[1], inner);
}