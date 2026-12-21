#include <flutter/runtime_effect.glsl>
uniform vec2 uSize;
uniform float uReveal;
uniform float uCollapse;
uniform sampler2D uPalette;
out vec4 fragColor;

void main() {
  vec2 uv = FlutterFragCoord().xy/uSize;
  float x = smoothstep(0.08,0.92,uv.x);
  float y = uv.y + 0.08*(1.0-uReveal) + 0.12*uCollapse;
  // Map the original smooth blends to texel centers. Bilinear filtering
  // interpolates the two columns and the nearest pair of rows.
  float row = smoothstep(0.10,0.52,y) + smoothstep(0.52,0.93,y);
  vec2 paletteUV = (vec2(x,row)+0.5)/vec2(2.0,3.0);
  vec3 light = texture(uPalette,paletteUV).rgb;
  float luma = dot(light,vec3(0.2126,0.7152,0.0722));
  light = clamp(mix(vec3(luma),light,1.55),0.0,1.0);
  // Lift dark artwork while preserving the hue of each side.
  float peak = max(light.r,max(light.g,light.b));
  light *= 0.86 / (0.28 + 0.72*peak);
  vec2 halfPoster = min(0.35*uSize.x,135.0)*vec2(1.0,1.5);
  vec2 outside = max(abs(uv-0.5)*uSize-halfPoster,vec2(0.0));
  float spread = mix(18.0,108.0,uReveal);
  float halo = exp(-length(outside)/spread);
  float fade = 1.0-smoothstep(0.88,1.0,uv.y);
  float alpha = uReveal*fade*halo*(1.0-smoothstep(0.0,0.8,uCollapse));
  fragColor = vec4(light*alpha,alpha);
}
