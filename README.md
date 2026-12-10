# Computer Graphics Project

This project uses [Iris](https://www.irisshaders.dev/) to add shaders to Minecraft.

The documentation used for starting out can be found at [Iris Docs](https://shaders.properties).

The Project structure is based on the [Base-330](https://github.com/shaderLABS/Base-330) template pack.

The GLSL source code is located in the [shaders](.minecraft/shaderpacks/Countereds-CG-Shader/shaders) directory.

Currently implemented shaders:

1. [Dithering](#dithering):
Transparency dithering for water, glass, ice... 

2. [Normals View](#normals-view)

3. [World Curvature](#world-curvature)

## Dithering

Fragment shader to give transparency to translucent blocks.

Code is located in [gbuffers_water.fsh](.minecraft/shaderpacks/Countereds-CG-Shader/shaders/gbuffers_water.fsh)

1. We use a screen space approach to discard pixels based on a dithering map.
2. In the shaders.properties we disable alpha blending, so that the blocks don't use their built-in alpha blending anymore
3. Transparency is marked as a configurable variable, allowing for changes in [real time](.minecraft/shaderpacks/Countereds-CG-Shader/shaders/realtime.properties) 

## Normals-View

## World-Curvature

## Config

The [shaders.properties](.minecraft/shaderpacks/Countereds-CG-Shader/shaders/shaders.properties) file allows for configuring many [options](https://shaders.properties/current/reference/shadersproperties/overview/). 

1. Configuring and displaying user accessible shader options
2. Configuring internal shader settings

## AI Disclaimer

No AI was used for generation of any code in this project.
