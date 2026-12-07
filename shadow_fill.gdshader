shader_type canvas_item;

//const vec4 SHADOW_COLOR = vec4(0., 0., 0., 1.0);
const vec4 SHADOW_COLOR = vec4(0.020, 0.027, 0.086, 1.);

void fragment() {
	vec4 shadow_color = 
		vec4(SHADOW_COLOR.r, 
			 SHADOW_COLOR.g, 
			 SHADOW_COLOR.b, 
			 SHADOW_COLOR.a * COLOR.a);
	COLOR = shadow_color;
}
