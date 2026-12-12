from pathlib import Path
import base64, gzip, hashlib, json
def read_masks(p):
    raw = gzip.decompress(base64.b64decode((Path(p)/'masks.json.gz.b64').read_bytes()))
    assert hashlib.sha256(raw).hexdigest() == '0618ed819641b6cb1002cc5d89aaa7faea2aeeb2335cd89286e16e6aa2b27218'
    return json.loads(raw)
