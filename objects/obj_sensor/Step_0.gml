/// @description Insert description here
// You can write your code in this editor

event_inherited()

if (place_meeting(x, y, obj_entity))
{
	activated = lerp(activated, 1, activaction_amount * 4)
	pds = true
	if (pas = true)
	{
		audio_play_sound(snd_mech_activated, 10, false)
		pas = false
	}
}
else
{
	activated = lerp(activated, 0, activaction_amount)
	pas = true
	if (pds = true)
	{
		audio_play_sound(snd_mech_disabled, 10, false)
		pds = false
	}
}