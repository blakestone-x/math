from math import isqrt
n,e,p,g,r=23899,7,95597,2,16
def prime(q):
    return q>=2 and all(q%d for d in range(2,isqrt(q)+1))
assert prime(n) and prime(p)
assert p==4*n+1 and (n-1)%e==0 and 3<=e<(n-1)//2
qs=[2,3,7,569]
assert 2*3*7*569==n-1 and all(prime(q) for q in qs)
checks=[pow(g,(n-1)//q,n) for q in qs]
assert pow(g,n-1,n)==1 and all(x!=1 for x in checks)
assert pow(r,n,p)==1 and r!=1
periods=[sum(pow(r,pow(g,e*j+k,n),p) for j in range((n-1)//e))%p for k in range(e)]
assert periods==[75296,45060,75296,22746,53452,87065,23472]
assert periods[0]==periods[2] and len(set(periods))==6
assert sum(periods)%p==p-1
print("n,e,p,g,r",n,e,p,g,r)
print("primitive-root tests",checks)
print("r^n modulo p",pow(r,n,p))
print("periods",periods)
print("PASS")
