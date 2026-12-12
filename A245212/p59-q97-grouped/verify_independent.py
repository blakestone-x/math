# Independent scalar direct-divisor audit of e2..14 only, from authenticated bounds.
import functools, hashlib, json, math, resource, sys, time
from itertools import accumulate
start=time.monotonic()
plans=[[2,5,110,1698,9,234,"272d950f6313b5a8c2bb92bc6428ec4490cceedd02a8796b684ae3db22039241"],[6,9,156,3034,10,320,"db6a42e7b02f75de5b46a0ecf30b452f5ced8372367cc6f18fd345ac7c02ff6c"],[10,14,257,6101,10,360,"34fa9381267f0ab3ec5b23beeefe0307a4eeccafc508a166e7092be784726cb7"]]
assert len(sys.argv)==2 and sys.argv[1] in '123' and len(sys.argv[1])==1
i=int(sys.argv[1]); elo,ehi,ncol,nslot,maxrb,maxpb,pin=plans[i-1]
data=sys.stdin.buffer.read(12000)
assert len(data)<12000 and data[-1:]==b'\n' and hashlib.sha256(data).hexdigest()==pin
def guard():
    assert time.monotonic()-start<44 and resource.getrusage(resource.RUSAGE_SELF).ru_maxrss<=150*1024
@functools.lru_cache(maxsize=2048)
def local(base, exp):
    assert base>1 and 0<=exp<20000
    powers=list(accumulate([1]+[base]*exp,lambda a,b:a*b))
    return sum(i*p for i,p in enumerate(powers,1)),sum(powers),(exp+1)*powers[-1]
@functools.lru_cache(maxsize=1024)
def prime(r):
    return all(r%j for j in range(2,math.isqrt(r)+1))
G,J,W0=local(2,36);W0*=2
counts=[0,0,0];prev=(0,0)
direct_hash=hashlib.sha256()
distinct=set()
for line in data.splitlines():
    u,e,v,f,lo,hi,rb,pb=map(int,line.split(b','))
    assert u==59 and v==97 and elo<=e<=ehi and (e,f)>prev and 2<=lo<=hi<20000
    assert rb<=maxrb and pb<=maxpb and pb==rb*(hi-1)
    prev=(e,f)
    h,s,a=local(u,e);k,z,b=local(v,f)
    P,Q,W=G*h*k,J*s*z,W0*a*b
    counts[0]+=1
    for D in range(lo,hi+1):
        divisor=D*(W-P)-Q
        dividend=(D-1)*P+Q
        assert divisor>0 and dividend>100*divisor
        r,rem=divmod(dividend,divisor);r+=rem!=0
        assert r>=101 and r.bit_length()<=rb and r.bit_length()*(D-1)<=pb
        assert (r-1)*divisor<dividend<=r*divisor
        counts[1]+=1
        if not prime(r):
            continue
        counts[2]+=1;distinct.add(r)
        h,s,a=local(r,D-1)
        test=P*h+Q*s-W*a
        assert test!=0,(u,e,v,f,r,D-1)
        direct_hash.update(f'{u},{e},{v},{f},{r},{D-1},{test}\n'.encode())
    guard()
assert counts[:2]==[ncol,nslot]
print(json.dumps(dict(selector=i,columns=counts[0],slots=counts[1],primeDirectChecks=counts[2],distinctPrimeBases=len(distinct),zero=0,
   ownerDigest=pin,signedDirectDigest=direct_hash.hexdigest()),separators=(',',':')))
