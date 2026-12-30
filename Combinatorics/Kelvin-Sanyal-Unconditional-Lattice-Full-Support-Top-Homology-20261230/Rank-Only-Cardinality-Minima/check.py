from itertools import product,combinations
from collections import Counter

def mask(s): return sum(1<<(int(i)-1) for i in s)
def model(d, types, edges):
    V=[('0',0,0,0)]
    for t,s,r in types:
        m=mask(s)
        V.extend((t,m,b,r) for b in range(1<<d) if b&m==b)
    V.append(('1',0,0,d+1))
    V.sort(key=lambda x:(x[3],x[0],x[2]))
    n=len(V); idx={x:i for i,x in enumerate(V)}
    assert V[0][0]=='0' and V[-1][0]=='1'
    # Directed strict generating relation; include bottom/top.
    le=[[False]*n for _ in V]
    for i,(a,m,b,r) in enumerate(V):
        for j,(c,q,e,s) in enumerate(V):
            le[i][j]=(i==j or i==0 or j==n-1 or ((a,c) in edges and (b^e)&m&q==0))
    for k in range(n):
        for i in range(n):
            if le[i][k]:
                for j in range(n):le[i][j] |= le[k][j]
    assert all(not(le[i][j] and le[j][i]) for i in range(n) for j in range(i+1,n))
    assert all(not le[i][j] or i==j or V[i][3]<V[j][3] for i,j in product(range(n),repeat=2))
    covers=[(i,j) for i,j in product(range(n),repeat=2) if i!=j and le[i][j]
            and not any(k not in (i,j) and le[i][k] and le[k][j] for k in range(n))]
    assert all(V[j][3]==V[i][3]+1 for i,j in covers)
    # Exact lattice: one minimal upper and one maximal lower bound for every pair.
    for i,j in product(range(n),repeat=2):
        lo=[k for k in range(n) if le[k][i] and le[k][j]]
        hi=[k for k in range(n) if le[i][k] and le[j][k]]
        ml=[k for k in lo if all(le[q][k] for q in lo)]
        mh=[k for k in hi if all(le[k][q] for q in hi)]
        assert len(ml)==len(mh)==1, (V[i],V[j],ml,mh)
    # Exact group action, supports and product-fix equality incl boundaries.
    acts=[]
    for g in range(1<<d):
        a=[idx[(t,m,b^(g&m),r)] for t,m,b,r in V]
        acts.append(a)
        assert all(le[i][j]==le[a[i]][a[j]] for i,j in product(range(n),repeat=2))
        for i,(t,m,b,r) in enumerate(V):
            assert (a[i]==i)==(g&m==0)
    for g,h in product(range(1<<d),repeat=2):
        assert all(acts[g][acts[h][i]]==acts[g^h][i] for i in range(n))
    # Compute all maximal chain lengths/counts independently inside fixed section.
    fixed_counts=[]
    for J in range(1<<d):
        Q=[i for i in range(n) if V[i][1]&~J==0]
        assert all(i in Q for i in (0,n-1))
        table={0:Counter({0:1})}
        for j in Q[1:]:
            lo=[i for i in Q if i!=j and le[i][j]]
            lower_covers=[i for i in lo if not any(k!=i and le[i][k] for k in lo)]
            table[j]=Counter()
            for i in lower_covers:
                for l,c in table[i].items():table[j][l+1]+=c
        assert list(table[n-1])==[J.bit_count()+1],(J,table[n-1])
        fixed_counts.append(table[n-1][J.bit_count()+1])
    s_counts=[sum(m==J for _,m,_,_ in V) for J in range(1<<d)]
    # Proper order complex: all chains, exact GF2 boundary ranks.
    C=[[(i,) for i in range(1,n-1)]]
    for j in range(1,d):
        C.append([a+(i,) for a in C[-1] for i in range(a[-1]+1,n-1) if le[a[-1]][i]])
    def rank(rows,cols):
        ids={x:i for i,x in enumerate(rows)}; piv={}
        for c in cols:
            w=sum(1<<ids[c[:i]+c[i+1:]] for i in range(len(c)))
            while w:
                p=w.bit_length()-1
                if p not in piv:piv[p]=w;break
                w^=piv[p]
        return len(piv)
    ranks=[1]+[rank(C[i-1],C[i]) for i in range(1,d)]+[0]
    betti=[len(C[i])-ranks[i]-ranks[i+1] for i in range(d)]
    assert betti[-1]==0 and any(betti[:-1])
    print(f'd={d}: {n} elements; {n*n} lattice pairs; {n*n*(1<<d)} group order checks; {n*(1<<d)**2} composition checks')
    print('  ranks:',dict(sorted(Counter(r for t,m,b,r in V).items())))
    print('  fixed maximal chain counts by masks:',fixed_counts)
    print('  support counts by masks:',s_counts)
    print('  proper f-vector:',[len(x) for x in C],'; reduced GF2 Betti:',betti)
    return n,s_counts,fixed_counts

t3=[('e1','1',2),('e2','2',2),('e3','3',2),('p13','13',1),('p12','12',1),('q12','12',3),('q23','23',3)]
rel3={('p13','e1'),('p13','e3'),('p12','e2'),('e1','q12'),('e2','q23'),('e3','q23')}
assert model(3,t3,rel3)==(24,[2,2,2,8,2,4,4,0],[1,2,2,8,2,8,8,24])
t4=[('a1','1',3),('a2','2',2),('a3','3',3),('a4','4',3),('p12','12',1),('q12','12',4),('p13','13',2),('p14','14',2),('p34','34',2),('q23','23',4),('q24','24',4),('t134','134',1),('t234','234',3)]
rel4={('p12','a2'),('a1','q12'),('p13','a1'),('p13','a3'),('p14','a1'),('p14','a4'),('p34','a3'),('p34','a4'),('a2','q23'),('a2','q24'),('a3','q23'),('a4','q24'),('t134','p13'),('t134','p14'),('t134','p34'),('a2','t234'),('p34','t234'),('t234','q23'),('t234','q24')}
assert model(4,t4,rel4)==(54,[2,2,2,8,2,4,4,0,2,4,4,0,4,8,8,0],[1,2,2,8,2,8,8,24,2,8,8,24,8,48,48,160])
print('ALL CHECKS PASS')
