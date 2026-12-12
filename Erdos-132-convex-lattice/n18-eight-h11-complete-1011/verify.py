import json,sys,subprocess,zlib,base64,hashlib,os
from pathlib import Path
from collections import Counter,defaultdict
from itertools import combinations
from fractions import Fraction
from c9gaps import determinant

def unpack():
 for f,v in json.loads(Path('packed.json').read_text()).items():
  raw=zlib.decompress(base64.b64decode(''.join(Path(p).read_text().strip()for p in v['parts']),validate=True))
  assert hashlib.sha256(raw).hexdigest()==v['sha256']
  Path(f).write_bytes(raw)
unpack()
R=json.loads(Path('retries.json').read_text());tot=[0]*6
N=11;E=list(combinations(range(N),2));I={e:i for i,e in enumerate(E)};E9=list(combinations(range(9),2))
lookup={tuple(w):int(k) for k,w in json.loads(Path('c9-lookup.json').read_text()).items()}
def canon(w,n,E,I):
 d={v:i+1 for i,v in enumerate(sorted(set(w)))}
 return min(tuple(d[w[I[tuple(sorted(((z+s*a)%n,(z+s*b)%n)))]]]for a,b in E)for z in range(n)for s in (-1,1))
def cycles(U):
 e=set(tuple(x)for x in U);counts=Counter(v for q in e for v in q)
 while (ones:=[v for v in counts if counts[v]==1]):
  q=next(x for x in e if ones[0] in x);e.remove(q)
  for v in q:counts[v]-=1
 if not e:return 0,[]
 T=sorted({v for q in e for v in q});assert len(T)==len(e) and all(counts[v]==2 for v in T)
 return len(T),T
new={};full=0;cwords=Counter();crows=Counter();cmtypes=Counter();last=[]
env=dict(os.environ);env.pop('SECTOR',None);env.pop('BUDGET',None)
native='--native' in sys.argv;pure='--pure' in sys.argv
assert not(native and pure)
if native:subprocess.run(['c++','-std=c++17','-O3','-shared','-fPIC','allfast.cpp','-o','allfast.node'],check=True)
for m in range(5,12):
 path=Path(f'm{m}.out');a,b=path.read_text().splitlines();j=json.loads(a[7:])
 if native or pure:
  assert subprocess.check_output(['node','combined.cjs' if native else 'pure.cjs','1','0',str(m)],text=True,env=env)==path.read_text()
 Q=json.loads(zlib.decompress(base64.b64decode(b[8:]),-15));assert len(Q)==j['remaining'] and (j['K'],j['J'])==(1,0)
 S=[sum(v[i]for k,v in j['stats'].items())for i in (1,2,3)]+[0,0,0]
 for i,r in enumerate(Q):
  f=f'retry-{m}-{i}.json';out=R.pop(f);assert out['r']==r and len(out['chambers'])==10 and all(c for c,t in out['chambers'])
  k,T=cycles(r['U']);crows[k]+=1
  if native or pure:
   ans=subprocess.check_output(['node','labels-combined.cjs' if native else 'labels-pure.cjs',str(m)],text=True,input=json.dumps(r),env=env)
   assert json.loads(ans)==out,(m,i)
  S[3]+=1;S[4]+=sum(t for c,t in out['chambers']);S[5]+=len(out['labels'])
  for w in out['labels']:
   assert len(w)==len(E)
   cwords[k]+=1
   if k==11:continue # global C11 theorem in batch 1006
   if k==9:
    u=[w[I[T[i],T[j]]]for i,j in E9]
    if all(len({r for (i,j),r in zip(E9,u)if min(j-i,9+i-j)==t})==1 for t in (1,2,3,4)):
     cmtypes['regular']+=1
    else:
     label=lookup[canon(u,9,E9,{e:i for i,e in enumerate(E9)})];cmtypes[label]+=1
     if label==134:
      assert f=='retry-9-23.json';last.append(w)
    continue
   assert k==0,(m,i,k)
   Z=[]
   for a,b,c,d in combinations(range(N),4):
    if w[I[a,c]]==w[I[b,d]] and(w[I[a,b]]==w[I[c,d]] or w[I[a,d]]==w[I[b,c]]):
     H={a,b,c,d};g=0
     while g<len(Z):
      if len(H&Z[g])>=3:H|=Z.pop(g);g=0
      else:g+=1
     Z.append(H)
   if set(range(N)) in Z:full+=1
   else:new.setdefault(canon(w,N,E,I),[]).append(f)
 print(m,*S,flush=True);tot=[a+b for a,b in zip(tot,S)]
assert not R and len(new)==21 and sum(map(len,new.values()))==22 and full==569
assert crows=={0:233,9:30,11:1} and cwords=={0:591,9:35,11:20}
assert cmtypes=={'regular':24,133:7,204:2,134:2}
assert len(last)==2
print('TOTAL',*tot,flush=True)
print('Cycle rows',sorted(crows.items()),'words',sorted(cwords.items()),flush=True)
print('Forest fully cocircular',full,'noncircle occurrences',sum(map(len,new.values())),'classes',len(new),flush=True)
print('C9',dict(cmtypes),flush=True)
Path('forest-open.json').write_text(json.dumps([{'word':w,'sources':p}for w,p in sorted(new.items())]))
Path('h11-final-two.json').write_text(json.dumps(last))
assert subprocess.check_output([sys.executable,'verify-cm.py'],text=True)==Path('verify-cm.out').read_text()
seen=set()
for row in json.loads(Path('c9-cm.json').read_text()):
 w=next(w for w,i in lookup.items()if i==row['index']);p=defaultdict(Fraction);seen.add(row['index'])
 for desc,f in row['proof']:
  Q,j=desc if row['degree']==4 else (desc,None)
  for m,x in determinant(w,Q).items():
   if j is not None:m=tuple(sorted(m+(j,)))
   p[m]+=Fraction(f)*x
 assert p and min(p.values())>=0 and max(p.values())>0
assert seen=={133,204}
subprocess.run([sys.executable,'ideal.py'],check=True)
print('PASS all h11 eight-distance words accounted for by exact certificates and pinned saturation/geometry',flush=True)
