shader_type canvas_item;

uniform sampler2D health_tex : filter_nearest, repeat_enable;
uniform vec2 scale;

void vertex() {
	
	//COLOR.yz = vec2(0.0 ,0.0);
	
	//COLOR = vec4(1.0, 1.0, 1.0, 1.0);
}

void fragment() {
	float speed = 0.5;
	vec2 scrolled_uv = UV + speed * TIME;
	float red_val = texture(health_tex, scrolled_uv).r;
	float remap = mix(0.2, 0.9, red_val);
	COLOR = vec4(remap, 0.0, 0.0, 1.0);
	//COLOR = vec4(texture(health_tex, vec2(0.0, 0.0)).rgb, 0.0);
	
}

//void light() {
//	// Called for every pixel for every light affecting the CanvasItem.
//	// Uncomment to replace the default light processing function with this one.
//}
