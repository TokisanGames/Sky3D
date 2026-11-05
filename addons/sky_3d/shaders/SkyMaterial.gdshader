// Copyright (c) 2023-2026 Cory Petkovsek and Contributors
// Copyright (c) 2021 J. Cuellar
//
// Forward+ / Mobile version of the sky shader that supports quarter_res subpass.
// Applied in SkyDome._apply_sky_shader().

shader_type sky;
render_mode use_debanding, use_quarter_res_pass;

#define QUARTER_RES_READ
#include "SkyRender.gdshaderinc"
