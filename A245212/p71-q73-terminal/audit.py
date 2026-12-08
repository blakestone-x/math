from hashlib import sha256
from pathlib import Path
from functools import lru_cache
import json
T=2**37;G=36*T+1;J=T-1;A=37
def digest(b):return sha256(b).hexdigest()
def compact(obj):return json.dumps(obj,separators=(',',':'))
def load(name,expected):
 data=Path(name).read_bytes()
 assert digest(data)==expected,(name,'digest')
 return json.loads(data)
bounds=load('bounds.ndjson','1000943453fb835e90d68a4c89e36c5a1abebd6cb1b74ffa97b379c7bee3dcc2')['rows']
plan=load('remainder-plan.json','df552ee516b489d401a10d3e969787fbc21e04a9f50de5160b726ebbac30ced7')
@lru_cache(None)
def local(q,e):
 powers=[q**j for j in range(e+1)]
 return sum((j+1)*a for j,a in enumerate(powers)),sum(powers),(e+1)*powers[-1]
def second_bound(v,f,M):
 L=2*M*(f+1); j=0
 while v**j<L:j+=1
 return f+2+j
small=[p for p in range(2,74) if all(p%d for d in range(2,int(p**.5)+1))]
def candidate(row):
 a,b,v=row['u'],row['e'],row['v']
 h,s,u=local(a,b); H=G*h;S=J*s;W=A*T*u
 k=0;c=0;acc={};frozen=sha256()
 for f in range(row['minF'],row['F']+1):
  low=max(2,-(-row['par']//(f+1)))
  high=second_bound(v,f,H+S) if row['sign']>0 else row['Dcap'] if f<row['k'] else row['k']
  if low>high:continue
  c+=1;hv,sv,uv=local(v,f); hp,sp,wp=H*hv,S*sv,W*uv
  for D in range(low,high+1):
   k+=1;d=D-1;g=D*(wp-hp)-sp;N=d*hp+sp;r=Z=theta=direct=scaled=0
   if g<=0: gate='nonpositiveGap'
   else:
    r=-(-N//g)
    if r<79:gate='lastBelow79'
    elif row['R'] and r>row['R']:gate='lastAboveCap'
    else:
     assert r.bit_length()<=row['peakRbits'] and r.bit_length()*d<=row['peakPowerBits']
     if any(r%p==0 for p in small):gate='smallComposite'
     else:
      w=r-1;Z=w*sp-hp;theta=wp*w-r*hp
      if Z and Z%(r**d):gate='failedLastPowerDivisibility'
      else:
       hr,sr,ur=local(r,d)
       direct=hp*hr+sp*sr-wp*ur
       scaled=(r**(d+1)-1)*Z-w*D*(r**d)*theta
       assert scaled==w*w*direct and direct!=0, (a,b,v,f,r,d,direct,scaled)
       gate='nonzeroSignedResidual'
   acc[gate]=acc.get(gate,0)+1
   frozen.update((compact([str(n) for n in [f,d,g,N,r,Z,theta]]+[gate,str(direct),str(scaled)])+'\n').encode())
 assert (k,c)==(row['slots'],row['columns'])
 return dict(u=a,e=b,slots=k,columns=c,tally=acc,digest=frozen.hexdigest())
seen=set();total=0
for j,(lo,hi,quota,n,pin) in enumerate(plan,1):
 rows=[r for r in bounds[lo:hi] if (r['u'],r['e']) not in [(73,8),(73,47)]]
 assert len(rows)==n and sum(r['slots'] for r in rows)==quota
 assert digest(''.join(compact(r)+'\n' for r in rows).encode())==pin
 expected=json.loads(Path(f'independent-batches/{j}.ndjson').read_text())['receipts']
 assert len(expected)==n
 for row,want in zip(rows,expected):
  assert (row['u'],row['e']) not in seen
  seen.add((row['u'],row['e'])); got=candidate(row); assert got==want,(j,row,want,got)
  total+=got['slots']
for row,want in zip((next(r for r in bounds if (r['u'],r['e'])==(73,e)) for e in (8,47)),map(json.loads,Path('replay.ndjson').read_text().splitlines())):
 assert (row['u'],row['e']) not in seen;seen.add((row['u'],row['e']))
 got=candidate(row);assert got['tally']==want['tally'] and got['digest']==want['digest'] and got['slots']==want['slots']
 total+=got['slots']
assert len(seen)==94 and total==333601
print('Independent Python per-prefix replay: 94 prefixes, 333601 prospective slots; all 94 ray digests agree.')
