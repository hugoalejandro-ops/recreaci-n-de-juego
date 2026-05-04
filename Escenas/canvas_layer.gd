extends CanvasLayer

func _ready():
	# Conectar señales de los botones
	$Izquierda.connect("pressed", Callable(self, "_on_left_pressed"))
	$Izquierda.connect("released", Callable(self, "_on_left_released"))
	
	$Derecha.connect("pressed", Callable(self, "_on_right_pressed"))
	$Derecha.connect("released", Callable(self, "_on_right_released"))
	
	$Saltar.connect("pressed", Callable(self, "_on_jump_pressed"))

# Funciones para Izquierda
func _on_left_pressed():
	Input.action_press("ui_left")
func _on_left_released():
	Input.action_release("ui_left")

# Funciones para Derecha
func _on_right_pressed():
	Input.action_press("ui_right")
func _on_right_released():
	Input.action_release("ui_right")

# Función para Saltar
func _on_jump_pressed():
	# Dispara la acción y la libera inmediatamente para que no se quede saltando
	Input.action_press("ui_accept")
	Input.action_release("ui_accept")
