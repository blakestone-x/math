from itertools import combinations, product
cnt=0
for n in range(2,5):
    Eall=list(combinations(range(1,n+1),2))
    D=n+1; C=D*n+1
    U=n*(C+1)+D*len(Eall); M=2*U+1
    for mask in range(1<<len(Eall)):
        non=[e for j,e in enumerate(Eall) if not mask>>j&1]
        om=max(sum(z) for z in product((0,1),repeat=n)
               if all(not(z[i-1] and z[j-1]) for i,j in non))
        for k in range(2,n+1):
            ds=[k-1]+[C]*n
            best=-10**20
            for a in product((-1,0,1),repeat=n+1):
                b=tuple(-v for v in a)
                surplus=-sum(M*(a[i]+b[i])**2
                             +ds[i]*(a[i]**2+b[i]**2)
                             for i in range(n+1))
                surplus-=2*(C+1)*sum(a[0]*b[i] for i in range(1,n+1))
                surplus-=2*D*sum(a[i]*a[j] for i,j in non)
                best=max(best,surplus)
            assert (best>=1)==(om>=k)
            assert best==2*max(0,om-k+1)
            cnt+=1
print('PASS',cnt,'all graph/threshold instances n<=4')
