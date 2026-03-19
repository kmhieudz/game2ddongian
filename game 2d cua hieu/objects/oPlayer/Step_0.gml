
ysp += 0.1;
xsp = 0;

// Di chuyển trái phải
if (keyboard_check(vk_left)) {
	xsp = -1;
}

if (keyboard_check(vk_right)) {
	xsp = 1;
}

// Kiểm tra đứng trên đất
if (place_meeting(x, y + 1, oSolid)) {
	ysp = 0;

	if (keyboard_check_pressed(vk_up)) {
		ysp = -2;
		audio_play_sound(snd_jump, 0, false); // 🔊 CHỈ phát khi nhảy thật
	}
}

// Di chuyển + va chạm
move_and_collide(xsp, ysp, oSolid);

// Spike & Flag
if (place_meeting(x, y, oFlags)) {
	room_goto_next();
}

if (place_meeting(x, y, oSpike)) {
	room_restart();
}