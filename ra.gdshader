shader_type canvas_item;

#include "utils/utils.gdshaderinc"

uniform float angulo = 75.0;

void fragment() {
	mat2 matriz_rotacion = mat2(
		vec2(cos(angulo), sin(angulo)),
		vec2(-sin(angulo), cos(angulo))
	);
	
	vec2 uv_rotada = UV * matriz_rotacion;
	vec2 uv_movido = vec2(uv_rotada.x, uv_rotada.y - mod(TIME, 10));
	
	vec2 uv_dividida = vec2(uv_movido.x * 20.0, uv_movido.y * 2.0);
	float id = hash(floor(uv_dividida.x));
	float y_desfase = uv_dividida.y +id;
	
	float ancho = smoothstep(0.1, 0.0, abs(fract(uv_dividida.x)));
	float largo = smoothstep(0.8, 0.9, fract(y_desfase));
	
	float gota = ancho * largo;
	
	COLOR = vec4(1,1,1,gota);
}

//void light() {
//	// Called for every pixel for every light affecting the CanvasItem.
//	// Uncomment to replace the default light processing function with this one.
//}
