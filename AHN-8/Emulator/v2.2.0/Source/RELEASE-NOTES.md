# AHN-8 Studio 1.0.0 — release notes

Stable software baseline — 16 December 2026.

## Release contents

- Windows x64 portable application and CLI, with the .NET runtime.
- Offline, native-dialog, per-user setup/uninstaller, with Start menu integration,
  optional desktop shortcut, and Windows Settings uninstall entry.
- Full C# source, setup source and packaging script, target runtime C library,
  examples, ISA reference, compiler/ABI/linker/runtime/debugger/optimizer references,
  user guide, and regression tests.
- New release version and original AHN-8 application icon.

## Compatibility and capabilities

This is the stabilized v0.7.0 toolchain. ISA v1.0 and the target memory map
are unchanged. Existing A8O-1 objects and AHN8-PROJECT-1 projects are supported.
O1 is the default; O0 is available for comparison. Multi-file projects, header
files, independently compiled objects, static linking, typed variables and
read-only watches, source breakpoints and F10/F11/F12 stepping are included.

No ELF format is invented for this custom target; A8O, raw image and the
debug JSON are the supported exchange formats. C support is a documented
freestanding subset, not a fully ISO-conforming hosted implementation.
No hardware design or physical CPU validation is included in this release.

## Windows installation

Run the supplied Setup x64 executable as your normal Windows user. It works
offline and installs in %LOCALAPPDATA%\Programs\AHN-8 Studio. Close Studio and
the CLI before upgrading/removing. Projects should be saved outside the install
directory. Setup does not modify PATH or file associations. It is not signed;
verify the release SHA-256 sums before trusting it. On a managed PC, follow
the organization's software installation policy.

An upgrade stages the new installation and preserves modified/extra files
from an old recognized installation in a separate backup folder, if needed.
Setup refuses to replace an unrecognized existing directory. Uninstall deletes
only unchanged receipt-listed files and its own shortcuts/registration;
modified and extra files remain. The temporary removal worker may remain in
Windows' TEMP directory if deferred deletion is unavailable.

## Verification scope

The user reported successful testing of v0.7.0 on Windows. The v1.0.0
managed code was built and regression-tested, the GUI was exercised through
Avalonia Headless, and the installer package/file operations were checked.
The Windows executables were cross-published for x64. Native Windows setup,
shortcut registration, app launch, upgrade and removal still require the
Windows acceptance checklist in BUILD-AND-RELEASE.md. No signed release or
physical hardware conformance claim is made.
