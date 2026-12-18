extends Area2D
 

func _on_body_entered(body: Node2D) -> void:
	print("touched: ", body.name)
	if body.name == "player":
		
		body.respawn()
