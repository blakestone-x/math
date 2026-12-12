from pathlib import Path
import base64, gzip, hashlib, json
def read_masks(p):
    raw = gzip.decompress(base64.b64decode((Path(p)/'masks.json.gz.b64').read_bytes()))
    assert hashlib.sha256(raw).hexdigest() == 'da1da95f68ef028dfa13e84b1e1a277e7620118c85c19a0e0389272625d004b6'
    return json.loads(raw)
