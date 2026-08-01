page = 0;
char = 0;
mini_anim = 0;

wait_timer = 0;
auto_next_timer = auto_next_secs != -1 ? auto_next_secs * global.main.speed : undefined;

margin = 28;

boxw = boxw == -1 ? display_get_gui_width() - (margin * 2) : boxw;
boxh = boxh == -1 ? display_get_gui_height() / 3.34 : boxh;

var unset = x == -1 && y == -1;
var ycalc = display_get_gui_height() - boxh - speaker.y;
startx = unset ? margin : x;
starty = unset ? (box && ycalc >= 0 ? display_get_gui_height() - boxh - (margin / 2) : margin / 2) : y;

textx = startx + (box * 40);
texty = starty + (box * 36);

if (lock_movement)
	global.movelock = true;
	
next = function () {
	page++;
	char = 0;
	mini_anim = 0;
	
	if (auto_next_timer != undefined)
		auto_next_timer = auto_next_mul * global.main.speed;
	
	textx = startx + (box * 40);
	
	if (page >= array_length(messages))
		instance_destroy();
}