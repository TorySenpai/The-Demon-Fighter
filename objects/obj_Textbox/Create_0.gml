//Параметры
textbox_width = 286;
textbox_height = 82;
border = 8;
line_sep = 15; //межстрочный интервал
line_width = textbox_width - border*2;
txtb_sprite = spr_Textbox;
txtb_image = 0;
txtb_image_spd = 0;

//текст
page = 0;
page_number = 0;
text[0] = "text";

text_length[0] = string_length(text[0]);
draw_char = 0;
text_speed = 0.5;

setup = false;

