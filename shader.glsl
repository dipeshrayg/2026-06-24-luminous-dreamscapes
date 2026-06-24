precision mediump float;

uniform vec2 u_resolution;
uniform float u_time;
uniform vec2 u_mouse;
uniform float u_flowSpeed;
uniform float u_intensity;

// Function to generate pseudo-random values
float random(vec2 st) {
    return fract(sin(dot(st.xy, vec2(12.9898, 78.233))) * 43758.5453123);
}

// Function to generate smooth noise
float noise(vec2 st) {
    vec2 i = floor(st);
    vec2 f = fract(st);

    vec2 u = f * f * (3.0 - 2.0 * f);

    return mix(
        mix(random(i + vec2(0.0, 0.0)), random(i + vec2(1.0, 0.0)), u.x),
        mix(random(i + vec2(0.0, 1.0)), random(i + vec2(1.0, 1.0)), u.x),
        u.y
    );
}

// Function to create fractal Brownian motion (FBM) for texture generation
float fbm(vec2 st) {
    float value = 0.0;
    float amplitude = 0.5;
    float frequency = 0.0;
    for (int i = 0; i < 5; i++) {
        value += amplitude * noise(st);
        st *= 2.0;
        amplitude *= 0.5;
    }
    return value;
}

// Main function
void main() {
    vec2 st = gl_FragCoord.xy / u_resolution;
    st.x *= u_resolution.x / u_resolution.y; // Correct aspect ratio

    // Time variant to animate patterns
    float time = u_time * u_flowSpeed;

    // Create a dynamic wavy pattern
    float wave1 = sin(st.x * 10.0 + time) * 0.5 + 0.5;
    float wave2 = sin(st.y * 10.0 + time) * 0.5 + 0.5;

    // Combine multiple patterns with fbm for texture and dynamics
    vec2 q = vec2(0.0);
    q.x = fbm(st + vec2(0.0, time * 0.1));
    q.y = fbm(st + vec2(5.2, -time * 0.2));

    float pattern = fbm(st + q * u_intensity);

    // Color palette creation
    vec3 color = mix(
        mix(vec3(0.2, 0.6, 0.35), vec3(1.0, 0.75, 0.0), wave1),
        vec3(0.55, 0.15, 0.65),
        wave2
    );

    // Blend pattern into color
    color *= vec3(pattern * u_intensity);

    // Apply mouse interaction effect
    float mouseDist = distance(st, u_mouse);
    color = mix(color, vec3(1.0, 1.0, 1.0), 0.1 / (mouseDist + 0.01));

    gl_FragColor = vec4(color, 1.0);
}