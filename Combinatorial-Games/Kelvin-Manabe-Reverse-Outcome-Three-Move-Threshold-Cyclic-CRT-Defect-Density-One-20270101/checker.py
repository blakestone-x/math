from itertools import product
from math import gcd, prod

def mex(xs):
    xs=set(xs); return next(v for v in range(len(xs)+1) if v not in xs)
def certify(S,prefix,period,inert_residues):
    q,p=len(prefix),len(period)
    G=lambda n: int(prefix[n]) if n<q else int(period[(n-q)%p])
    U=lambda n: int(period[(n-q)%p])
    for n in range(q+max(S)+p):
        assert G(n)==mex(G(n-s) for s in S if s<=n)
    assert G(q-1)!=U(q-1)
    assert all(any(U(i)!=U(i+d) for i in range(p)) for d in range(1,p))
    H=[i for i in range(p) if U(i)!=0 and all(U(i+s)!=0 for s in S)]
    assert H==[0]
    for s in inert_residues:
        assert all(G(i)!=U(i+s) for i in range(q+p))
        assert U(s)!=0
    return q,p,H

base=[((1,2,6,11),'012','012301201234',(1,2,6,11)),
      ((2,3,6,13),'001120312001123340214','0213001122330213',(3,13))]
for S,pre,per,rs in base: print('natural',S,certify(S,pre,per,rs),'inert',rs)
# All finite circles 2..11, up to rotation (every nonempty kernel has a translate containing 0).
checked=valid=0
for p in range(2,12):
    M=(1<<p)-1
    def rot(x,j): return ((x<<j)|(x>>(p-j)))&M
    for P in range(1,M+1,2):
        a=[s for s in range(1,p) if P&rot(P,s)==0]
        for B in range(1,1<<len(a)):
            checked+=1
            plus=minus=0
            for j,s in enumerate(a):
                if B>>j&1: plus|=rot(P,s); minus|=rot(P,p-s)
            if plus==M^P:
                valid+=1; assert minus==plus
print('small-circle min 12',checked,valid)
# Explicit arithmetic family.
def fixture(k):
    p=4*k-1; P={0,1,*range(3,k),k+2}; S={k,2*k-2,2*k-1,3*k-1}; H={3*k+1}
    assert {(x+s)%p for x in P for s in S}==set(range(p))-P
    assert {(x-s)%p for x in P for s in S}==set(range(p))-P-H
    return p,P,S,H
for k in range(5,201): fixture(k)
print('arithmetic family',196,'fixtures')
# CRT two and three factors; exact circular sets and seeded outcome recurrence.
for ks in [(5,6),(5,6,8)]:
    fs=[fixture(k) for k in ks]; mods=[x[0] for x in fs]; N=prod(mods)
    Q=[s for s in range(N) if all(s%p in P for p,P,S,H in fs)]
    S=[s for s in range(1,N) if all(s%p==0 or s%p in U for p,P,U,H in fs)]
    assert len(S)==5**len(fs)-1
    plus={(x+s)%N for x in Q for s in S};minus={(x-s)%N for x in Q for s in S}
    H=set(range(N))-set(Q)-minus
    assert plus==set(range(N))-set(Q)
    assert len(H)==N-prod(p-1 for p in mods)
    # seed is explicit outcome; mex's zero property equivalent to no previous zero
    q=set(Q); state={n:int(n%N not in q) for n in range(-max(S),0)}
    for n in range(N):
        state[n]=mex(state[n-s] for s in S)
        assert (state[n]==0)==(n%N in q)
    print('CRT',mods,'period',N,'moves',len(S),'P',len(Q),'H',len(H))
print('PASS')
