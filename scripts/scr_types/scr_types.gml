/// @desc Details a Tuple type.
function Tuple() constructor {
	items = [];
	
	static get = function (index) { return items[index]; }
	static set = function (index, value) { array_set(items, index, value); }

	static to_array = function () { return items; }
}

/// @desc Creates a Tuple. Use instead of an Array when it's not a list of items.
/// @param {Any} values Variadic amount of values to add to the tuple.
function tuple() {
	var tup = new Tuple();
	
	for (var i = 0; i < argument_count; i++)
		tup.set(i, argument[i]);
		
	return tup;
}