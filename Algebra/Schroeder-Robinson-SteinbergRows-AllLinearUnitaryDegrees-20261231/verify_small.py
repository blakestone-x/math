from math import gcd

def orbits(n,unitary):
    q=2; mult=-q if unitary else q; m=q+1 if unitary else q-1
    out=[]
    for d in range(1,n+1):
        Q=q**d-((-1)**d if unitary else 1)
        seen=set()
        for j in range(Q):
            if j in seen: continue
            orb=[]; k=j
            while k not in orb:
                orb.append(k); seen.add(k); k=(k*mult)%Q
            if len(orb)!=d: continue
            # Product of conjugate roots gives torus determinant.
            exp=(sum(orb))%Q
            assert exp%(Q//m)==0
            out.append((d,Q//gcd(j,Q),exp//(Q//m)%m,j))
    return out

def allpatterns(orbs,n,m):
    def walk(i,left,det,expo,non3,scalars):
        if i==len(orbs):
            if left==0: yield det,2**expo,non3,scalars
            return
        d,o,de,j=orbs[i]
        for r in range(left//d+1):
            yield from walk(i+1,left-d*r,(det+r*de)%m,expo+d*r*(r-1)//2,non3 or (r>0 and o%3==0),scalars or (d==1 and r==n))
    yield from walk(0,n,0,0,False,False)

for unit in [False,True]:
    o=orbits(4,unit); m=3 if unit else 1
    patt=list(allpatterns(o,4,m))
    noncentral=[(d,w,k) for d,w,k,s in patt if not s]
    print('GU4' if unit else 'GL4','semisimple classes',len(patt),'noncentral absolute total',sum(w for d,w,k in noncentral))
    if unit:
        print('det1 noncentral',sum(w for d,w,k in noncentral if d==0),'3-free noncentral',sum(w for d,w,k in noncentral if not k))
        assert sum(w for d,w,k in noncentral if d==0)<=27
        assert sum(w for d,w,k in noncentral)<=75
        assert sum(w for d,w,k in noncentral if not k)<=3
    else: assert sum(w for d,w,k in noncentral)<=14
