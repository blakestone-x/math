"""Exact modular commutant rank diagnostic for physical QVP gates.
For each pair of computational wall sectors compute linear intertwiner rank.
Real reflection (3,4;4,-3)/5 has eigenvalues +/-1. Multiplying by i
gives no unit eigenvalue; work over prime p=1009 with sqrt(-1).
The modular kernel count bounds complex-rational kernel dimensions from above.
"""
from collections import defaultdict
from itertools import combinations_with_replacement
from functools import lru_cache

p=1009
imag=next(i for i in range(p) if i*i%p==p-1)
inv5=pow(5,-1,p)

def sectors(L):
    groups=defaultdict(list)
    def bit(s,i):
        return (s>>(i-1))&1 if 1<=i<=L else 0
    for s in range(1<<L):
        w=tuple(i for i in range(L+1) if bit(s,i)==0 and bit(s,i+1)==1)
        groups[w].append(s)
    return list(groups.values())

def blocks(L, ss, unit):
    ix={x:i for i,x in enumerate(ss)}
    allg=[]
    c=inv5*(1 if unit else imag)%p
    V=[[3*c%p,4*c%p],[4*c%p,-3*c%p]]
    def bit(s,i): return (s>>(i-1))&1 if 1<=i<=L else 0
    for i in range(1,L+1):
        # row lists; V symmetric so column lists equal
        rows=[]
        for x in ss:
            j=ix[x]; v=bit(x,i)
            if bit(x,i-1)==1 and bit(x,i+1)==0:
                rows.append([(j,V[v][v]),(ix[x^(1<<(i-1))],V[v][1-v])])
            else: rows.append([(j,1)])
        allg.append(rows)
    return allg

def nullity(A,B):
    da,db=len(A[0]),len(B[0])
    piv={}
    for ga,gb in zip(A,B):
        for r in range(da):
            for s in range(db):
                row={}
                for u,v in ga[r]: row[u*db+s]=(row.get(u*db+s,0)+v)%p
                for u,v in gb[s]: row[r*db+u]=(row.get(r*db+u,0)-v)%p
                row={k:v for k,v in row.items() if v}
                while row:
                    k=min(row); v=row[k]
                    if k not in piv:
                        inv=pow(v,-1,p); piv[k]={i:(j*inv)%p for i,j in row.items()}
                        break
                    for i,j in piv[k].items():
                        w=(row.get(i,0)-v*j)%p
                        if w: row[i]=w
                        else: row.pop(i,None)
    return da*db-len(piv)

def gf(n,unit):
    if unit:
        # (1-x)^2/(1-3x+2x^3+x^4+x^5)
        num=[1,-2,1]; den=[1,-3,0,2,1,1]
    else:
        num=[1,0,1]; den=[1,-1,-2,0,2,1,-1]
    a=[]
    for i in range(n+1):
        a.append((num[i] if i<len(num) else 0)-sum(den[j]*a[i-j] for j in range(1,min(i+1,len(den)))))
    return a[-1]

def sigcount(L,unit):
    # completely separate enumerate computational wall sectors and irreps
    out=defaultdict(int)
    for ss in sectors(L):
        s=ss[0]
        bit=lambda i:(s>>(i-1))&1 if 1<=i<=L else 0
        walls=[i for i in range(L+1) if not bit(i) and bit(i+1)]
        intervals=[(a+2,b) for a,b in zip(walls,walls[1:]+[L+1]) if a+2<=b]
        # correction: next wall's zero occupies physical site b, active interval ends b-1
        intervals=[(a+2,b-1) for a,b in zip(walls,walls[1:]+[L+1]) if a+2<=b-1]
        labels=[()]
        for a,b in intervals:
            l=b-a+1
            opts=[(),((a,b,0),)] if unit else ([((a,b,1),),((a,b,2),)] if l==1 else [((a,b,0),)])
            labels=[x+y for x in labels for y in opts]
        for sig in labels: out[sig]+=1
    return sum(m*m for m in out.values()),max(out.values())

for unit in (True,False):
    for L in range(1,9):
        ss=sectors(L); G=[blocks(L,s,unit) for s in ss]
        moddim=sum(nullity(G[i],G[j])*(1 if i==j else 2) for i,j in combinations_with_replacement(range(len(ss)),2))
        expected=gf(L+1,unit); enumerated,maxm=sigcount(L,unit)
        print(f'unit={unit} L={L} sectors={len(ss)} modular_dim={moddim} GF={expected} counting={enumerated} max_m={maxm}',flush=True)
        assert moddim==expected==enumerated
print('all direct modular rank diagnostics agree')
