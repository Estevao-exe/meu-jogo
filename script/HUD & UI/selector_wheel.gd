@tool
extends Control

const SPRITE_SIZE = Vector2(32, 32)

@export var cor_fundo: Color
@export var line_color: Color
@export var haighlight_color: Color

@export var outro_radius: int = 256
@export var inner_radius: int = 64
@export var line_widht: int = 4

@export var option: Array[WhellOption]

var selection = 0

func close():
	hide()
	
	return option[selection].name

func _draw():
	var offset = SPRITE_SIZE / -2
	
	draw_circle(Vector2.ZERO, outro_radius, cor_fundo)
	draw_arc(Vector2.ZERO, inner_radius, 0, TAU, 128, line_color, line_widht, true)

	if len(option) >= 3:
		
#desenho linhas separadas
		for i in range(len(option) -1):
			var rads = TAU * i / ((len(option) - 1))
			var points = Vector2.from_angle(rads)
			draw_line(
				points*inner_radius,
				points*outro_radius,
				line_color,
				line_widht,
				true
			)
		
		if selection == 0:
			draw_circle(Vector2.ZERO, inner_radius, haighlight_color)
		
		draw_texture_rect_region(
			option[0].atlas,
			Rect2(offset, SPRITE_SIZE),
			option[0].region
		)
		for i in range(1, len(option)):
			var start_rads = (TAU * (i - 1)) /  (len(option) -1)
			var end_rads = (TAU * i) /  (len(option) -1)
			var mid_rads = (start_rads + end_rads)/2.0 * -1
			var radius_mid = (inner_radius + outro_radius) / 2.0
			
			if selection == i:
				var points_per_arc = 32
				var points_inner = PackedVector2Array()
				var points_outer = PackedVector2Array()
			
				for j in range(points_per_arc+1):
					var angle = start_rads + j * (end_rads - start_rads) / points_per_arc
					points_inner.append(inner_radius * Vector2.from_angle(TAU-angle))
					points_outer.append(outro_radius * Vector2.from_angle(TAU-angle))
				
				points_outer.reverse()
				draw_polygon(
					points_inner + points_outer,
					PackedColorArray([haighlight_color])
				)
			
			
			var draw_pos = radius_mid * Vector2.from_angle(mid_rads) + offset
			draw_texture_rect_region(
				option[i].atlas,
				Rect2(draw_pos, SPRITE_SIZE),
				option[i].region
			)


func _process(_delta):
	var mouse_pos = get_local_mouse_position()
	var mouse_radius = mouse_pos.length()
	
	if mouse_radius < inner_radius:
		selection = 0
	else:
		var mouse_rads = fposmod(mouse_pos.angle() * -1, TAU)
		selection = ceil((mouse_rads / TAU) * (len(option) -1))
	
	queue_redraw()
