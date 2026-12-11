from pathlib import Path
import json,subprocess,os
P=Path(__file__).resolve().parent;os.chdir(P)
count=0
for f in sorted(P.glob('retry-*-*.json')):
 r=json.loads(f.read_text());m=f.name.split('-')[1]
 u=json.loads(subprocess.check_output(['node','labels-pure.cjs',m],input=json.dumps(r['r']),text=True))
 assert u==r,f.name
 count+=1
print('PASS pure/native exact terminal receipts',count)
