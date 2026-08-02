/// @desc Creates a path inside a struct and returns it, or just returns it if it exists.
/// @param {Struct} struct The struct to operate on.
/// @param {String} path Path to create in "key1/key2/key3/..." format.
/// @param {Any} set [Optional] What to set the path to. Default is `{}`.
/// @returns {Any} The created or found path's value.
function struct_path(struct, path, set = {}) {
	var deconstructed_path = string_split(path, "/", true, 1);
	
	if (!struct_exists(struct, deconstructed_path[0])) struct[$ deconstructed_path[0]] = set;
	
	var inner = struct[$ deconstructed_path[0]];
	
	if (array_length(deconstructed_path) == 1) {
		return inner;
	} else return struct_path(inner, deconstructed_path[1]);
}