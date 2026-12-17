#!/usr/bin/env python3
"""Build a self-contained setup envelope from a single-file bootstrap and portable folder.
The apphost's .NET bundle is unchanged. The final trailer authenticates integrity
(not publisher identity) of both independent byte ranges.
Usage: python installer/package_setup.py BOOTSTRAP_EXE PORTABLE_DIRECTORY OUTPUT_EXE
"""
from pathlib import Path
import hashlib, io, struct, sys, zipfile

def main():
    if len(sys.argv) != 4:
        raise SystemExit(__doc__)
    bootstrap, folder, output = map(Path, sys.argv[1:])
    prefix = bootstrap.read_bytes()
    if prefix[:2] != b'MZ':
        raise ValueError('The bootstrap must be a Windows PE executable')
    raw = io.BytesIO()
    with zipfile.ZipFile(raw, 'w', compression=zipfile.ZIP_DEFLATED, compresslevel=6) as z:
        for f in sorted(folder.rglob('*')):
            if f.is_file():
                if f.is_symlink(): raise ValueError('Unexpected linked file: '+str(f))
                z.write(f, f.relative_to(folder).as_posix())
    payload = raw.getvalue()
    with zipfile.ZipFile(io.BytesIO(payload)) as z:
        assert z.testzip() is None
        assert 'Ahn8.Studio.exe' in z.namelist()
        assert 'docs/AHN-8_Studio_v2.0.0_User_Guide.pdf' in z.namelist()
    trailer = b'AHN8PKG1' + struct.pack('<q', len(payload)) + hashlib.sha256(payload).digest() + hashlib.sha256(prefix).digest()
    assert len(trailer) == 80
    output.write_bytes(prefix + payload + trailer)
    print(f'{output.name}: bootstrap {len(prefix):,}, ZIP {len(payload):,}, total {output.stat().st_size:,} bytes')
if __name__ == '__main__': main()
