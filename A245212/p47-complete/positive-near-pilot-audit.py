# Independent scalar direct-sum audit for q163 and q167 selector 1 only.
import hashlib,json,math,resource,sys,time
start=time.monotonic()
assert len(sys.argv)==3 and sys.argv[1] in ('163','167')
q=int(sys.argv[1]); wanted=json.loads(sys.argv[2])
expected={tuple(a[:6]):(int(a[6]),int(a[7])) for a in wanted}
assert len(expected)==len(wanted)
PIN={int(k):v for k,v in {"163":["fd4f28656a5e6fda26746f3222dbc974b669cd8d6361da86bd1c6fe73f73256e",6,11,8,160],"167":["9f923fc8084b3019f816ddfec3db225ccbc945f87826dbe0495ebed17d6348bf",1,127,27,3456]}.items()}
pin,cols,slots,maxrb,maxpb=PIN[q]
raw=sys.stdin.buffer.read(1000)
assert len(raw)<1000 and raw[-1:]==b'\n' and hashlib.sha256(raw).hexdigest()==pin
def local(p,e):
    assert p>=2 and 1<=e<20000
    x=1;H=1;S=1
    for j in range(1,e+1):
        x*=p;H+=(j+1)*x;S+=x
    return H,S,(e+1)*x
H2,S2,U2=local(2,36)
sha=hashlib.sha256()
rows=0;distinct=set();seen=set();zeroComposites=[];smallFactor=0;maxPow=0
for a in raw.splitlines():
    u,e,v,f,lo,hi,rb,pb=map(int,a.split(b','))
    assert (u,e,v)==((47,3,163) if q==163 else (167,161,47))
    assert lo>=2 and lo<=hi and hi<=129 and rb<=maxrb and pb<=maxpb
    hu,su,uu=local(u,e);hv,sv,uv=local(v,f)
    P,Q,W=H2*hu*hv,S2*su*sv,2*U2*uu*uv
    for D in range(lo,hi+1):
        d=D-1;g=D*(W-P)-Q;N=d*P+Q
        assert g>0
        r,rem=divmod(N,g);r+=rem!=0
        assert r>q and r.bit_length()<=rb and (r-1)*g<N<=r*g
        H,S,U=local(r,d);Y=U//D;w=r-1
        maxPow=max(maxPow,Y.bit_length())
        assert Y.bit_length()<=pb
        direct=P*H+Q*S-W*U
        scaled=(r*Y-1)*(w*Q-P)-w*D*Y*(w*W-r*P)
        assert scaled==w*w*direct
        key=(u,e,v,f,r,d)
        if key in expected:
            assert expected[key]==(direct,scaled)
            seen.add(key)
        if direct==0:
            proper=next((z for z in range(2,math.isqrt(r)+1) if r%z==0),None)
            assert proper is not None,('exact prime witness',key)
            zeroComposites.append([key,proper])
        if any(r%z==0 for z in (2,3,5,7,11)):smallFactor+=1
        distinct.add(r);rows+=1
        sha.update((','.join(map(str,(*key,direct,scaled)))+'\n').encode('ascii'))
assert seen==set(expected) and len(raw.splitlines())==cols and rows==slots
assert time.monotonic()-start<44 and resource.getrusage(resource.RUSAGE_SELF).ru_maxrss<=150*1024
print(json.dumps(dict(q=q,columns=cols,slots=slots,uniqueIntegerBases=len(distinct),leastIntegerBase=min(distinct),greatestIntegerBase=max(distinct),
    properSmallFactors=smallFactor,originalAndScaledExactChecks=rows,zeroComposites=zeroComposites,
    confirmedGroupedRows=len(seen),maxActualLastBits=maxPow,signedDirectDigest=sha.hexdigest()),separators=(',',':')))
