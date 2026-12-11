import json,base64,zlib,hashlib
from pathlib import Path
raw=zlib.decompress(base64.b64decode(Path('audit-rows.txt').read_text().strip(),validate=True))
assert hashlib.sha256(raw).hexdigest()==Path('audit-rows.sha256').read_text().strip()
local=Path('audit-rows.json')
if local.is_file(): assert json.loads(local.read_text())==json.loads(raw)
J=json.load(open('core14.out'));P=json.loads(raw)
assert len(P)==255 and all(r['survivors']==0 for r in P)
assert all(r['total']==0 for r in J[:-1])
assert J[-1]['works']==255 and J[-1]['fails']==0 and J[-1]['survival']==0
assert J[-1]['candidateCounts']==[r['candidates'] for r in P]
assert sum(r['multiset_choices'] for r in P)==111310
print('PASS255 independently matched candidate rows;111310 Python multisets;zero survivors in both implementations and all polygon cases.')
