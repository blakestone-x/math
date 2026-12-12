import json,hashlib,subprocess,sys,os,zlib,base64
from pathlib import Path
S={};src=Path('input.py').read_text().split('if __name__')[0]
k='if not q:return int(all(v<=selected for e,v in needs.items() if e in selected))';assert k in src
exec(src.replace(k,'if not q:\n   if all(v<=selected for e,v in needs.items() if e in selected):STORE.append(sorted(selected))\n   return 1'),S)
P=[];manifest=[]
for i,U in enumerate(S['solve'](4)):
 A={v for e in U for v in e};assert len(A)==8
 Z=set(range(15))-A;assert len(Z)==7
 C={e for e in S['combinations'](sorted(Z),2) if all(S['allowed'](e,f) for f in U)}
 assert S['profilecaps'](U)==4
 S['STORE']=[];S['masks'](U,14);W=S['STORE'];F=[w for w in W if C&set(w)]
 packed=json.loads(json.dumps(sorted(F)));h=hashlib.sha256(json.dumps(packed,separators=(',',':')).encode()).hexdigest()
 manifest.append({'i':i,'U':list(map(list,U)),'before':len(W),'after':len(F),'hash':h});P.append((i,U,F))
assert manifest==json.loads(Path('census.json').read_text())
assert len(P)==20 and sum(r['before'] for r in manifest)==112319 and sum(r['after'] for r in manifest)==37223
js=Path('pure.cjs').read_text().split('const K=Number')[0]+"const out=[];for(const r of types().rows){if(r.cyclic||r.k!==4)continue;const z=hull14(r);out.push([r.U,z.ds.map(b=>z.q.filter((e,i)=>b>>i&1))]);}console.log(JSON.stringify(out));"
J=json.loads(subprocess.check_output(['node','-e',js,'4'],text=True));assert len(J)==20
seen=set()
for U,W in J:
 match=[]
 for idx,V,F in P:
  V=set(V)
  for s in (1,-1):
   for a in range(15):
    T=lambda e:tuple(sorted(((a+s*e[0])%15,(a+s*e[1])%15)))
    if {T(e) for e in U}==V:match.append((idx,{tuple(sorted(map(T,w))) for w in W},{tuple(w) for w in F}))
 assert match and len({i for i,_,_ in match})==1 and all(a==b for _,a,b in match)
 i=match[0][0];assert i not in seen;seen.add(i)
assert seen==set(range(20))
acc='--accelerated' in sys.argv
if acc:subprocess.run(['c++','-std=c++17','-O3','-shared','-fPIC','allfast.cpp','-o','allfast.node'],check=True)
for j,(marks,nodes) in enumerate(zip([7849,8150,8366,12858],[50,50,54,62])):
 out=subprocess.check_output(['node','combined.cjs' if acc else 'pure.cjs','4',str(j),'4'],env={**os.environ,'SECTOR':'f4'},text=True)
 assert out==Path(f'f4-{j}.out').read_text()
 a,b=out.strip().splitlines();a=json.loads(a[7:]);b=json.loads(zlib.decompress(base64.b64decode(b[8:]),-15))
 assert a=={'J':j,'K':4,'stats':{'f4':[5,5,marks,nodes,0,0,0,0]},'h':{},'remaining':0} and b==[]
print('PASS h15,m4:20 types;112319 initial masks;37223 independently crosschecked retained masks;216 grouped visits;zero terminal calls or unresolved rows.')
