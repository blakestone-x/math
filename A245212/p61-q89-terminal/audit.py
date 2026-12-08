from functools import lru_cache
from pathlib import Path
from hashlib import sha256
import json
T=2**37;G=36*T+1;J=T-1
@lru_cache(None)
def local(p,k):
 a=[p**i for i in range(k+1)]
 return sum((i+1)*x for i,x in enumerate(a)),sum(a),(k+1)*a[-1]
lines=Path('columns.txt').read_bytes().splitlines(keepends=True)
assert sha256(b''.join(lines)).hexdigest()=='1a434ede73feb8d0372bd2b00cd7ef2338af8de8de49ab4c6ee0ff8b067d9fb1'
plan_bytes=Path('plan.json').read_bytes()
assert sha256(plan_bytes).hexdigest()=='2682100d2a5a59ddfb7053278ba8f116efc0817035c3175d0efc3faf3a8b906d'
plan=json.loads(plan_bytes)
sm=[p for p in range(2,97) if all(p%d for d in range(2,int(p**.5)+1))]
acc=0;prev=0
for j,(a,b,quota,want) in enumerate(plan,1):
 assert a==prev;prev=b
 assert sha256(b''.join(lines[a:b])).hexdigest()==want
 X=json.load(open(f'terminal-receipts/{j}.ndjson')); assert X['quota']==quota
 trace=sha256();tall={};signed=[];n=0
 for l in lines[a:b]:
  u,e,v,f,Dlo,Dhi,rb,pb=map(int,l.split(b','))
  hu,su,uu=local(u,e);hv,sv,uv=local(v,f)
  H=G*hu*hv;S=J*su*sv;W=37*T*uu*uv
  for D in range(Dlo,Dhi+1):
   d=D-1;g=D*(W-H)-S;N=d*H+S
   assert g>0 and N>96*g
   r=-(-N//g)
   assert r>=97 and r.bit_length()<=rb and d*r.bit_length()<=pb
   Z=theta=da=db=0
   if any(r%p==0 for p in sm):gate='smallComposite'
   else:
    w=r-1;Z=w*S-H;theta=w*W-r*H
    if Z%r:gate='notDivisibleByBase'
    elif Z%(r**d):gate='notDivisibleByPower'
    else:
     hr,sr,ur=local(r,d);da=H*hr+S*sr-W*ur;db=(r**(d+1)-1)*Z-w*D*r**d*theta
     assert da and db==w*w*da
     signed.append(list(map(str,[u,e,v,f,r,d,da,db])))
     gate='nonzeroDual'
   tall[gate]=tall.get(gate,0)+1
   trace.update((','.join(map(str,[u,e,v,f,D,r,g,N,Z,theta,gate,da,db]))+'\n').encode())
   n+=1
 assert X['counts']==tall and X['signed']==signed and n==quota and trace.hexdigest()==X['rayDigest']
 acc+=n
assert acc==686266 and prev==len(lines)
print('Independent Python direct weighted divisor sums: all 14 exact ray digests, 686266 slots.')
