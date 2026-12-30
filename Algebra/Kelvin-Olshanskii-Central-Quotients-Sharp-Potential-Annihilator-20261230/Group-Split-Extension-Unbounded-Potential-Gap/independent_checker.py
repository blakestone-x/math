from itertools import product, combinations
def run(p,q,n):
    A=next(tuple(pow(g,i,p) for i in range(q)) for g in range(1,p) if pow(g,q,p)==1 and len({pow(g,i,p) for i in range(q)})==q)
    one=(0,0,0,1,1)
    def mul(x,y):
        a,b,c,s,t=x;d,e,f,u,v=y
        return ((a+s*d)%p,(b+t*e)%p,(c+s*t*f+a*t*e)%p,s*u%p,t*v%p)
    def inv(x):
        a,b,c,s,t=x;u=pow(s,-1,p);v=pow(t,-1,p)
        return(-u*a%p,-v*b%p,u*v*(a*b-c)%p,u,v)
    def pw(x,j):
        y=one
        for _ in range(j):y=mul(y,x)
        return y
    def conj(x,y):return mul(mul(x,y),inv(x))
    def comm(x,y):return mul(mul(mul(x,y),inv(x)),inv(y))
    def w(vals,i,j,r,t):
        rest=[h for h in range(n) if h not in (i,j)];u=v=one
        for h,a,b in zip(rest,r,t):u=mul(u,pw(vals[h],a));v=mul(v,pw(vals[h],b))
        return comm(conj(u,pw(vals[i],q)),conj(v,pw(vals[j],q)))
    ms=list(product(range(q),repeat=n-2));Hs=list(product(A,A));pairs=list(combinations(range(n),2))
    count=off=0
    for i,j in pairs:
        rest=[h for h in range(n) if h not in (i,j)]
        for hvals in product(Hs,repeat=n-2):
            vals=[one]*n;vals[i]=(1,0,0,1,1);vals[j]=(0,1,0,1,1)
            for h,(s,t) in zip(rest,hvals):vals[h]=(0,0,0,s,t)
            for r,t in product(ms,repeat=2):
                z=q*q
                for (a,b),u,v in zip(hvals,r,t):z=z*pow(a,u,p)*pow(b,v,p)%p
                assert w(vals,i,j,r,t)==(0,0,z,1,1);count+=1
            for k,l in pairs:
                if (k,l)!=(i,j):
                    # Exhaust all coefficients for other pairs on this support.
                    for r,t in product(ms,repeat=2):
                        assert w(vals,k,l,r,t)==one;off+=1
    # Direct character orthogonality on A, and tensor powers yield independent columns.
    for a,b in product(range(q),repeat=2):
        assert sum(pow(s,a-b,p) for s in A)%p==(q if a==b else 0)
    return p,q,n,count,off,len(pairs)*q**(2*(n-2))
for p,q,n in [(3,2,3),(3,2,4),(7,3,3),(7,3,4),(5,4,3),(11,5,3)]:
    print(run(p,q,n))
print('PASS')
