import glob,json,base64,zlib,subprocess
from pathlib import Path
for f in sorted(glob.glob('m*.out')):
 a,b=Path(f).read_text().splitlines()
 m=int(f[1:-4]);r=json.loads(a[7:]);Q=json.loads(zlib.decompress(base64.b64decode(b[8:]),-15))
 assert r['remaining']==len(Q)
 for i,x in enumerate(Q):
  mode='labels-combined.cjs'
  s=subprocess.check_output(['node',mode,str(m)],input=json.dumps(x),text=True)
  u=json.loads(s);assert u['r']==x
  Path(f'retry-{m}-{i}.json').write_text(s)
  print(m,i,all(c for c,t in u['chambers']),u['leafCount'],len(u['labels']),max(t for c,t in u['chambers']),flush=True)
