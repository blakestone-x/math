import hashlib,json,resource,sys,time
from collections import Counter
from functools import lru_cache
from pathlib import Path
started=time.monotonic()
def guard():
 assert time.monotonic()-started<44
 assert resource.getrusage(resource.RUSAGE_SELF).ru_maxrss<=150*1024
@lru_cache(maxsize=6000)
def local(p,e):
 v=1;s=1;h=1
 for k in range(1,e+1):
  v*=p;s+=v;h+=(k+1)*v
 return h,s,(e+1)*v
def pack(v):return (json.dumps(v,separators=(',',':'))+'\n').encode()
data=Path(sys.argv[1]).read_bytes()
assert hashlib.sha256(data).hexdigest()=='07d51969113c621a8c18a76bbedf97542061b60846d3343807d1dff86ddc5ef2'
h2,s2,u2=local(2,36)
seen=set();tot=Counter();allq={}
for line in data.splitlines():
 q,u,e,v,f,lo,hi,rb,pb=map(int,line.split(b','))
 assert [47,q]==sorted((u,v)) and 1<=e<=200 and 1<=f<=700 and 2<=lo<=hi<=500
 assert (q,u,e,f) not in seen
 seen.add((q,u,e,f))
 if q not in allq:allq[q]=dict(columns=0,slots=0,proper=0,direct=0,rayHash=hashlib.sha256())
 S=allq[q];S['columns']+=1;S['slots']+=hi-lo+1
 hu,su,uu=local(u,e); hv,sv,uv=local(v,f)
 H=h2*hu*hv;S0=s2*su*sv;W=2*u2*uu*uv
 for D in range(lo,hi+1):
  d=D-1;gap=D*(W-H)-S0;n=d*H+S0
  assert gap>0 and n>q*gap
  rr,j=divmod(n,gap);r=rr+bool(j)
  assert r>q and (r-1)*gap<n<=r*gap and r.bit_length()<=rb and r.bit_length()*d<=pb
  fac=next((a for a in (2,3,5,7,11) if r%a==0),None)
  if fac:
   assert 1<fac<r
   S['proper']+=1;gate=['proper',fac]
  else:
   hr,sr,ur=local(r,d);a=H*hr+S0*sr-W*ur
   if not a:
    print(json.dumps(dict(potential_zero=[q,u,e,v,f,r,d])),flush=True)
    raise AssertionError('unresolved equality')
   S['direct']+=1;gate=['direct',str(a)]
  S['rayHash'].update(pack([u,e,v,f,D,r,*gate]))
 if len(seen)%256==0:guard()
for q,o in allq.items():
 assert o['slots']==o['proper']+o['direct']
 o['rayHash']=o['rayHash'].hexdigest()
 print(json.dumps(dict(q=q,**o),separators=(',',':')))
 tot.update({k:o[k] for k in ('columns','slots','proper','direct')})
assert len(allq)==22 and len(seen)==15128 and tot['slots']==443781
guard();print(json.dumps(dict(aggregate=dict(tot)),separators=(',',':')))
