extends Node2D

var dragging = false
var start_pos = Vector2.ZERO
var end_pos = Vector2.ZERO
var selection_box_color = Color(0, 1, 0, 0.2)
var selection_border_color = Color(0, 1, 0)

func _unhandled_input(event):
	if event is InputEventMouseButton:
		if event.button_index == MOUSE_BUTTON_LEFT:
			if event.pressed:
				dragging = true
				start_pos = event.position
				end_pos = start_pos
			else:
				if dragging:
					dragging = false
					end_pos = event.position
					queue_redraw()
					_select_units()
		
		elif event.button_index == MOUSE_BUTTON_RIGHT and event.pressed:
			_move_selected_units(event.position)

	elif event is InputEventMouseMotion and dragging:
		end_pos = event.position
		queue_redraw()

func _move_selected_units(target_pos):
	for unit in get_tree().get_nodes_in_group("units"):
		if unit.is_selected and unit.has_method("move_to"):
			# Añade un pequeño margen aleatorio (dispersión) para que no se amontonen en un solo punto
			var spread = 30.0
			var random_offset = Vector2(
				randf_range(-spread, spread),
				randf_range(-spread, spread)
			)
			unit.move_to(target_pos + random_offset)

func _draw():
	if dragging:
		var top_left = Vector2(min(start_pos.x, end_pos.x), min(start_pos.y, end_pos.y))
		var size = (end_pos - start_pos).abs()
		var draw_rect_box = Rect2(top_left, size)
		
		draw_rect(draw_rect_box, selection_box_color)
		draw_rect(draw_rect_box, selection_border_color, false, 2.0)

func _select_units():
	var top_left = Vector2(min(start_pos.x, end_pos.x), min(start_pos.y, end_pos.y))
	var size = (end_pos - start_pos).abs()
	var rect = Rect2(top_left, size)
	
	# Clean previous selection
	for unit in get_tree().get_nodes_in_group("units"):
		unit.is_selected = false

	# Threshold for single click vs drag (e.g., 5px movement)
	if size.length() < 10: 
		_single_select(end_pos)
	else:
		_drag_select(rect)

func _single_select(pos):
	var space = get_world_2d().direct_space_state
	var query = PhysicsPointQueryParameters2D.new()
	query.position = pos
	# Increase collision mask if needed, currently checking all
	
	var result = space.intersect_point(query)
	for item in result:
		var collider = item.collider
		if collider.is_in_group("units"):
			collider.is_selected = true
			if collider.has_method("play_selected_sound"):
				collider.play_selected_sound()
			else:
				print("Honk! Unit selected.")
			break # Select only one

func _drag_select(rect):
	var space = get_world_2d().direct_space_state
	var query = PhysicsShapeQueryParameters2D.new()
	var shape = RectangleShape2D.new()
	shape.size = rect.size
	query.shape = shape
	query.transform = Transform2D(0, rect.get_center())
	
	# Godot 4 intersect_shape returns an array of dictionaries
	var result = space.intersect_shape(query)
	
	for item in result:
		var collider = item.collider
		if collider.is_in_group("units"):
			collider.is_selected = true
