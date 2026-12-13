"""Independent finite coordinate check of 1954, CPython integer arithmetic.
Use two open opposed arcs, not full regular rings, so p and r are rational.
The coordinates x + i*sqrt(R)*y have denominator 2H; 2R_ring = sqrt(1+p).
"""
from itertools import combinations
from collections import Counter

def check(q,k):
    R=4*q*q-1
    W=q**4+R
    H=q*q*(W**(k+1))
    def ray(t,x,y):
        sg=1 if t>=0 else -1
        for _ in range(abs(t)):
            x,y=(q**4-R)*x-sg*2*q*q*R*y,(q**4-R)*y+sg*2*q*q*x
        l=W**(k+1-abs(t))
        return x*l,y*l
    sites={}
    for side in (-1,1):
        for i in range(-k,k+2):
            sites['a',side,i]=ray(i,side*q*q,-side)
        for i in range(-k,k+1):
            sites['b',side,i]=ray(i,side*(q*q-1),0)
    mult=2*q*q
    sites={j:(x*mult,y*mult) for j,(x,y) in sites.items()}
    scale=(2*H*mult)**2
    D2=W*(scale//q**4)
    s2=(q*q-1)**2*(scale//q**4)
    m2=scale//(q*q)
    d2=D2*((2*q*q-5)**2)//(4*q**4)
    assert D2>scale>d2>s2>m2
    hits=0
    n=2*k+1
    for drop in [0,1]:
        c=Counter()
        if drop:
            for name,i in [('a',0),('b',-1),('b',0)]:
                del sites[name,-1,i]
            x,y=sites['a',1,0]
            sites['z',0,0]=(-(x//mult)*(mult-10),-(y//mult)*(mult-10))
        for ((a,l,i),(x,y)),((b,r,j),(v,w)) in combinations(sites.items(),2):
            sq=(x-v)**2+R*(y-w)**2
            assert m2<=sq<=D2
            if sq>=s2:
                assert sq in {s2,d2,scale,D2}
            if sq==s2:
                assert a==b=='b' and i==j and r==-l
            if sq==d2:
                assert drop and a=='a' and b=='z' and i==0 and l==1
            if sq in (s2,d2,scale,D2,m2):
                c[sq]+=1
            hits+=1
        assert c[D2]==n+1-drop
        assert c[scale]==6*n-8*drop
        assert c[s2]==n-2*drop
        assert c[d2]==drop
        assert c[m2]==4*n-4*drop
    return hits

if __name__=='__main__':
    if not __debug__: raise RuntimeError('assertions required')
    qlist=[100,101,1000,10007,10**6,10**12,10**31]
    t=[check(q,k) for q in qlist for k in range(1,9)]
    print('paired opposite arcs / actual insertions / all measured pairs:',len(t),len(t),sum(t))
    print('1954 coordinate census PASS')
