# **Lab 3: Sistema de Selección de Unidades (RTS Style)**

Este laboratorio se centra en la mecánica de **selección por caja (Drag Selection)** y **selección individual**, fundamental para gestionar tus "Honk-mons".

## **1\. Preparación de la Unidad (Honk-mon)**

Cada unidad que quieras que sea seleccionable debe cumplir estos requisitos mínimos:

1. Pertenecer a un **Grupo** llamado "units".  
2. Tener un nodo visual (como un Sprite2D o un Panel) que sirva de indicador de selección (un círculo en los pies, por ejemplo) que por defecto esté oculto.  
3. Un script con una variable is\_selected.

### **Script sugerido para la Unidad:**

extends CharacterBody2D

var is\_selected \= false:  
	set(value):  
		is\_selected \= value  
		$SelectionVisual.visible \= value \# Muestra/oculta el círculo de selección

func \_ready():  
	add\_to\_group("units")

## **2\. El Sistema de Selección (Controller)**

Este script debe ir en un nodo dedicado (ej. SelectionManager) o en la Camera2D de tu escena. Utiliza una técnica de consulta de física para detectar qué unidades están dentro del área dibujada.

### **Instrucciones del Master Prompt para la IA:**

"Actúa como un experto en Godot 4\. Vamos a crear un sistema de selección RTS independiente.  
Contexto: Tengo unidades en el grupo 'units' que heredan de CharacterBody2D.  
Tu misión:

1. Implementa una lógica de entrada donde al mantener **Click Izquierdo** se empiece a dibujar un ColorRect (rectángulo transparente) que represente la caja de selección.  
2. Al soltar el click, utiliza PhysicsShapeQueryParameters2D y un RectangleShape2D para detectar qué unidades están dentro del área.  
3. Si el jugador solo hace un **Click rápido** (sin arrastrar), el sistema debe seleccionar solo la unidad que esté directamente bajo el cursor.  
4. Asegúrate de limpiar la selección previa antes de añadir las nuevas unidades seleccionadas.  
   Output: Dame un script único que maneje el dibujo de la caja y la lógica de detección."

## **3\. Lógica Técnica Clave (Resumen)**

Para que el sistema sea profesional, la IA debería ayudarte a implementar estos pasos:

1. **Input Handling:** Detectar MOUSE\_BUTTON\_LEFT en \_unhandled\_input para capturar la start\_position.  
2. **Visual Box:** Actualizar el tamaño y posición de un ColorRect o usar \_draw() para pintar el marco de selección.  
3. **Detección por Query:**  
   * Crear un PhysicsShapeQueryParameters2D.  
   * Asignarle un RectangleShape2D con el tamaño de la caja de arrastre.  
   * Usar get\_world\_2d().direct\_space\_state.intersect\_shape(query) para obtener los objetos.  
4. **Validación:** Filtrar los resultados para asegurar que solo seleccionamos nodos que estén en el grupo "units".

## **4\. Plugin Recomendado (Opcional)**

Si prefieres no escribir la lógica de detección matemática, puedes buscar en la **Asset Library** de Godot:

* **RTS Selection Move Demo (por LeProfesseurStagiaire):** Es un excelente punto de partida para Godot 4 que incluye selección y movimiento de formación.

### **Tips de Integración con Honk Magic:**

* **Prioridad de Input:** Asegúrate de que este sistema no interfiera con el dibujo de runas. Una buena práctica es que si el jugador pulsa una tecla (ej. Shift), entre en "Modo Comandante" para seleccionar unidades.  
* **FeedBack:** Pide a la IA que añada un sonido de 'Honk\!' suave cuando una unidad sea seleccionada individualmente.