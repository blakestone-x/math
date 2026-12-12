from pathlib import Path
import base64,gzip,hashlib
HASH={'receipts.csv': 'f40f6256546451066840ca15f134747497f04a6a069db2b719754d30c5894cf8', 'analytic.txt': 'e69d110e8721854a16adc367dd18174692b221602fd596bb6ef6c0a9a0351e02'}
def read_ledger(p):
    p=Path(p)
    raw=gzip.decompress(base64.b64decode(p.with_name(p.name+'.gz.b64').read_bytes()))
    assert hashlib.sha256(raw).hexdigest()==HASH[p.name]
    return raw.decode()
