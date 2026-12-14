"""Finite diagnostics only. All predicates use integers."""
from itertools import combinations
from math import comb

splits=0
for S in range(257):
    for s in range(S+1):
        z=S-s
        for K in (max(28,52*S+11),max(28,52*S+11)+1):
            R=K-1
            assert R-2>=max(25,52*S+8)
            assert K-z-1>=51*z+10
            assert K-z>S+2 and K-z>3*(s+2)
            assert 15*z+6 < R-2
            assert 15*z+12*s+24<R-2
            assert 45*S+12<4*(R-2)
            M=2*K+2-S
            assert 2*(2*K+1)<3*M
            splits+=1
print('slack tests',splits)

narrow=0
for D in range(3,120):
    for p,q in combinations(range(1,D),2):
        # D^2 times the strict lower bound after multiplying by q.
        a=q*(D-q)*(D+q-2*p)
        assert a>0 and a+(2*p-q)*(D*D-q*q)==2*p*D*(D-q)>0
        narrow+=1
print('opposite boundary guard',narrow)

def d2(p,q):
    return sum((a-b)**2 for a,b in zip(p,q))
def far(z,x,S):
    return max(d2(z,y) for y in S)==d2(z,x)
u,v,x=(0,0),(40,0),(20,20)
T=(u,v,x,(10,-1),(30,-1))
assert not any(far(z,x,T) for z in T)
assert [p for p in T if far((20,-1),p,T)]==[x]
z=(20,-2)
T=(u,v,x,z)
assert far(z,x,T) and not far(x,z,T)
print('virtual-only and nonreciprocal targets OK')

circles=rich=0
for q in range(7,19):
    for holes in range(q):
        if 3*holes>=q: break
        for omit in combinations(range(q),holes):
            X=set(range(q)).difference(omit)
            N=len(X)
            e=[sum((i+j)%q in X for i in X)//(1+(2*j==q))
               for j in range(1,q//2+1)]
            assert min(e)>0 and sum(e)==comb(N,2)
            for eta in (0,1):
                counts=e.copy()
                if eta:
                    if q%6: counts.append(N)
                    else: counts[q//6-1]+=N
                R=sum(m>N+eta for m in counts)
                assert R==int(eta and not q%6)
                assert sum(counts)==comb(N+eta,2)
                S=2*len(counts)+2-N
                assert q-N==S-2-2*int(eta and q%6!=0)+q%2
                circles+=1
                rich+=R
print('dense polygon/center tests',circles,'rich radii',rich)
