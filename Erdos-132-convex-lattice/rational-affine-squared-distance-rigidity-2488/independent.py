# Independent checks on the rational affine squared-distance lemma.
# No coordinates in Q(sqrt(5)); use prime cyclotomic powers directly.
from math import isqrt

primes=duals=columns=0
for n in range(5,48,2):
    if any(n % f == 0 for f in range(2,isqrt(n)+1)):
        continue
    primes += 1
    d=(n-1)//2
    # Twice real-subfield trace is the trace from Q(zeta_n).
    tr = lambda terms: sum(v*(n-1 if not e%n else -1) for e,v in terms)
    for i in range(1,d+1):
        t=[(i,-1),(-i,-1)]
        assert tr(t)==2
        for j in range(1,d+1):
            L=[(0,2),(j,-1),(-j,-1)]
            assert tr(L)==2*n
            assert tr([(e+f,x*y) for e,x in t for f,y in L])==2*n*int(i==j)
            duals+=1
        # Compute -A_i(e_j-e_0), project, and compare t_i*(zeta^j-1).
        def adj(x,y):
            return int((x-y)%n in (i,n-i))
        assert sum(adj(x,y) for x in range(n) for y in range(n))==2*n
        trC=0
        for j in range(1,n):
            q=[adj(k,0)-adj(k,j) for k in range(n)]
            assert sum(q)==0
            tV=[0]*n
            for e,u in t:
                tV[(e+j)%n]+=u
                tV[e%n]-=u
            assert q==tV
            trC+=q[j]
            columns+=1
        assert trC==2
print('Prime polygons / real trace pairings / compressed columns:',primes,duals,columns)
# Independent formula: n(n-1)/2 - 1 = (n-2)(n+1)/2.
for n in range(5,10005):
    assert n*(n-1)-2==(n-2)*(n+1)
    d=1+(n*(n-1)//2-1)//(n+1)
    assert d==n//2 and (n-1<=2*d)
    if n%2==0:
        assert (n-1)-1==2*(d-1)
assert 19-1-2*(19//2-1)==2
print('Pair budgets: 10000; 19-site rational kernel dimension lower bound: 2')
