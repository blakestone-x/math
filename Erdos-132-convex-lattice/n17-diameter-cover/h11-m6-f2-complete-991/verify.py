import pathlib,subprocess,json,zlib,base64,sys,os
root=pathlib.Path(__file__).resolve().parent;os.chdir(root)
for p in ['lens.py','skeleton.py']:subprocess.run([sys.executable,p],check=True)
mode='combined' if '--accelerated' in sys.argv else 'pure'
if mode=='combined':subprocess.run(['c++','-std=c++17','-O3','-shared','-fPIC','allfast.cpp','-o','allfast.node'],check=True)
R=json.load(open('receipt.json'));L=json.load(open('lens-types.json'))
def pending(s):return json.loads(zlib.decompress(base64.b64decode(s.strip().splitlines()[1][8:]),-15))
for key,raw in R['raw'].items():
 filt=key.startswith('filtered');j=int(key[-1]);K=2 if filt else 8
 refs=[r for r in L if r['raw_index']%8 not in (3,4) and r['raw_index']%2==j] if filt else[r for r in L if r['raw_index']%8==j]
 a=json.loads(raw.strip().splitlines()[0][7:]);assert a['K']==K and a['J']==j
 assert a['stats']['f2'][1]==len(refs)
 assert a['stats']['f2'][2]==sum(r['after' if filt else 'before'] for r in refs)
 rr=R['retry'][key];assert pending(raw)==[r['row'] for r in rr]
 assert len(rr)==a['remaining']
 if '--full' in sys.argv:
  driver=('filtered.cjs' if mode=='combined' else 'filtered-pure.cjs') if filt else mode+'.cjs'
  out=subprocess.check_output(['node',driver,str(K),str(j),'6'],env={**os.environ,'SECTOR':'f2'},text=True)
  assert json.loads(out.splitlines()[0][7:])==a and pending(out)==pending(raw)
 for r in rr:
  assert all(q[0] for q in r['chambers']) and not r['labels'] and r['leafCount']==0
  x=json.loads(subprocess.check_output(['node','labels-'+mode+'.cjs','6'],input=json.dumps(r['row']).encode()))
  assert x['chambers']==r['chambers'] and x['labels']==r['labels'] and x['leafCount']==r['leafCount']
 print(key,'verified',a['stats']['f2'][1:3],len(rr),flush=True)
assert len(L)==185 and len([r for r in L if r['raw_index']%8 in (3,4)])==28
assert len([r for r in L if r['raw_index']%8 not in (3,4) and not r['C']])==136
assert len([r for r in L if r['raw_index']%8 not in (3,4) and r['C']])==21
print('ENTIRE h11,m6,f2 CLOSED')
