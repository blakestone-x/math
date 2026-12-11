from pathlib import Path
import subprocess,json,os
P=Path(__file__).resolve().parent;os.chdir(P)
# Restore the original terminal receipts from compact, hash-checked text parts.
import base64,hashlib,zlib,re
M=json.loads(Path('packed.json').read_text())
raw=zlib.decompress(base64.b64decode(''.join(Path(p).read_text().strip()for p in M['parts']),validate=True))
assert hashlib.sha256(raw).hexdigest()==M['sha256']
for k,v in json.loads(raw).items():
 assert re.fullmatch(r'retry-\d+-\d+\.json',k)
 Path(k).write_text(v)
env=dict(os.environ);env.pop('SECTOR',None);env.pop('BUDGET',None)
for m in range(6,15):
 assert subprocess.check_output(['node','pure.cjs','1','0',str(m)],text=True,env=env)==Path(f'm{m}.out').read_text()
for script,expected in [('check-terminal.py','terminal-match.out'),('audit.py','audit.out'),('word-proof.py','word-proof.out'),('saturation.py','saturation.out')]:
 assert subprocess.check_output(['python3',script],text=True,env=env)==Path(expected).read_text()
print('PASS n19 h14: fresh complete census, pure rank receipts, exact terminals and saturation')
