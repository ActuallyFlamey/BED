/// @desc Checks if a number is in a range.
/// @param {Real} num The number to check.
/// @param {Struct.Tuple} range The tuple comprised of (min, max).
/// @param {Bool} include [Optional] Whether the edges should be included in the range. Default is `true`.
/// @returns {Bool} Whether the number was in the range.
function real_in_range(num, range, include = true) {
	return real_in_range_sep(num, range.get(0), range.get(1), include);
}

/// @desc Checks if a number is in a range. Doesn't use a Tuple.
/// @param {Real} num The number to check.
/// @param {Real} rmin The lower edge of the range.
/// @param {Real} rmax The higher edge of the range.
/// @param {Bool} include [Optional] Whether `rmin` and `rmax` should be included in the range. Default is `true`.
/// @returns {Bool} Whether the number was in the range.
function real_in_range_sep(num, rmin, rmax, include = true) {
	if (include) return rmin <= num && num <= rmax;
	else return rmin < num && num < rmax;
}

/// @desc Checks if a number is in any of the supplied ranges.
/// @param {Real} num The number to check.
/// @param {Struct.Tuple} ranges Tuples of ranges to check.
function real_in_any_range(num) {
	var res = false;

	for (var i = 1; i < argument_count; i++) {
		res = real_in_range(num, argument[i]);

		if (res) break;
	}
	
	return res;
}