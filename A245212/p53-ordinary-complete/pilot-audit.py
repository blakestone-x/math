# Independent arithmetic audit of the two authorized p53 pilots only.
import hashlib, json, resource, sys, time
assert len(sys.argv)==2 and sys.argv[1] in ('fixed','ordinary')
start=time.monotonic()
def loc(base,e):
    assert 1<=e<20000
    y=1; h=1; s=1
    for i in range(1,e+1):
        y*=base;s+=y;h+=(i+1)*y
    return h,s,(e+1)*y
h2,s2,u2=loc(2,36)
out=[]
if sys.argv[1]=='fixed':
    assert not sys.stdin.buffer.read(1)
    p,q,r=53,131,1361
    hr,sr,ur=loc(r,56)
    for c in range(224,228):
        hq,sq,uq=loc(q,c)
        X=h2*hr*hq; Y=s2*sr*sq; W=2*u2*ur*uq
        w=p-1
        Z=w*Y-X;T=W*w-p*X
        assert Z*T>0 and Z!=0 and T!=0
        D=(p*Z)//(w*T)
        assert D>=563 and D-1>0
        e=D-1; reduced=min(e,500)
        low=p**reduced
        assert low>abs(Z) and low.bit_length()<14730
        out.append([c,D,abs(Z).bit_length(),reduced,low.bit_length(),'power lower bound'])
else:
    b=sys.stdin.buffer.read(100)
    assert hashlib.sha256(b).hexdigest()=='2bac7ffbb4758a7ef2f7b08b07657a67d3bde65a925a9e3025f3a2b707543942'
    u,e,v,f,lo,hi,rb,pb=map(int,b.strip().split(b','))
    assert (u,e,v,f,lo,hi)==(67,4,53,4,6,8)
    hu,su,uu=loc(u,e);hv,sv,uv=loc(v,f)
    H,S,W=h2*hu*hv,s2*su*sv,2*u2*uu*uv
    for D in range(lo,hi+1):
        n=(D-1)*H+S;g=D*(W-H)-S
        d,rem=divmod(n,g);r=d+(rem!=0)
        assert r>=71 and (r-1)*g<n<=r*g and r.bit_length()<=rb
        a,s,un=loc(r,D-1);Y=un//D;w=r-1
        residual=H*a+S*s-W*un
        scaled=(r*Y-1)*(w*S-H)-w*D*Y*(w*W-r*H)
        assert Y.bit_length()<=pb and scaled==w*w*residual and residual!=0
        out.append([D,r,str(residual),str(scaled)])
assert time.monotonic()-start<44 and resource.getrusage(resource.RUSAGE_SELF).ru_maxrss<=150*1024
print(json.dumps({'scope':sys.argv[1],'rows':out},separators=(',',':')))
