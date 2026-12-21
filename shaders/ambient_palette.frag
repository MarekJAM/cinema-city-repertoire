#include <flutter/runtime_effect.glsl>
uniform sampler2D uPoster;
out vec4 fragColor;

// Blend broad patches of the artwork so no text or outlines carry over.
vec3 sampleArea(vec2 center) {
  vec3 c = vec3(0.0);
  for (int i=0; i<12; ++i) {
    float a = float(i)*2.39996;
    vec2 offset = sqrt(float(i)+0.5)*vec2(0.055,0.042)*vec2(cos(a),sin(a));
    c += texture(uPoster,clamp(center+offset,0.01,0.99)).rgb;
  }
  return c/12.0;
}

// One texel per patch, in two columns and three rows.
void main() {
  vec2 pixel = FlutterFragCoord().xy;
  float x = pixel.x < 1.0 ? 0.19 : 0.81;
  float y = pixel.y < 1.0 ? 0.18 : (pixel.y < 2.0 ? 0.48 : 0.81);
  fragColor = vec4(sampleArea(vec2(x,y)),1.0);
}
