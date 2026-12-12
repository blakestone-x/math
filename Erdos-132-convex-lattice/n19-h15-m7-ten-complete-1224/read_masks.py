from pathlib import Path
import base64, gzip, hashlib, json
def read_masks(p):
    raw = gzip.decompress(base64.b64decode((Path(p)/'masks.json.gz.b64').read_bytes()))
    assert hashlib.sha256(raw).hexdigest() == 'dcdc801788cad3d1b51a06a146257413d132734ae390d96aa53131b913eec2fa'
    return json.loads(raw)
