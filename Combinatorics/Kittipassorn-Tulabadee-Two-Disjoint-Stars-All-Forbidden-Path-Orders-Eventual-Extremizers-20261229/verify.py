from math import comb
from itertools import combinations

def C(n,k):
    return comb(n,k) if 0 <= k <= n else 0

def formula(n,t,p,odd):
    M=n-t
    A=C(t,2)*C(n-2,p)*C(n-2-p,p)+t*M*C(t-1,p)*C(n-2-p,p)+C(M,2)*C(t,p)*C(t-p,p)
    B=2*t*C(t-1,p-1)*C(n-2-p,p)+2*(M-2)*C(t,p-1)*C(t-p+1,p)
    return A+(B if odd else 0)

def graph(n,t,odd,clique):
    N=[set() for _ in range(n)]
    for i,j in combinations(range(n),2):
        if (i<t<=j) or (clique and j<t) or (odd and (i,j)==(t,t+1)):
            N[i].add(j);N[j].add(i)
    return N

def direct(N,p):
    total=0
    for u,v in combinations(range(len(N)),2):
        A=N[u]-{v}
        B=N[v]-{u}
        for S in combinations(sorted(A),p):
            total+=C(len(B-set(S)),p)
    return total

def has_path(N,k):
    def walk(v,seen,length):
        if length==k:return True
        return any(w not in seen and walk(w,seen|{w},length+1) for w in N[v])
    return any(walk(v,{v},1) for v in range(len(N)))

checks=paths=0
for t in range(2,6):
    for n in range(t+2,15):
        for odd in (False,True):
            for clique in ((False,True) if t==2 else (True,)):
                N=graph(n,t,odd,clique)
                # Forbidden path tests small instances to avoid unnecessary exponential scans.
                if n<=11:
                    assert not has_path(N,2*t+2+odd)
                    paths+=1
                for p in range(2, min(5,(n-2)//2)+1):
                    assert direct(N,p)==formula(n,t,p,odd)
                    checks+=1
                    assert (formula(n,t,p,True)>formula(n,t,p,False))==(p<=t)
print(f"Exact count identities: {checks}; forbidden-path checks: {paths}")
print("All tests passed.")

