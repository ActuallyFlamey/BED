function EventEmitter() constructor {
	listeners = {};
	
	/// @desc Adds an Event Listener.
	/// @param {String} event The event to listen for.
	/// @param {Function} callback The callback function.
	/// @param {Struct} ext_struct [Optional] An external struct to mirror the listener to.
	/// @param {Bool} once [Optional] Should it be only called once and then unsubscribed? Default is `false`.
	/// @returns {Struct} The listener struct.
	static add_listener = function (event, callback, ext_struct = undefined, once = false) {
		var ev = struct_path(listeners, event, []);
			
		var listener = { callback, once };
		array_push(ev, listener);
		
		if (ext_struct != undefined)
			ext_struct[$ event] = listener;
		
		return listener;
	}
	
	static on = add_listener; // alias
	
	/// @desc Adds an Event Listener that only runs once.
	/// @param {String} event The event to listen for.
	/// @param {Function} callback The callback function.
	/// @param {Struct} ext_struct [Optional] An external struct to mirror the listener to.
	/// @returns {Struct} The listener struct.
	static add_once_listener = function (event, callback, ext_struct = undefined) {
		return add_listener(event, callback, ext_struct, true);
	}
	
	static once = add_once_listener; // alias
	
	/// @desc Removes an Event Listener
	/// @param {String} event The event to remove the listener for.
	/// @param {Struct} listener The listener struct to remove.
	static remove_listener = function (event, listener) {
		var list_eners = struct_path(listeners, event, []); // i'm so funny
		for (var i = array_length(list_eners) - 1; i >= 0; i--) {
			var curr = list_eners[i];
			
			if (curr.callback == listener) {
				array_delete(list_eners, i, 1);
				break;
			}
		}
	}
	
	static off = remove_listener; // alias
	
	/// @desc Emit an event.
	/// @param {String} event The event to emit.
	/// @param {Array} args Arguments for the callback.
	static emit = function (event, args = []) {
		var list_eners = struct_path(listeners, event, []); // still funny
		for (var i = array_length(list_eners) - 1; i >= 0; i--) {
			var curr = list_eners[i];
			
			method_call(curr.callback, args);
			
			if (curr.once)
				array_delete(list_eners, i, 1);

			break;
		}
	}
}

global.events = new EventEmitter();