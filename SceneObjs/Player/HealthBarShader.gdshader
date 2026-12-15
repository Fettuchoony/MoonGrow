shader_type canvas_item;

uniform sampler2D health_tex;

void vertex() {
	COLOR = vec4(texture(health_tex, UV / 1000.0));
	COLOR.yz = vec2(0.0 ,0.0);
	
	//COLOR = vec4(1.0, 1.0, 1.0, 1.0);
}

void fragment() {
	//COLOR = vec4(texture(health_tex, vec2(0.0, 0.0)).rgb, 0.0);
	
}

//void light() {
//	// Called for every pixel for every light affecting the CanvasItem.
//	// Uncomment to replace the default light processing function with this one.
//}
