/// @desc Placeholder sprites for the scroll arrows shown by scrollable layouts.
#macro LAYOUT_ARROW_UP -1
#macro LAYOUT_ARROW_DOWN -1
#macro LAYOUT_ARROW_LEFT -1
#macro LAYOUT_ARROW_RIGHT -1

/// @desc Distance in pixels over which an item fades out near the edges of a scrollable layout's view.
#macro LAYOUT_FADE_SIZE 24

/// @desc Distance in pixels between a scroll arrow and the edge of the layout's view.
#macro LAYOUT_ARROW_MARGIN 10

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
/// `vieww`/`viewh` set fixed bounds (-1 fits the content). `halign` aligns items horizontally and `valign` vertically inside those bounds, each also acting as the main-axis alignment of its orientation (`fa_center` centers the items). Set `scroll: true` to make it scrollable.
function layout_create(children, x, y, horizontal, args = {}) {
	args.children = children;
	args.horizontal = horizontal;

	return instance_create_depth(x, y, -1000, obj_layout, args);
}