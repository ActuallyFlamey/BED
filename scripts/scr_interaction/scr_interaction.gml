function Interactor(_target = obj_interactable, _range = 50) constructor {
	target = _target;
	range = _range;

	static check = function (chara, dir) {
		var ox = lengthdir_x(range, dir);
		var oy = lengthdir_y(range, dir);

		return collision_rectangle(
			min(chara.bbox_left, chara.bbox_left + ox),
			min(chara.bbox_top, chara.bbox_top + oy),
			max(chara.bbox_right, chara.bbox_right + ox),
			max(chara.bbox_bottom, chara.bbox_bottom + oy),
			target,
			false, true
		);
	}

	static try_interact = function (chara, dir) {
		var found = check(chara, dir);

		if (found == noone) return false;

		found.interact();
		return true;
	}
}
