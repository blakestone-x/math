"""Test two malformed input streams and the omitted-pivot variant."""
import gzip
import hashlib
from pathlib import Path
import subprocess
import sys

def reject(exe, data, expected):
    run=subprocess.run([str(Path(exe).resolve())], input=data, capture_output=True)
    assert run.returncode == 1, (exe,run.returncode)
    msg=f"Rejected after {expected} verified events."
    assert run.stderr.decode().strip()==msg, run.stderr
    return msg

certificate=gzip.decompress(Path(sys.argv[1]).read_bytes())
assert hashlib.sha256(certificate).hexdigest()=="d67a2eaeceae609ada9c2200aa5291331d36594d7bcf32c4e7d1ea7070b219e3"
fields=certificate.splitlines()[0].split()
assert fields[29]==b"19"
fields[29]=b"14"
print("Infeasible ban.",reject(sys.argv[2],b" ".join(fields)+b"\n",0))
print("Truncated stream.",reject(sys.argv[2],certificate[:100000],1259))
print("Missing pivot premise.",reject(sys.argv[3],certificate,30588))
