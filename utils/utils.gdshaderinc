float hash(float x){
	return fract(sin(x) * 43758.5453);
}

float hash21(vec2 p) {
    // Multiplicamos por valores que no sean múltiplos entre sí (preferiblemente primos)
    // Esto "revuelve" las coordenadas X e Y.
    p = fract(p * vec2(123.34, 456.21));
    
    // Sumamos el producto de X e Y a un valor constante
    p += dot(p, p + 45.32);
    
    // Devolvemos la parte decimal de un seno muy grande
    return fract(p.x * p.y);
}