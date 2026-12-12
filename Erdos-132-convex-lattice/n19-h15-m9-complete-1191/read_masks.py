from pathlib import Path
import base64, gzip, hashlib, json
def read_masks(p):
    raw = gzip.decompress(base64.b64decode((Path(p)/'masks.json.gz.b64').read_bytes()))
    assert hashlib.sha256(raw).hexdigest() == '704e819eaa9a69f2e8c7470b693fd2dbdf81058f862d0150db87d1e19558501c'
    return json.loads(raw)
