# Responsive video presentation — v2.4.0-alpha.4

The video inspector uses a finite, flexible grid cell and Uniform image stretch with nearest-neighbor interpolation. The native 320×240 bitmap is unchanged. The fixed size selector, video scroll viewport, forced window resizing and VideoScale preference are removed. Existing preference files remain readable; the obsolete property is ignored. VRAM and other inspector scrollbars remain intentional. Fractional scaling is allowed. The window remains manually resizable and maximizable.

Regression checks cover removal of fixed sizing and viewport, uniform stretch, and layout fit at two window sizes. Build and visual testing are required on a .NET 10 environment.
