from fractions import Fraction
from itertools import product
from collections import Counter
def det(a):
    a=[list(map(Fraction,r)) for r in a]
    r=Fraction(1)
    for i in range(len(a)):
        j=next((j for j in range(i,len(a)) if a[j][i]),None)
        if j is None:return 0
        if j!=i:a[i],a[j]=a[j],a[i];r=-r
        x=a[i][i];r*=x
        for j in range(i+1,len(a)):
            c=a[j][i]/x
            for k in range(i+1,len(a)):a[j][k]-=c*a[i][k]
            a[j][i]=0
    assert r.denominator==1
    return r.numerator
def edges(n,m):
    return [(a*n+i,b*n+j) for a in range(m) for i in range(n) for b in range(a,m) for j in range(n) if a*n+i<b*n+j and (a==b or i==j)]
def direct(n,m):
    N=n*m
    d=(n+m-2)//2
    A=[[d if i==j else 0 for j in range(N)]for i in range(N)]
    for u,v in edges(n,m):
        a,i=divmod(u,n);b,j=divmod(v,n)
        x,y=(i,j) if a==b else (a,b)
        if (x+y)%2:u,v=v,u
        A[u][v]=-1
    assert all(sum(r)==0 for r in A)
    assert all(sum(r[j] for r in A)==0 for j in range(N))
    return det([r[1:] for r in A[1:]])
pairs=[(3,3),(5,3),(5,5),(7,3),(7,5),(7,7),(9,3),(9,5),(9,7),(9,9)]
expected=[108,1122011,37935163750000,158211390079,48993531593638246631489,1237637306618901451703679639142512448,140344635945258108,942196136107682983740323722128209,919995148893665318813151355874817554655510412848919,45741152505093249186047101658679628096773213637716619809279832317191424]
for (n,m),want in zip(pairs,expected):
    result=direct(n,m)
    assert result==want,(n,m,result,want)
    print('Fraction oracle',n,m,result)
n=m=3
E=edges(n,m); N=n*m; cap=(n+m-2)//2
assert len(E)==18
remain=[0]*N
for u,v in E:remain[u]+=1;remain[v]+=1
out=[0]*N
arc=[[]for _ in range(N)]
hist=Counter(); witness={}
def check():
    tot=0
    for f in product(*(arc[i] for i in range(1,N))):
        nxt=(-1,)+f
        good=True
        for u in range(1,N):
            for _ in range(N):
                if u==0:break
                u=nxt[u]
            if u:good=False;break
        tot+=good
    hist[tot]+=1
    witness.setdefault(tot,tuple(tuple(x) for x in arc))
def rec(k):
    if k==len(E):
        assert out==[cap]*N
        check();return
    u,v=E[k];remain[u]-=1;remain[v]-=1
    for a,b in [(u,v),(v,u)]:
        out[a]+=1;arc[a].append(b)
        if all(out[w]<=cap<=out[w]+remain[w] for w in (u,v)):rec(k+1)
        arc[a].pop();out[a]-=1
    remain[u]+=1;remain[v]+=1
rec(0)
print('All Eulerian orientations labelled',sum(hist.values()),'histogram',sorted(hist.items()))
print('Min witness',min(hist),witness[min(hist)])
print('Max witness',max(hist),witness[max(hist)])
assert sum(hist.values()) == 148
assert hist == Counter({96:36,103:24,108:4,127:72,144:12})
for k in range(3,20,2):
    h=(k-1)//2
    fourth_sum=0
    for signs in product((-1,1),repeat=h):
        a=[0]*k
        for d,eps in enumerate(signs,1):
            a[d]=eps; a[k-d]=-eps
        conv=[sum(a[i]*a[(ell-i)%k] for i in range(k)) for ell in range(k)]
        fourth_sum += k*sum(x*x for x in conv)
    assert fourth_sum == (2**h)*3*k*(k-1)*(k-2)
print('Exact circulant fourth-moment averages pass for every odd k from 3 to 19')
