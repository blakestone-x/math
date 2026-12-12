from pathlib import Path
import base64,gzip,hashlib
HASH={'analytic.txt': 'db7b8217594ac4a656477fcd6477e52a860f0bfc5c24738101b46b336e43a209', 'receipts.csv': 'b4dca0e6a9a770182e92c6537aecb3fc25a22a80a216bf0e433d6ef9eb680999'}
def read_ledger(p):
    p=Path(p)
    raw=gzip.decompress(base64.b64decode(p.with_name(p.name+'.gz.b64').read_bytes()))
    assert hashlib.sha256(raw).hexdigest()==HASH[p.name]
    return raw.decode()
