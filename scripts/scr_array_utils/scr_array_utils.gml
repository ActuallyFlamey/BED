/// @desc Insert value at a specified index in an array, but you can set a default inbetween value.
/// @param {Array} array The array to insert values into.
/// @param {Real} index The index to insert the value at.
/// @param {Any} inbetween The values to use to fill the empty array spaces.
/// @param {Any} values Variadic amount of values to insert.
function array_insert_ext(array, index, inbetween) {
	for (var i = 0; i < index; i++)
		if (i >= array_length(array))
			array_push(array, inbetween);
	
	for (var i = index; i < argument_count - 3 + index; i++)
		array_push(array, argument[i - index + 3]);
}

/// @desc Gets the longest item's index in a 2-dimensional Array (matrix).
/// @param {Array} matrix A 2-dimensional Array.
/// @returns {Real} The index of the longest subarray.
function matrix_get_longest(matrix) {
	var longest = 0;
	
	for (var i = 0; i < array_length(matrix); i++)
		if (array_length(matrix[i]) > longest)
			longest = i;
	
	return longest;
}

/// @desc Gets the length of longest item's index in a 2-dimensional Array (matrix).
/// @param {Array} matrix A 2-dimensional Array.
/// @returns {Real} The longest subarray's length.
function matrix_get_max_length(matrix) {
	return array_length(matrix[matrix_get_longest(matrix)]);
}