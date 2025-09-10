#region Tamanho da tela
	//Botão esc
	botaoEsc = keyboard_check_pressed(vk_escape)
	
	
	//Botão F
	botaof = keyboard_check_pressed(ord("F"))

	//Botão F11
	botaoF11 = keyboard_check_pressed(vk_f11)
	
	if botaoEsc{
		window_set_fullscreen(false)
	}
	
	if botaof or botaoF11{
		if window_get_fullscreen(){
			window_set_fullscreen(false)
		}
		else{
			window_set_fullscreen(true)
		}
	}
	
#endregion


#region Alteralção das fases
	//Botão para reiniciar a fase

	botaoR = keyboard_check_pressed(ord("R"))

	if botaoR{
		room_restart()
}

#region Alteração