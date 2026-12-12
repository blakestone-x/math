from pathlib import Path
import base64, gzip, hashlib, json
def read_masks(p):
    raw = gzip.decompress(base64.b64decode((Path(p)/'masks.json.gz.b64').read_bytes()))
    assert hashlib.sha256(raw).hexdigest() == '6f254788a73418e42e35f4d57f43914633b2e1bbb27ffbe2871bf93680d29738'
    return json.loads(raw)
