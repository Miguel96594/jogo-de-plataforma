#region Movimentação
	//Movimentação por letras
	//Futuramente você pode deixar o usuário escolher as teclas
	//cima = "W"
	teclaCima = keyboard_check(ord("W"))
	teclaBaixo = keyboard_check(ord("S"))
	teclaEsq = keyboard_check(ord("A"))
	teclaDir = keyboard_check(ord("D"))

	//Movimentação por setas
	setaCima = keyboard_check(vk_up)
	setaBaixo = keyboard_check(vk_down)
	setaEsq = keyboard_check(vk_left)
	setaDir = keyboard_check(vk_right)
	
	//Barra de espaço
	barraEspaco = keyboard_check(vk_space)
	
	//Movimentação horizontal
	movimentoHorizontal = -(teclaEsq or setaEsq) + (teclaDir or setaDir)
	velocidadeHorizontal = movimentoHorizontal * velocidade
	
	//Movimento Vertical
	velocidadeVertical += gravidade
	movimentoVertical = setaCima or teclaCima or barraEspaco
	
	
	
	
	
	
	colisaoBaixo = place_meeting(x, y + velocidadeVertical, objchao2) or place_meeting(x, y + velocidadeVertical, objchao1)
	colisaoBaixoContrario = place_meeting(x, y + sign(velocidadeVertical), objchao2) or place_meeting(x, y + sign(velocidadeVertical), objchao1)
	colisaoHorizontal = place_meeting(x + velocidadeHorizontal, y, objchao2) or place_meeting(x + sign(velocidadeHorizontal), y, objchao1)
	colisaoHorizontalContraria = place_meeting(x + sign(velocidadeHorizontal), y, objchao2) or place_meeting(x + sign(velocidadeHorizontal), y, objchao1)
	
	if colisaoHorizontal{
		while !colisaoHorizontal{
			x += sign(velocidadeHorizontal)
			colisaoHorizontalContraria = place_meeting(x + sign(velocidadeHorizontal), y,  objchao2) or place_meeting(x + sign(movimentoHorizontal * velocidade), y, objchao2)
		}
		 velocidadeHorizontal = 0
	}
	
	if colisaoBaixo{
		while ! colisaoBaixoContrario{
			y+= sign(velocidadeVertical)
			colisaoBaixoContrario = place_meeting(x, y + sign(velocidadeVertical), objchao2) or place_meeting(x, y + sign(velocidadeVertical), objchao1)
		}
		velocidadeVertical  = 0
	}
	x += velocidadeHorizontal
	y += velocidadeVertical
	
	
	if colisaoBaixo and movimentoVertical{
		velocidadeVertical -= 16
	}
	
	if movimentoHorizontal < 0 and image_xscale > 0{
		image_xscale *= -1
	}
	
	if movimentoHorizontal > 0 and image_xscale < 0{
		image_xscale *= -1
	}


#region Controle da vida
		
	if global.vidas ==0{
			global.vidas = 5
			global.pontos = 0

	}
		
	if global.pontos == 10{
		global.vidas++
		global.pontos = 0
	
	}
	
	if y >= room_height{

		room_restart()
		global.vidas--
	}
	
#endregion