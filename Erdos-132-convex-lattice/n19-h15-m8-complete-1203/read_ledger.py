from pathlib import Path
import base64,gzip,hashlib
HASH={'analytic.txt': 'c49e75da5a161276ce5ef668c9beeaf9c441e2f238520a25167b56e8e0383c8c', 'receipts.csv': 'a2fea6c203fd1e38c8b2823c84c50b7273150c0138ca3903263da9c645386603'}
def read_ledger(p):
    p=Path(p)
    raw=gzip.decompress(base64.b64decode(p.with_name(p.name+'.gz.b64').read_bytes()))
    assert hashlib.sha256(raw).hexdigest()==HASH[p.name]
    return raw.decode()
