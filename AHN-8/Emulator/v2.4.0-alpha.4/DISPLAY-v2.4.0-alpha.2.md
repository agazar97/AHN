# Studio 2.4.0-alpha.2

Video inspector now defaults to 640 × 480 logical display units. Select 320 × 240 or 640 × 480 above the display. The existing preferences JSON stores VideoScale (1 or 2); older preferences default to 2. The original 320 × 240 bitmap and nearest-neighbor rendering remain unchanged. Scrollbars allow access when the window is too small. OS DPI scaling still applies. No guest mouse coordinate mapping exists in HostInput; keyboard/controller input remains supported. ComboBox keyboard navigation is excluded from guest capture.

Build with Build-v2.4.0-alpha.2.ps1. Added headless checks for both sizes; tests have not been executed in the packaging environment.
