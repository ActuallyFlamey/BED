/// @desc Plays a text blip.
/// @param {Struct.Typer} typer The Typer instance to play the sound for.
function text_sound(typer) {
	audio_play_sound(typer.sound, 10, false, global.main.volume.sfx / 100, 0, typer.pitch);
}