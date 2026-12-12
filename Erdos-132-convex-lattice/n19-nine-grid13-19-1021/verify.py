import json
from math import isqrt

def prime(n):
    return n >= 2 and all(n % q for q in range(2, isqrt(n)+1))

def verify(N, p, z):
    assert prime(p) and (p-1) % (2*N) == 0
    assert pow(z,2*N,p)==1 and all(pow(z,k,p)!=1 for k in range(1,2*N))
    def cos2(k):
        d=pow(z,k%(2*N),p)
        return (d+pow(d,-1,p))%p
    palette={ (2-cos2(2*k))%p for k in range(1,N//2+1) }
    assert len(palette)==N//2 and 0 not in palette
    assert (1 in palette)==(N%6==0)
    needed=10-2*(9-len(palette))
    assert needed>=4
    rows=[]
    for axis in range(2 if N%2==0 else 1):
        U=[cos2(2*i-axis) for i in range(N)]
        assert all((U[i]==U[j]) == ((i-j)%N==0 or (i+j-axis)%N==0)
                   for i in range(N) for j in range(N))
        C=set()
        for i in range(N):
            for j in range(i):
                if U[i]==U[j]:
                    continue
                di=pow((U[j]-U[i])%p,-1,p)
                for a in palette:
                    for b in palette:
                        r=(a-b)*di%p
                        if (1+r*r-r*U[i])%p==a:
                            C.add(r)
        kept={r for r in C if sum((1+r*r-r*u)%p in palette for u in U)>=needed}
        known={0} | ({1} if axis==0 else set()) | ({p-1} if (N+axis)%2==0 else set())
        assert kept <= known,(N,axis,kept-known)
        rows.append((axis,len(C),len(kept)))
    return [N,p,z,needed,rows]

profiles=[
 [(10037,758),(20021,353)],[(10193,860),(20161,704)],
 [(10141,428),(20101,1722)],[(10177,388),(20161,407)],
 [(10133,24),(20129,25)],[(10009,1500),(20089,707)],
 [(10337,457),(20369,5217)],
]
for N,P in enumerate(profiles,13):
    for p,z in P:
        print(json.dumps(verify(N,p,z),separators=(',',':')))
print('PASS all regular N-grids, 13 <= N <= 19; no off-circle noncenter addition.')
