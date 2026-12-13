from math import isqrt
p=1000003
assert all(p%a for a in range(2,isqrt(p)+1))
u=399*pow(401,-1,p)%p
v=40*pow(401,-1,p)%p
assert (u*u+v*v)%p==1
def combine(a,b,m=1):
    return [((a[i] if i<len(a) else 0)+m*(b[i] if i<len(b) else 0))%p for i in range(max(len(a),len(b)))]
def mullo(a,b):
    out=[0]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        for j,y in enumerate(b):
            out[i+j]=(out[i+j]+x*y)%p
    return out
def prefix(s,w):
    c=s*s*pow(4,-1,p)%p
    sm=[2*c*(1-u)%p,2*u%p]
    prod=[(2*c*c*(1-u)-s*s*v*v)%p,(2*c*(u-1))%p,1]
    def at(q):return sum(x*y for x,y in zip(q,w))%p
    a,b=[2],sm
    ans=[at(a),at(b)]
    for j in range(2,len(w)):
        a,b=b,combine(mullo(sm,b),mullo(prod,a),-1)
        ans.append(at(b))
    return ans
def rank(a):
    n=len(a); r=0
    for i in range(n):
        for j in range(r,n):
            if a[j][i]:
                break
        else:
            continue
        a[j],a[r]=a[r],a[j]
        c=pow(a[r][i],-1,p)
        for j in range(r+1,n):
            t=c*a[j][i]%p
            for l in range(i,n):a[j][l]=(a[j][l]-t*a[r][l])%p
        r+=1
    return r
def check(k,s,x):
    n=1<<k
    w=[pow(x,i,p) for i in range(2*n-1)]
    for j in range(k):
        w=prefix(s,w);s=3-s
    return rank([w[i:i+n] for i in range(n)])
for k in range(1,8):
    L=1<<k
    for s in (1,2):
        r0=check(k,s,137)
        r1=check(k,s,(s+s*s*pow(4,-1,p))%p)
        assert r0==L and r1<=L//2
        print(k,s,L,r0,r1)
