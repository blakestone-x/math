from pathlib import Path
import base64, gzip, hashlib, json
def read_masks(p):
    raw = gzip.decompress(base64.b64decode((Path(p)/'masks.json.gz.b64').read_bytes()))
    assert hashlib.sha256(raw).hexdigest() == '5e4e1226377580cde6a4d237a3559687029ddd05a6aaf8c10b98905914e3e0b3'
    return json.loads(raw)
