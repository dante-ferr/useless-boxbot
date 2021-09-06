/// @description Insert description here
// You can write your code in this editor

//room_goto(rm_level_1)
global.player_blocked = false

/////////////Save variables
ini_open("savedata.ini")
global.current_level = ini_read_real("variables", "current_level", 0)
global.steam = ini_read_real("variables", "steam", 0)
global.guns = ini_read_real("variables", "guns", 0)
global.current_scene = ini_read_real("variables", "current_scene", 0)
global.language = ini_read_real("variables", "language", 0)
ini_close()

/////////////Texts
global.text = ds_list_create()

//Languages file
switch(global.language)
{
	case 0:
		ds_list_add(global.text, "On a distant planet inhabited by robots,") 
		ds_list_add(global.text, "Boxbot, a defective robot, has always been despised by other robots for doing nothing. However, he didn't care, as he always believed he could help his factory in some way.")
		ds_list_add(global.text, "One day at dawn...")
		ds_list_add(global.text, "President: - Boxbot, I'm sending you this message to let you know that our factory has been infected by a virus! I understand your difficulties, but you are our last salvation, since your outdated circuits are incompatible with the virus, and have remained in order in the face of this chaos. I trust your potential, go to the control room and defeat the virus!")
		ds_list_add(global.text, "Boxbot then leaves his comfortable trash bin and goes on this dangerous adventure.")
		ds_list_add(global.text, "Boxbot finally finds the control room. Will he be able to defeat the virus? The boss battle will be available in a future release. Thanks for playing!")
		ds_list_add(global.text, "Play")
		ds_list_add(global.text, "Restart Progress")
		ds_list_add(global.text, ": Interact")
		ds_list_add(global.text, "You got a steam maker! Press Space to jump and glide.")
		ds_list_add(global.text, "You got guns! Press X to shoot.")
		ds_list_add(global.text, "Press Space to continue")
		ds_list_add(global.text, "Press Esc to restart level")
		ds_list_add(global.text, "Steam")
		ds_list_add(global.text, "English")
		ds_list_add(global.text, "Portuguese")
		ds_list_add(global.text, "Language")
		break
		
	case 1:
		ds_list_add(global.text, "Em um planeta distante, habitado por robôs,") 
		ds_list_add(global.text, "Boxbot, um robô defeituoso, era sempre desprezado pelos outros robôs por não conseguir fazer nada. Entretanto, não se importava, pois sempre acreditava que poderia ajudar a fábrica de alguma forma.")
		ds_list_add(global.text, "Certo dia, ao amanhecer...")
		ds_list_add(global.text, "Presidente: - Boxbot, estou te enviando esta mensagem para avisar que a fábrica foi infectada por um vírus! Entendo as suas dificuldades, mas você é a nossa última salvação, visto que seus circuitos ultrapassados são incompatíveis com o vírus, e se mantiveram em ordem diante desse caos. Eu confio em seu potencial, vá até a sala de comando e derrote o vírus!")
		ds_list_add(global.text, "Boxbot, então, sai de sua confortável lixeira e parte para essa perigosa aventura.")
		ds_list_add(global.text, "Boxbot finalmente encontra a sala de comando. Ele será capaz de derrotar o vírus? A batalha contra o chefe estará disponível em uma futura versão. Obrigado por jogar!")
		ds_list_add(global.text, "Jogar")
		ds_list_add(global.text, "Reiniciar Progresso")
		ds_list_add(global.text, ": Interagir")
		ds_list_add(global.text, "Você adquiriu um liberador de vapor! Pressione Espaço para saltar e planar.")
		ds_list_add(global.text, "Você adquiriu disparadores! Pressione X para atirar.")
		ds_list_add(global.text, "Pressione Espaço para continuar")
		ds_list_add(global.text, "Pressione Esc para reiniciar nível")
		ds_list_add(global.text, "Vapor")
		ds_list_add(global.text, "Inglês")
		ds_list_add(global.text, "Português")
		ds_list_add(global.text, "Idioma")
		break
}

/////////Scenes
var w = 30
var h = 4
global.scene = ds_grid_create(w, h)

for (var i = 0; i < w; i ++)
{
	//Sprite
	global.scene[i, 0] = i
	
	//Next
	global.scene[i, 2] = "scene"
}
global.scene[4, 2] = rm_level_1
global.scene[5, 2] = rm_menu

//Texts
for (var i = 0; i < w; i ++)
{
	global.scene[i, 1] = ds_list_find_value(global.text, i)
}

/*
imagem
texto
trocar de room ou de cena?