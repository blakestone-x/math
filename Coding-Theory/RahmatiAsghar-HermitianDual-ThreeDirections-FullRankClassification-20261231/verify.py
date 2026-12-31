"""Exact finite-field rank diagnostics; proof remains symbolic for all s."""
from itertools import product
import sys

def digits(n,p,m):
    a=[]
    for _ in range(m):
        a.append(n%p);n//=p
    return a

def encode(a,p):
    x=0
    for i in reversed(a): x=x*p+i
    return x

def rem(f,g,p):
    f=list(f); k=len(g)-1
    for i in range(len(f)-1,k-1,-1):
        c=f[i]%p
        if c:
            for j in range(k+1):f[i-k+j]=(f[i-k+j]-c*g[j])%p
    return f[:k]

def irreducible(p,m):
    for a in product(range(p),repeat=m):
        if not a[0]:continue
        f=list(a)+[1]
        if all(any(rem(f,list(g)+[1],p)) for d in range(1,m//2+1)
               for g in product(range(p),repeat=d) if g[0]):
            return f
    raise AssertionError("no irreducible polynomial")

def prime_power(s):
    p=next(j for j in range(2,s+1) if s%j==0);r=0;n=s
    while n%p==0:n//=p;r+=1
    assert n==1
    return p,r

def field(s):
    p,r=prime_power(s);m=2*r;q=s*s
    poly=irreducible(p,m)
    ds=[digits(i,p,m) for i in range(q)]
    add=[[encode([(a+b)%p for a,b in zip(u,v)],p) for v in ds] for u in ds]
    neg=[encode([(-a)%p for a in u],p) for u in ds]
    mul=[]
    for u in ds:
        row=[]
        for v in ds:
            w=[0]*(2*m-1)
            for i,a in enumerate(u):
                for j,b in enumerate(v):w[i+j]=(w[i+j]+a*b)%p
            row.append(encode(rem(w,poly,p),p))
        mul.append(row)
    inv=[0]+[row.index(1) for row in mul[1:]]
    def powr(x,k):
        z=1
        while k:
            if k&1:z=mul[z][x]
            x=mul[x][x];k//=2
        return z
    return add,neg,mul,inv,powr

def test(s,full=False):
    add,neg,mul,inv,powr=field(s); q=s*s
    sub=lambda x,y:add[x][neg[y]]
    norm=[powr(x,s+1) for x in range(q)]
    tr=[add[y][powr(y,s)] for y in range(q)]
    D=[(x,y) for x in range(q) for y in range(q) if tr[y]==norm[x]]
    assert len(D)==s**3
    base=[x for x in range(q) if powr(x,s)==x]
    assert len(base)==s
    edges={(norm[x],norm[sub(x,1)]) for x in range(q) if x not in base}
    assert all(a and b for a,b in edges)
    reached={("L",1)}
    while True:
        nr=reached|{("L",a) for a,b in edges if ("R",b) in reached}|{("R",b) for a,b in edges if ("L",a) in reached}
        if nr==reached:break
        reached=nr
    assert len(reached)==2*(s-1)
    def rows(slope):
        groups={}
        for j,(x,y) in enumerate(D):
            key=x if slope is None else sub(y,mul[slope][x])
            par=y if slope is None else x
            groups.setdefault(key,[]).append((j,par))
        out=[]
        for group in groups.values():
            for z in range(len(group)-2):
                (i,a),(j,b),(k,c)=group[z:z+3]
                out.append({i:sub(b,c),j:sub(c,a),k:sub(a,b)})
        return out
    def rank(rows):
        basis={}
        for row0 in rows:
            row=dict(row0)
            while row:
                k=min(row);v=row[k]
                if k not in basis:
                    basis[k]={j:mul[w][inv[v]] for j,w in row.items()}
                    break
                for j,w in basis[k].items():
                    z=sub(row.get(j,0),mul[v][w])
                    if z:row[j]=z
                    elif j in row:del row[j]
        return len(basis)
    r0,r1=rows(0),rows(1)
    vr=rank(r0+r1+rows(None))
    assert vr==s**3-4,(s,vr)
    slopes=list(range(2,q)) if full else sorted(set([2,3,q//2,q-1]+[x for x in base if x not in (0,1)]))
    slopes=[a for a in slopes if a not in (0,1) and a<q]
    for a in slopes:
        nr=rank(r0+r1+rows(a))
        assert nr==s**3-3,(s,a,nr)
    print(f"s={s}: norm graph {len(edges)} edges, connected; vertical rank {vr}; nonvertical {len(slopes)} slopes rank {s**3-3}",flush=True)
if __name__=="__main__":
    for s in [2,3,4,5,7,8,9,11]:
        test(s,full=s<=5)
