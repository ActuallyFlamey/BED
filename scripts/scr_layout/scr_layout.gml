/// @desc Details an item to be laid out by a layout object.
/// @param {Asset.Object} _object The object to spawn as this item.
function LayoutItem(_object) constructor {
	object = _object;
}

/// @desc Creates a layout and spawns its items flowing in one direction.
/// @param {Array} children An array of LayoutItem instances.
/// @param {Real} x The X position of the layout's top-left corner.
/// @param {Real} y The Y position of the layout's top-left corner.
/// @param {Bool} horizontal Whether the layout flows horizontally.
/// @param {Struct} args [Optional] Additional arguments for the layout.
/// `vieww`/`viewh` set fixed bounds (-1 fits the content). `halign`/`valign` anchor the layout itself at x/y (`fa_center` centers the box on the point). `item_halign`/`item_valign` align the items inside those bounds (-1 follows `halign`/`valign`), each also acting as the main-axis alignment of its orientation. Set `scroll: true` to make it scrollable.
function layout_create(children, x, y, horizontal, args = {}) {
	args.children = children;
	args.horizontal = horizontal;

	return instance_create_depth(x, y, -1000, obj_layout, args);
}