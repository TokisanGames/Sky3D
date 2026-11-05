// Copyright (c) 2023-2026 Cory Petkovsek and Contributors
// Copyright (c) 2021 J. Cuellar
//
// Compatibility version of the Sky3D sky shader w/o quarter_res subpass for Godot <=4.5.
// On Godot 4.5.x its sky template cannot even compile a QUARTER_RES_COLOR read. The 
// template's sampler block references Vulkan-only sampler macros (SAMPLER_LINEAR_CLAMP, 
// etc) that GLES3 never defines, so the whole shader fails with "undefined variable". This
// wrapper omits the render_mode flag and the read. 

shader_type sky;
render_mode use_debanding;

#include "SkyRender.gdshaderinc"
