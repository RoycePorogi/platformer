extends CanvasLayer

func _process(delta):

	$Lives.text = "Lives: " + str(GameManager.lives)
	$Coins.text = "Coins: " + str(GameManager.coins)
