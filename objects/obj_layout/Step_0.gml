if (!scroll || scroll_max <= 0) exit;

var move = 0;
if (horizontal) {
	if (btncheck("left")) move--;
	if (btncheck("right")) move++;
} else {
	if (btncheck("up")) move--;
	if (btncheck("down")) move++;
}

if (move == 0) exit;

scroll_pos = clamp(scroll_pos + move * scroll_speed * timediv(1), 0, scroll_max);
relayout();
