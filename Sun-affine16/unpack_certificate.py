#!/usr/bin/env python3
"""Restore the exact checked JSON certificate from its lossless release archive."""
from pathlib import Path
import bz2
import hashlib
import os
import tempfile

ROOT = Path(__file__).resolve().parent
NAME = 'conjugacy_certificates.json'
EXPECTED_SHA256 = 'a86de597f9c1e188bf85058beb833ff9c7597df25a538affb1bfa409aa590f07'


def main():
    data = bz2.decompress((ROOT/(NAME+'.bz2')).read_bytes())
    digest = hashlib.sha256(data).hexdigest()
    if digest != EXPECTED_SHA256:
        raise SystemExit('Certificate archive does not reproduce the checked JSON hash.')
    target = ROOT/NAME
    if target.exists():
        if target.read_bytes() != data:
            raise SystemExit('Existing JSON differs from the checked certificate; no file changed.')
        print('Existing certificate already matches the checked bytes.')
    else:
        temporary = None
        try:
            with tempfile.NamedTemporaryFile(dir=ROOT, prefix='.certificate-', delete=False) as stream:
                temporary = Path(stream.name)
                stream.write(data)
            # Linking a completed temporary file publishes it atomically and
            # fails safely if another process created the target meanwhile.
            os.link(temporary, target)
        finally:
            if temporary is not None:
                temporary.unlink(missing_ok=True)
        print('Restored '+NAME+' ('+str(len(data))+' bytes).')
    print('SHA256 '+NAME+' '+digest)
    print('Status: PASS')


if __name__ == '__main__':
    main()
