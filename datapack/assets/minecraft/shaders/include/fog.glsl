#version 150

// Nameless: view distance cap. Everything further than ~36 blocks melts into the fog (like the lowest render distance),
// whatever the player set in the video options. Same functions and signatures as vanilla 1.20.1; only the start and
// the end of the world fog are clamped. Underwater / lava / blindness fog stays as thick as before.

vec4 linear_fog(vec4 inColor, float vertexDistance, float fogStart, float fogEnd, vec4 fogColor) {
    if (fogStart < 100000.0) {
        fogStart = min(fogStart, 12.0);
        fogEnd = min(fogEnd, 36.0);
    }
    if (vertexDistance <= fogStart) {
        return inColor;
    }

    float fogValue = vertexDistance < fogEnd ? smoothstep(fogStart, fogEnd, vertexDistance) : 1.0;
    return vec4(mix(inColor.rgb, fogColor.rgb, fogValue * fogColor.a), inColor.a);
}

float linear_fog_fade(float vertexDistance, float fogStart, float fogEnd) {
    if (fogStart < 100000.0) {
        fogStart = min(fogStart, 12.0);
        fogEnd = min(fogEnd, 36.0);
    }
    if (vertexDistance <= fogStart) {
        return 1.0;
    } else if (vertexDistance >= fogEnd) {
        return 0.0;
    }

    return smoothstep(fogEnd, fogStart, vertexDistance);
}

float fog_distance(mat4 modelViewMat, vec3 pos, int shape) {
    if (shape == 0) {
        return length((modelViewMat * vec4(pos, 1.0)).xyz);
    } else {
        float distXZ = length((modelViewMat * vec4(pos.x, 0.0, pos.z, 1.0)).xyz);
        float distY = length((modelViewMat * vec4(0.0, pos.y, 0.0, 1.0)).xyz);
        return max(distXZ, distY);
    }
}
