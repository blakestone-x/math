# Independently check exactly the three authorized p47 pilots only.
import hashlib, json, math, resource, sys, time
assert len(sys.argv)==2 and sys.argv[1] in ('fixed','negative173','ordinary')
branch=sys.argv[1];start=time.monotonic()
def loc(p,e):
    assert 1<=e<20000
    x=1; H=1; S=1
    for a in range(1,e+1): x*=p;S+=x;H+=(a+1)*x
    return H,S,(e+1)*x
h2,s2,u2=loc(2,36);out=[]
if branch!='ordinary':
    assert sys.stdin.buffer.read(1)==b''
    p,q,r,er,lo,hi,lastfloor,zcap,pcap=(47,179,3163,60,273,277,1060,2963,17772) if branch=='fixed' else (47,173,8647,63,319,322,1194,3450,20694)
    assert all(all(z%d for d in range(2,math.isqrt(z)+1)) for z in (p,q,r))
    hr,sr,ur=loc(r,er)
    for cq in range(lo,hi):
        hq,sq,uq=loc(q,cq)
        H,S,W=h2*hr*hq,s2*sr*sq,2*u2*ur*uq
        w=p-1;Z=w*S-H;Theta=W*w-p*H
        assert Z!=0 or Theta!=0
        if Z*Theta<=0:
            out.append(dict(cq=cq,gate='negative or zero sign product'));continue
        B=p*Z//(w*Theta);e=B-1;zb=abs(Z).bit_length()
        assert zb<=zcap
        if B<2 or e<lastfloor:
            out.append(dict(cq=cq,B=B,gate='outside shifted owner'));continue
        exp=min(e,700);y=p**exp
        assert y.bit_length()<=pcap
        if y>abs(Z):
            out.append(dict(cq=cq,B=B,Zbits=zb,partialExponent=exp,partialPowerBits=y.bit_length(),gate='power lower bound'));continue
        assert exp==e
        hp,sp,up=loc(p,e)
        direct=H*hp+S*sp-W*up
        scaled=(p*y-1)*Z-w*B*y*Theta
        assert direct!=0 and scaled==direct*w*w
        out.append(dict(cq=cq,B=B,gate='explicit residual',direct=str(direct),scaled=str(scaled)))
else:
    raw=sys.stdin.buffer.read(100)
    assert hashlib.sha256(raw).hexdigest()=='3494d35cea25c71d2261f9cb6c547ad34cd26e2e5f067b200757017bf76e9a8d'
    u,e,v,f,lo,hi,rb,pb=map(int,raw.strip().split(b','))
    assert (u,e,v,f,lo,hi,rb,pb)==(53,2,47,2,6,6,16,80)
    hu,su,uu=loc(u,e);hv,sv,uv=loc(v,f)
    H,S,W=h2*hu*hv,s2*su*sv,2*u2*uu*uv
    D=lo;g=D*(W-H)-S;N=(D-1)*H+S
    r,rem=divmod(N,g);r+=rem!=0
    assert r>=59 and r.bit_length()<=16 and (r-1)*g<N<=r*g
    hr,sr,ur=loc(r,D-1);Y=ur//D;w=r-1
    direct=H*hr+S*sr-W*ur
    scaled=(r*Y-1)*(w*S-H)-w*D*Y*(w*W-r*H)
    assert Y.bit_length()<=80 and direct!=0 and scaled==w*w*direct
    divisor=next((d for d in range(2,math.isqrt(r)+1) if r%d==0),0)
    assert divisor==0 or 1<divisor<r and r%divisor==0
    out.append(dict(D=D,integerBase=r,properFactor=divisor,direct=str(direct),scaled=str(scaled)))
assert len(out)=={'fixed':4,'negative173':3,'ordinary':1}[branch]
assert time.monotonic()-start<44 and resource.getrusage(resource.RUSAGE_SELF).ru_maxrss<=150*1024
print(json.dumps(dict(branch=branch,proof=out),separators=(',',':')))
