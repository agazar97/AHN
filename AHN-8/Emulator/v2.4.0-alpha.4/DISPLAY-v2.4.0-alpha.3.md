# Display layout correction

Alpha.1 used a maximum presentation size of 640 x 480 DIPs for its 320 x 240 framebuffer. Alpha.3 uses 640 x 480 DIPs for the native option and 1280 x 960 DIPs for HDMI, with fixed minimum and maximum image dimensions and a fixed bezel inside a scroll viewer. The video window attempts to fit the selected size within the monitor working area; scrollbars preserve image size when space is insufficient. Actual physical pixels depend on OS DPI scaling. Framebuffer and overlay support unchanged.

Build with Build-v2.4.0-alpha.3.ps1. Runtime verification pending.
