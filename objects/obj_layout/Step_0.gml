if (!scroll || scroll_max <= 0) exit;

var dir = 0;
if (horizontal) {
	if (btncheck_pressed("left")) dir--;
	if (btncheck_pressed("right")) dir++;
} else {
	if (btncheck_pressed("up")) dir--;
	if (btncheck_pressed("down")) dir++;
}

if (dir != 0)
	scroll_index = clamp(scroll_index + dir, 0, array_length(scroll_targets) - 1);

var target = scroll_targets[scroll_index];
scroll_pos += (target - scroll_pos) * min(1, scroll_speed / 60 * timediv(1));

if (abs(target - scroll_pos) < 0.5)
	scroll_pos = target;

relayout();
