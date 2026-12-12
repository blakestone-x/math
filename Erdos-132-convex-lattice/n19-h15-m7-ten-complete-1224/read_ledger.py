from pathlib import Path
import base64,gzip,hashlib
HASH={'receipts.csv': 'b2b8f0d16c284f1ae3167daf4f14566d91efc58525c0c5fdbeb3075f3875bb20', 'analytic.txt': '9eae2d3fa539a2cd1d4cd6bd4b55218a097e9d18b733f33f35996e26f4fb66a6'}
def read_ledger(p):
    p=Path(p)
    raw=gzip.decompress(base64.b64decode(p.with_name(p.name+'.gz.b64').read_bytes()))
    assert hashlib.sha256(raw).hexdigest()==HASH[p.name]
    return raw.decode()
