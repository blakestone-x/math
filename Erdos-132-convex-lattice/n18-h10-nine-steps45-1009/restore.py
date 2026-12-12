"""Recreate the large JSON inputs from exact, portable text parts."""
import base64,hashlib,json,zlib
from pathlib import Path
def restore():
    for name,record in json.loads(Path('packed-receipts.json').read_text()).items():
        b64=''.join(Path(p).read_text().strip() for p in record['parts'])
        original=zlib.decompress(base64.b64decode(b64,validate=True))
        assert hashlib.sha256(original).hexdigest()==record['sha256'],name
        Path(name).write_bytes(original)
if __name__=='__main__':
    restore()
