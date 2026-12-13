"""Independent finite displays of the construction, using exact angular indices.
Run: python3 verify.py. No external imports. These checks are not needed
for unrestricted odd H and arbitrary f in the proof.
"""
from fractions import Fraction as F
from itertools import combinations
from math import factorial,isqrt

def pi_interval():
    # Machin's identity and alternating arctangent bounds
    def at(x):
        v=[(-1)**k*F(1,(2*k+1)*x**(2*k+1)) for k in range(12)]
        return sum(v),sum(v[:-1])
    a,b=at(5);c,d=at(239)
    return 16*a-4*d,16*b-4*c

def guards(H):
    p,q=pi_interval()
    def co(t):
        def f(u,n):
            return sum((-1)**k*u**(2*k)/factorial(2*k) for k in range(n))
        assert 0<t*q/(2*H)<F(3,2)
        return f(t*q/(2*H),10), f(t*p/(2*H),9)
    c,C=co(3); lo,hi=2*c,2*C
    def rad(t):
        b,B=co(t)
        u=hi**2-1+B**2
        N=10**15
        return F(1+isqrt((u.numerator*N*N)//u.denominator),N)-b
    assert 2*rad(4)<lo and rad(2)+rad(5)<lo

def check(H):
    guards(H)
    words=triples=pairs=prefixes=triple_pairs=0
    # Cyclic bit words anchored on a 0->1 (retained->hole) transition.
    # No rotational quotient is needed.
    for bits in range(1,1<<(H-1),2):
        bad=lambda a:(bits>>(a%H))&1
        blocks=[i for i in range(H) if bad(i) and not bad(i-1)]
        centers=[];e=0;ok=True
        for i in blocks:
            j=i
            while bad(j):j+=1
            if j-i>3 or bad(j+1):ok=False;break
            if j-i==3:centers.append((i+1)%H)
            e+=bad(j+2)
        if not ok:continue
        b=len(centers)
        words+=1;triples+=b;triple_pairs+=b*(b-1)//2
        A=[i for i in range(H) if not bad(i)]
        k=H-len(A)
        L0=H-2*k+e
        # Points: (polar angle in units a/2 modulo 4H, type).
        # U: unit, R_b: radius sqrt(L^2-sin^2(b*a/2))-cos(b*a/2).
        t=lambda i:(2*(H-1)*i)%(4*H)
        P=[(t(i),0) for i in A]
        ordered=sorted(x for x,_ in P)
        for x,y in zip(ordered,ordered[1:]+[ordered[:1][0]+4*H]):
            j=(x+y)//2
            if any((j-t(i))%(2*H)==0 for i in centers):continue
            P.append(((j+2*H)%(4*H),(y-x)//2))
        assert len(P)==2*len(A)-2*b
        for i in centers:P.extend([(t(i),0),(t(i+1),2),(t(i-1),2)])
        assert len(P)==2*len(A)+b
        if b:
            for i in centers:
                P.extend([((t(i)+sgn)%(4*H),5) for sgn in (-1,1)])
        else:
            P.extend([((t(A[0])+2*H+sgn)%(4*H),1) for sgn in (-1,1)])
        assert len(P)==len(set(P))
        L=D=0
        for ix,(x,u) in enumerate(P):
            for y,v in P[:ix]:
                pairs+=1
                dist=abs(abs(x-y)-2*H) # angular deviation from opposition
                if u==0 and v==0:
                    assert dist==2 or dist>=6
                    if dist==2:
                        assert ix<len(A)
                        D+=1
                    L+=dist==6
                elif min(u,v)==0:
                    assert dist>=max(u,v)
                    L+=dist==max(u,v)
                elif max(u,v)==5 and min(u,v)>=4:
                    assert dist>6 # both radii <1 and even unit radii give <L
                else:
                    # both ≤W, or one at R_5 and the other ≤r
                    assert max(u,v)<=4 or min(u,v)<=2
            f=ix+1-len(A)
            if f>=0:
                assert D==len(A)-len(blocks)
                assert L==L0+f+min(f,len(A)+b)
                prefixes+=1
    print(H,words,triples,triple_pairs,pairs,prefixes)
print('H words triple_blocks pairs_of_blocks distance_checks prefix_checks')
for H in range(7,22,2):check(H)
