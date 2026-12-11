"""Independent finite tests for the odd-prime least-period certificate."""
from math import comb
def ring_inv(p,k):
    """Inverse of 1-(y-y**-1)/2 over F_p[y]/((y**p-1)**k), k=1,2."""
    size=p*k
    def add_y(u,reverse=False):
        w=[0]*size
        for i,a in enumerate(u):
            if reverse:
                if i: w[i-1]+=a
                elif k==1: w[p-1]+=a
                else: w[p-1]+=2*a; w[2*p-1]-=a
            elif i+1<size: w[i+1]+=a
            elif k==1: w[0]+=a
            else: w[p]+=2*a; w[0]-=a
        return w
    h=pow(2,-1,p); term=[1]+[0]*(size-1); total=[0]*size
    for _ in range(size):
        total=[(a+b)%p for a,b in zip(total,term)]
        term=[(a-b)*h%p for a,b in zip(add_y(term),add_y(term,True))]
    assert not any(term)
    return total
small=[1]
for n in range(1,180):
    small.append(sum(comb(n,k)*small[n-k] for k in range(1,n+1,2)))
ps=[p for p in range(3,100,2) if all(p%d for d in range(2,int(p**.5)+1))]
for p in ps:
    c=ring_inv(p,1); thick=ring_inv(p,2)
    C=[(thick[a]+thick[p+a])%p for a in range(p)]
    D=thick[p:]; assert C==c
    assert c[p-1]
    assert all(c[a] or c[p-a] for a in range(1,p))
    split=pow(2,(p-1)//2,p)==1
    assert (C[-1]+D[-1] if split else D[1])%p==2
    tests=[sum(c[a]*pow(a,n,p) for a in range(1,p))%p for n in range(1,p)]
    assert tests==[small[n]%p for n in range(1,p)]
    assert not any(all(tests[j]==tests[(j+d)%(p-1)] for j in range(p-1)) for d in range(1,p-1))
    # Compute first p-adic period increment independently from truncated block columns.
    e=2; mod=p*p; off=p-1; K=2*p
    coefficients={}
    for k in range(K):
        v=pow(pow(2,-1,mod),k,mod)
        for j in range(k+1):
            a=(2*j-k)%mod
            coefficients[a]=(coefficients.get(a,0)+(-1)**(k-j)*v*comb(k,j))%mod
    def A(n):return sum(c*pow(a,n,mod) for a,c in coefficients.items())%mod
    for n in range(e,e+p-1):
        assert A(n)==small[n]%mod
        val=(A(n+off)-A(n))%mod
        assert val%p==0
        w=[(C[a]*((pow(a,p-1,mod)-1)//p)-D[a]*pow(a,-1,p))%p for a in range(1,p)]
        assert val//p==sum(w[a-1]*pow(a,n,p) for a in range(1,p))%p
print('PASS independent Laurent unit, least periods and first p-adic increments for',len(ps),'odd primes through',ps[-1])
