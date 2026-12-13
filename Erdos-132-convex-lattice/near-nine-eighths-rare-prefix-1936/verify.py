#!/usr/bin/env python3
"""Integer and rational probes for the rare-prefix argument. Python 3.9+.

The local angles are exact independent test fixtures, not an assertion
that rational-cosine examples extend around an entire odd polygon.
The mask tests use true odd-cycle indexing and are combinatorial.
"""
from fractions import Fraction as F
from itertools import combinations
from math import isqrt


def profiles():
    # omega=2 arctan(1/k), k=H^4. Bracket lambda and
    # U_h=sin(h omega)/sin(omega) at integer scale S.
    count=0
    for H in (6,10,16,32,64,128,256,512):
        k=H**4
        c=F(k*k-1,k*k+1)
        D=1/(2*c-1)
        p=D*D-1
        R2=D*D/(2+2*c)
        S=10**(H+90)
        w=c*c+1/R2-1
        q=isqrt((S*S*w.numerator)//w.denominator)
        l=F(q,S)-c
        r=F(q+1,S)-c
        assert 0<l<=r<1
        assert R2*(1+l*l+2*c*l)<=1<=R2*(1+r*r+2*c*r)
        lo=[0,S]
        hi=[0,S]
        a,b=2*c.numerator,c.denominator
        for h in range(1,H+1):
            lo.append((a*lo[h])//b-hi[h-1])
            hi.append((a*hi[h]+b-1)//b-lo[h-1])
            assert 0<lo[-1]<=hi[-1]<=S*(h+1)
        values={}
        for h in range(H+1):
            z0=F(lo[h]*lo[h+1],S*S)/(2*c)
            z1=F(hi[h]*hi[h+1],S*S)/(2*c)
            assert 0<=z0<=z1<1/p
            u=h*(h+1)//2
            values["A",h]=(z0-1,z1-1,u-1)
            # B increases in Z and decreases in lambda, as Z-1<1/p.
            values["B",h]=(r*r*(z0-1)+(1-r*r)/p,l*l*(z1-1)+(1-l*l)/p,u+1)
            values["T",h]=(l*z0,r*z1,u)
        for key,(x,y,n) in values.items():
            assert n-F(1,8)<x<=y<n+F(1,8)
            # The only common value is the unit contact.
            if key in (("A",1),("T",0)): assert x<=0<=y
            count+=1
        assert values["T",1][1]<values["B",0][0]
        assert values["B",1][1]<values["A",2][0]
        t=F(4,k*k)
        for key,m in ((("B",1),5),(("A",2),4)):
            x,y,_=values[key]
            assert 2-m*t-50*t*t<x<=y<2-m*t+50*t*t
        ordered=sorted((x,y,key) for key,(x,y,n) in values.items()
                       if key!=("T",0))
        for prev,nxt in zip(ordered,ordered[1:]):
            assert prev[1]<nxt[0]
    return count


def triangular():
    blocks={}
    for h in range(20001):
        q=h*(h+1)//2
        for k,i in zip("ATB",(-1,0,1)):
            blocks.setdefault(q+i,[]).append((k,h))
    assert {u:v for u,v in blocks.items() if len(v)>1}=={
        0:[("T",0),("A",1)],1:[("B",0),("T",1)],2:[("B",1),("A",2)]}
    return sum(map(len,blocks.values()))


def masks():
    tests=0
    for k in (23,31,43):
        A=set(range(k))
        for j in range(3,(k-3)//4+1):
            # Regular odd rings, deleting the matched copy on 0,1,2 rays.
            # More general A/B and U exceptions are handled by the proof.
            ring={}
            for h in range(j):
                d=2*h+1
                edges={tuple(sorted((i,(i+d)%k))) for i in A}
                assert len(edges)==k and d<k/2
                mixed={(x,y) for i,t in edges for x,y in ((i,t),(t,i))}
                assert len(mixed)==2*k
                ring[h]=(edges,mixed)
            for b in range(3):
                for bad in combinations(range(k),b):
                    B=A-set(bad)
                    good=A-{(x+i)%k for x in bad for i in range(-2*j-2,2*j+3)}
                    assert len(A-good)<=(4*j+5)*b and good<=B
                    for edges,mixed in ring.values():
                        # a: active, bb: matched, ab: oriented mixed;
                        # count all actual edges and the induced good ones.
                        aa=edges
                        bb={(i,t) for i,t in edges if i in B and t in B}
                        ab={(i,t) for i,t in mixed if t in B}
                        for E,v in ((aa,1),(bb,1),(ab,2)):
                            core={(i,t) for i,t in E if i in good and t in good}
                            assert len(core)<=v*len(good)<=len(E)
                            assert len(E)-len(core)<=2*v*len(A-good)
                            tests+=1
    return tests


if __name__=="__main__":
    if not __debug__: raise RuntimeError("assertions required")
    print("bracketed deficits through h=512:",profiles())
    print("integer proxies / three possible overlaps:",triangular())
    print("odd-cycle masked multiplicity tests:",masks())
    print("Finite exact diagnostics: PASS")
