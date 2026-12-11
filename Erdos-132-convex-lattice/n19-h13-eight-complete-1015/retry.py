from pathlib import Path
import base64,zlib,subprocess,sys,json
m=int(sys.argv[1]);mode=sys.argv[2]
fn=Path(f'm{m}.out') if mode=='native' else Path(f'm{m}.pure.out')
a,b=fn.read_text().splitlines();r=json.loads(a[7:]);Q=json.loads(zlib.decompress(base64.b64decode(b[8:]),-15))
assert r['remaining']==len(Q)
answers=[]
for i,x in enumerate(Q):
 s=subprocess.check_output(['node','labels-combined.cjs' if mode=='native' else 'labels-pure.cjs',str(m)],input=json.dumps(x),text=True)
 u=json.loads(s);assert u['r']==x and all(c for c,t in u['chambers'])
 answers.append(u)
 print(m,i,u['leafCount'],len(u['labels']),sum(t for c,t in u['chambers']),flush=True)
Path(f'retries-{m}-{mode}.json').write_text(json.dumps(answers,separators=(',',':'))+'\n')
