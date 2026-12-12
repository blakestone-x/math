"""Adaptive inhomogeneous systems. All 16-bit seeds and c=2 recovered exactly."""
from collections import Counter
from seed import a, p, d, ell, bits, parity, trim, value, roots, M, write_free
C=2
# A 0-prefixed record has 3 equations and no identifying bits, so use
# a public mode: D=3 alone, or D=4 with one selection bit.
families=[[(1,1),(2,0),(4,1),(8,1)],[(3,0),(6,1),(12,0),(8,1)]]
def poly(v):
    return trim([(v>>i)&1 for i in range(p)])
def profile(rec,x):
    piv={}
    for j,(v,b) in enumerate(rec):
        y=value(poly(v),x)
        mask=sum((M[y][1<<k]&1)<<k for k in range(a))
        used=1<<j
        while mask:
            k=mask.bit_length()-1
            if k not in piv:
                piv[k]=mask,used,b
                break
            m,t,c=piv[k]
            mask^=m
            used^=t
            b^=c
        else:
            f=0
            for k,(u,_) in enumerate(rec):
                if used>>k&1:f^=u
            assert f and value(poly(f),x)==0
            return piv,used,poly(f)
    return piv,None,None
def solve(t,piv):
    free=iter(t)
    z=sum(int(next(free))<<k for k in range(a) if k not in piv)
    for k in sorted(piv):
        m,_,c=piv[k]
        z|=(parity(z&m)^c)<<k
    return z
def run(D):
    tests=[f[:D] for f in families[:2**(D-C-1)]]
    images={}
    count=Counter()
    for x in range(256):
        for z in range(256):
            valid=[j for j,rec in enumerate(tests) if all(M[value(poly(v),x)][z]&1==b for v,b in rec)]
            if not valid:continue
            i=valid[z%len(valid)]
            rec=tests[i]
            piv,g,Q=profile(rec,x)
            s=len(piv)
            t=bits(i,D-C-1)
            if g:t+='1'+bits(s,ell)+bits(g^(1<<s),s)+bits(roots(Q).index(x),d)
            else:t+='0'+bits(x,a)
            t+=write_free(z,piv)
            assert len(t)<=2*a-C
            t=t.ljust(2*a-C,'0')
            assert t not in images
            images[t]=x,z
            count[s]+=1
    for t,answer in images.items():
        k=D-C-1
        rec=tests[int(t[:k] or '0',2)]
        if t[k]=='0':
            x=int(t[k+1:k+1+a],2)
            k+=1+a
        else:
            s=int(t[k+1:k+1+ell],2)
            k+=1+ell
            rel=int('1'+t[k:k+s],2)
            k+=s
            v=0
            for j,(u,_) in enumerate(rec):
                if rel>>j&1:v^=u
            x=roots(poly(v))[int(t[k:k+d],2)]
            k+=d
        piv,_,_=profile(rec,x)
        assert (x,solve(t[k:k+a-len(piv)],piv))==answer
    print('D',D,'saving',C,'pairs',len(images),'by first dependency',sorted(count.items()))
    assert D in count and len(count)>1
if __name__=='__main__':
    for D in (3,4):run(D)
