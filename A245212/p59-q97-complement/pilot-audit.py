# Standalone scalar exact audit, only the three explicitly selected pilot packets.
import hashlib, json, math, resource, sys, time
from functools import lru_cache
assert len(sys.argv)==3 and sys.argv[1] in ('1','313','625')
if hasattr(sys,'set_int_max_str_digits'):sys.set_int_max_str_digits(20000)
start=time.monotonic()
selector=int(sys.argv[1])
wanted=json.loads(sys.argv[2])
wanted={tuple(z[:6]):(int(z[6]),int(z[7])) for z in wanted}
seen=set()
raw=sys.stdin.buffer.read(162001)
assert raw and len(raw)<162001
header,blob=raw.split(b'\n',1)
auth=json.loads(header);row,peers=auth['row'],auth['proof']
assert row['selector']==selector and len(blob)==row['bytes']<=160000 and 0<row['slots']<=150000
assert hashlib.sha256(blob).hexdigest()==row['packetDigest']
def H(s):return hashlib.sha256(s).digest()
leaf=json.dumps(row,separators=(',',':')).encode('ascii')+b'\n'
current=H(b'leaf\0'+leaf);k=selector-1;m=625
for p in peers:
    assert m>1
    other=bytes.fromhex(p)
    assert len(other)==32
    if k%2==0 and k+1==m:assert current==other
    current=H(b'node\0'+(current+other if k%2==0 else other+current))
    k//=2;m=(m+1)//2
assert k==0 and m==1 and current.hex()=='5652901040a513d8ac07c69bd8b03a13359a92b705897c175c462d3f32152ed6'
assert len(blob.splitlines())==row['columns'] and row['columns']<=2200 and blob[-1:]==b'\n'
def guard():
    assert time.monotonic()-start<44 and resource.getrusage(resource.RUSAGE_SELF).ru_maxrss<=150*1024
def direct_local(y,e):
    assert 1<=e<20000 and y>=2
    x=1;h=1;s=1
    for t in range(1,e+1):
        x*=y;h+=(t+1)*x;s+=x
    return h,s,(e+1)*x
@lru_cache(maxsize=2300)
def local_fixed(y,e):
    assert 1<=e<20000 and y in (59,97)
    x=y**e;S=(y*x-1)//(y-1);U=(e+1)*x
    return (y*U-S)//(y-1),S,U
H2,S2,U2=direct_local(2,36)
directHash=hashlib.sha256();ownerHash=hashlib.sha256()
tot=basicComposite=checks=extraComposite=0;previous=(0,0)
for rawline in blob.splitlines():
    a=rawline.split(b',');assert a[0]==b'C' and len(a)==11
    u,e,v,f,lo,hi,rb,pb,zc,R=map(int,a[1:])
    assert u==row['first'][0] and ((u==59 and e>=15 and v==97) or (u==97 and v==59 and f>=511))
    assert (e,f)>previous and lo>=2 and hi>=lo and rb<=row['maxRbits'] and pb==rb*(hi-1)<=row['maxPowerBits']
    previous=(e,f);ownerHash.update(b','.join(a[1:9])+b'\n')
    hu,su,uu=local_fixed(u,e);hv,sv,uv=local_fixed(v,f)
    P,Q,W=H2*hu*hv,S2*su*sv,2*U2*uu*uv
    eta=W-P
    assert eta>0 and zc==max(P.bit_length(),rb+Q.bit_length())<=row['maxZBits']
    for D in range(lo,hi+1):
        d=D-1;g=D*eta-Q;n=(D-1)*P+Q
        assert 1<=d<20000 and g>0 and n>100*g and (not R or n<=R*g)
        r,rem=divmod(n,g);r+=rem!=0
        assert r>=101 and (r-1)*g<n<=r*g and r.bit_length()<=rb and r.bit_length()*d<=pb
        tot+=1
        if any(r%l==0 for l in (2,3,5,7,11)):
            basicComposite+=1
            continue
        y=r**d
        S=(r*y-1)//(r-1);U=D*y;Hr=(r*U-S)//(r-1)
        value=P*Hr+Q*S-W*U
        key=(u,e,v,f,r,d)
        if key in wanted:
            h7,s7,u7=direct_local(r,d);h5,s5,u5=direct_local(u,e);h6,s6,u6=direct_local(v,f)
            actual=H2*h5*h6*h7+S2*s5*s6*s7-2*U2*u5*u6*u7
            assert value==actual==wanted[key][0] and wanted[key][1]==actual*(r-1)**2
            seen.add(key)
        checks+=1
        if value==0:
            divisor=next((k for k in range(13,math.isqrt(r)+1,2) if r%k==0),None)
            assert divisor is not None,('exact prime witness',key)
            extraComposite+=1
        directHash.update((','.join(map(str,(*key,value)))+'\n').encode('ascii'))
    guard()
assert tot==row['slots']==basicComposite+checks and ownerHash.hexdigest()==row['ownerDigest'] and seen==set(wanted)
guard()
print(json.dumps(dict(selector=selector,slots=tot,smallProperDivisor=basicComposite,directResiduals=checks,
    exactZeroComposite=extraComposite,primeWitnesses=0,groupedSignedRowsConfirmed=len(seen),
    scalarDirectDigest=directHash.hexdigest(),ownerDigest=ownerHash.hexdigest(),
    actualElapsedMs=round(1000*(time.monotonic()-start)),
    peakRssKiB=resource.getrusage(resource.RUSAGE_SELF).ru_maxrss),separators=(',',':')))
