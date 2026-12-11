from pathlib import Path
import base64,json,os,re,subprocess,sys,zlib
here=Path(__file__).resolve().parent
m=9 if '--m9' in sys.argv else 8
sector='f1' if m==9 else 'f2'
S=json.loads(Path('m9-receipt.json' if m==9 else 'receipt.json').read_text())
A=json.loads(Path('word-certificates.json').read_text()) if m==8 else []
accelerated='--accelerated' in sys.argv
replay=accelerated or '--pure' in sys.argv
def run(args,**kw):
 return subprocess.check_output(args,text=True,**kw)
def raw(txt):
 a,b=txt.strip().splitlines()
 assert a.startswith('ledger ') and b.startswith('openzip ')
 return json.loads(a[7:]),json.loads(zlib.decompress(base64.b64decode(b[8:]),-15))
if accelerated:
 subprocess.run(['c++','-std=c++17','-O3','-shared','-fPIC','allfast.cpp','-o','allfast.node'],check=True)
if m==8 and (accelerated or '--gram' in sys.argv):
 subprocess.run(['c++','-std=c++17','-O3','gram-pivot.cpp','-o','gram-pivot'],check=True)
 got=run([sys.executable,'gram-sign.py','word-certificates.json','./gram-pivot'])
 assert got==Path('gram-replay.txt').read_text()
if '--independent-input' in sys.argv:
 assert run([sys.executable,'input.py',str(m)])==Path(f'm{m}-input.out').read_text()
if m==8:
 O=run([sys.executable,'octagon-final.py'])
 assert O==Path('octagon-replay.txt').read_text()
 assert {r['word'] for r in A if r['kind']=='octagon'}==set(re.findall(r'(?m)^(\d{45}) ',O))
C=[];N=[];J=[]
for j in range(4):
 a,b=raw(S['raw'][str(j)]);assert (a['K'],a['J'])==(4,j)
 N.append(a['stats'][sector]);J.append(a['h'][sector])
 assert len(b)==a['remaining']==len(S['retry'][str(j)])==a['h'][sector][0]-a['h'][sector][1]
 if replay:
  L=run(['node','fast.cjs' if accelerated else 'rank.cjs','4',str(j),str(m)],env={**os.environ,'SECTOR':sector})
  assert raw(L)==(a,b)
 for r,d in zip(b,S['retry'][str(j)]):
  assert r==d['r'] and all(c[0] for c in d['chambers'])
  if replay:
   v=json.loads(run(['node','labels-combined.cjs' if accelerated else 'labels-pure.cjs',str(m)],input=json.dumps(r)))
   assert all(v[k]==d[k] for k in ('r','chambers','leafCount','labels'))
  C.append(d)
assert list(map(sum,zip(*N)))==S['stats']
assert [*map(sum,list(zip(*J))[:3]),max(v[3] for v in J)]==S['terminal']
W={''.join(map(str,w)) for d in C for w in d['labels']}
assert W=={d['word'] for d in A}
assert [len(C),sum(n for d in C for _,n in d['chambers']),max(n for d in C for _,n in d['chambers']),sum(r['leafCount'] for r in C),len(W)]==S['retryTotals']
assert S['stats'][1:3]==([39,2820] if m==8 else [36,2124])
print(f'Verified h10 m{m} {sector}:',S['stats'][1:3],S['terminal'],S['retryTotals'])
