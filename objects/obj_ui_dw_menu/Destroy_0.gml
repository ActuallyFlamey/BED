array_foreach(children, function (child) { instance_destroy(child); });

global.movelock = false;