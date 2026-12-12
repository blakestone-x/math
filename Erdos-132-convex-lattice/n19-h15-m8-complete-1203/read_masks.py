from pathlib import Path
import base64, gzip, hashlib, json
def read_masks(p):
    raw = gzip.decompress(base64.b64decode((Path(p)/'masks.json.gz.b64').read_bytes()))
    assert hashlib.sha256(raw).hexdigest() == '2e7c99b3f0d4f1438563cffee21a9c561ee978a544f3dae108e004822b28b05e'
    return json.loads(raw)
