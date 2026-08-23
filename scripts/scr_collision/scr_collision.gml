function Collider() constructor {
	static resolve = function (inst, motion) {
		return;
	};
}

function SolidCollider(_targets) : Collider() constructor {
	targets = is_array(_targets) ? _targets : [ _targets ];

	static overlaps_solid = function (mover, group, px, py) {
		var left = px + mover.bbox_left - mover.x;
		var top = py + mover.bbox_top - mover.y;
		var right = px + mover.bbox_right - mover.x;
		var bottom = py + mover.bbox_bottom - mover.y;

		var hit = false;

		for (var i = 0; i < array_length(group); i++) {
			with (group[i]) {
				if (!solid || id == mover.id) continue;

				if (bbox_left > right || bbox_right < left) continue;
				if (bbox_top > bottom || bbox_bottom < top) continue;

				hit = true;
			}

			if (hit) break;
		}

		return hit;
	};

	static resolve = function (inst, motion) {
		var blocked = overlaps_solid;
		var group = targets;

		with (inst) {
			var sx = 0;
			var sy = 0;
			var dist = 0;

			if (motion.movx != 0 && blocked(id, group, x + motion.movx, y)) {
				sx = sign(motion.movx);
				dist = 0;

				while (!blocked(id, group, x + dist + sx, y)) {
					dist += sx;
				}

				motion.movx = dist;
			}

			if (motion.movy != 0 && blocked(id, group, x, y + motion.movy)) {
				sy = sign(motion.movy);
				dist = 0;

				while (!blocked(id, group, x, y + dist + sy)) {
					dist += sy;
				}

				motion.movy = dist;
			}
		}
	}
}
