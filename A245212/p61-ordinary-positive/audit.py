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
@lru_cache(None)
def local(q,e):
 powers=[q**j for j in range(e+1)]
 return sum((j+1)*a for j,a in enumerate(powers)),sum(powers),(e+1)*powers[-1]
def second_bound(v,f,M):
 L=2*M*(f+1); j=0
 while v**j<L:j+=1
 return f+2+j
small=[p for p in range(2,89) if all(p%d for d in range(2,int(p**.5)+1))]
def candidate(row,rmin):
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
    if r<rmin:gate='lastBelowOrder'
    elif row['R'] and r>row['R']:gate='lastAboveCap'
    else:
     assert r.bit_length()<=row['peakRbits'] and r.bit_length()*d<=row['peakPowerBits']
     if any(r%p==0 for p in small if p<rmin):gate='smallComposite'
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

total=0
for q,rmin,pin in [(67, 71, '98b1cfb185785b915b17f24268429a0f44fe448857f8c82876543c86532d4049'), (71, 73, 'adc0c857fb6f276de612bc5634467400e714799e8437299d604cd0fdf5eb22d4'), (73, 79, '512b80d8c3f52246a6ccbe67707cce8fef1d53ca5c80751f5849dc2f967a8d2e'), (79, 83, '2baa5852d630d43f35eff950cc0c6915d064e3ee9c6eb836720161f54e1956c3'), (83, 89, '2b0119c267c4695aebb75b795736bc11fb3b15de95d14c7bb835f2f6c59e6dd0')]:
 bounds=load(f'q{q}-bounds.ndjson',pin)
 receipt=json.loads(Path(f'q{q}-terminal.ndjson').read_text())
 assert receipt['quota']==bounds['totalSlots']
 found=[candidate(row,rmin) for row in bounds['rows']]
 assert found==receipt['receipts']
 total+=receipt['quota']
 print(q,len(found),receipt['quota'],receipt['receiptDigest'])
assert total==95828
print('Independent Python direct-divisor-sum audit matched all 114 prefix ray digests.')
