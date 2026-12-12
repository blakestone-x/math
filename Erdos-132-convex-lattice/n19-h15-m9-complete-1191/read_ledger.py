from pathlib import Path
import base64,gzip,hashlib
HASH={'analytic.txt': 'cd1b67d3607c26d57b409e17d9089cd3648341f819b178499e3bbf73b6e8dcc9', 'receipts.csv': '5637ff3c6257dd5df6fb2c71d38beaf6d03d75d58051b01e016432001a2c9c42'}
def read_ledger(p):
    p=Path(p)
    raw=gzip.decompress(base64.b64decode(p.with_name(p.name+'.gz.b64').read_bytes()))
    assert hashlib.sha256(raw).hexdigest()==HASH[p.name]
    return raw.decode()
