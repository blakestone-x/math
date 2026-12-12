"""Independent fixed-point and iterate check in the truncated Hurwitz ring."""
from math import comb

def test(p,r,d,N,start,period):
    m=p**r
    one=[1]+[0]*N
    x=[0,1]+[0]*(N-1)
    C=[[comb(n,k)%m for k in range(n+1)] for n in range(N+1)]
    def product(a,b):
        return [sum(C[n][k]*a[k]*b[n-k] for k in range(n+1))%m for n in range(N+1)]
    def divided(f):
        assert f[0]==0
        G=[one]
        terms=[[(k,f[k]) for k in range(1,n+1) if f[k] and C[n-1][k-1]] for n in range(N+1)]
        for j in range(1,N+1):
            previous=G[-1]
            row=[0]*N+[0]
            for n in range(j,N+1):
                row[n]=sum(C[n-1][k-1]*v*previous[n-k] for k,v in terms[n] if k<=n-j+1)%m
            G.append(row)
        return G
    def compose(g,f):
        G=divided(f)
        return [sum(g[j]*G[j][n] for j in range(n+1))%m for n in range(N+1)]
    def iterate(f,j):
        out=x
        for _ in range(j):out=compose(out,f)
        return out
    f=x
    for t in range(N+1):
        G=divided(iterate(f,d))
        h=[sum(G[j][n] for j in range(n+1))%m for n in range(N+1)]
        new=product(x,h)
        if new==f:break
        f=new
    else:raise AssertionError("no stabilization")
    for j in range(5):
        g=iterate(f,j)
        assert all(g[n]==g[n+period] for n in range(start,N-period+1))
    print(f"p={p} r={r} d={d}, stabilized at update {t+1}; iterates 0–4 checked through {N}")

for d in (1,2,5):
    test(2,1,d,20,2,2)
    test(3,1,d,37,7,18)
    test(2,2,d,93,20,64)
