/// @DnDAction : YoYo Games.Instances.Create_Instance
/// @DnDVersion : 1
/// @DnDHash : 3A45371F
/// @DnDArgument : "xpos" "18"
/// @DnDArgument : "xpos_relative" "1"
/// @DnDArgument : "ypos" "10"
/// @DnDArgument : "ypos_relative" "1"
/// @DnDArgument : "objectid" "obj_magic"
/// @DnDSaveInfo : "objectid" "obj_magic"
instance_create_layer(x + 18, y + 10, "Instances", obj_magic);

/// @DnDAction : YoYo Games.Instances.Set_Alarm
/// @DnDVersion : 1
/// @DnDHash : 1567F84A
/// @DnDArgument : "steps" "120"
/// @DnDArgument : "alarm" "1"
alarm_set(1, 120);

/// @DnDAction : YoYo Games.Audio.Play_Audio
/// @DnDVersion : 1.1
/// @DnDHash : 5E5C0122
/// @DnDArgument : "soundid" "snd_magic"
/// @DnDSaveInfo : "soundid" "snd_magic"
audio_play_sound(snd_magic, 0, 0, 1.0, undefined, 1.0);