var confirm = btncheck_pressed("confirm");

if (confirm)
	select(pos);
	
var rowmod = 0;
var colmod = 0;

colmod = btncheck_pressed("left") ? -1 : (btncheck_pressed("right") ? 1 : 0);
rowmod = btncheck_pressed("up") ? -1 : (btncheck_pressed("down") ? 1 : 0);

pos_change(rowmod, colmod);