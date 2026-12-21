#include <flutter/runtime_effect.glsl>
uniform vec2 uSize;
uniform float uProgress;
uniform sampler2D uPoster;
out vec4 fragColor;

void main() {
  vec2 uv = FlutterFragCoord().xy / uSize;
  float strength = 4.0*uProgress*(1.0-uProgress);
  vec2 p = uv - 0.5;
  float radius = dot(p,p);
  // Keep the corners pinned and ease the lens back to neutral at both ends.
  vec2 lens = uv - p*(0.5-radius)*0.095*strength;
  vec2 fringe = p*radius*0.018*strength;
#ifdef IMPELLER_TARGET_OPENGLES
  lens.y = 1.0-lens.y;
  fringe.y = -fringe.y;
#endif
  vec4 color = texture(uPoster,lens);
  color.r = texture(uPoster,lens+fringe).r;
  color.b = texture(uPoster,lens-fringe).b;
  float sweep = uv.x + 0.32*uv.y - mix(-0.2,1.52,uProgress);
  float reflection = 0.075*strength*exp(-65.0*sweep*sweep);
  color.rgb = mix(color.rgb,vec3(1.0,0.96,0.87)*color.a,reflection);
  fragColor = color;
}
