# v0.8.1 resident ROM reduction candidate

Moved browser navigation, deletion, keyboard decoding, video initialization/theme and browser activation into groups 22–26. Keyboard state, lookup tables, cursor bytes, font, browser data, pointer-consuming drawing helpers and the execution wrapper remain resident. Existing rendering logic is unchanged.

Requires Studio v2.4.0-alpha.1 or later and 256 banks. Actual compiled ROM and bank sizes have not been verified. SDK code and dispatch stubs remain resident.
