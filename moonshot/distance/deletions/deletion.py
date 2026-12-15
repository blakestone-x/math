"""Independent exact checks for deletion.md. Standard library only."""
from fractions import Fraction as F
from itertools import product
from math import prod, factorial

T=F(1,6)
def test(q,n):
    G={():[1]}
    for m in range(1,n+1):
        yset={x for x in G if len(x)==m-1}
        counts=dict.fromkeys(yset,0)
        values=[]
        for x in product(range(q),repeat=m):
            D={x[:j]+x[j+1:] for j in range(m)}
            for y in D: counts[y]+=1
            G[x]=[1]+[-F(sum(G[y][k] for y in D),k+1) for k in range(m)]
            v=sum(c*T**j for j,c in enumerate(G[x]))
            assert 0<v<=1 and 2*v>=sum(c*T**j for j,c in enumerate(G[x[1:]]))
            values.append(v)
        assert set(counts.values())=={(q-1)*m+1}
        p=F(q-1,q)
        a=m+F(1,q-1)
        g=sum((-p*T)**j*prod(a-r for r in range(j))/factorial(j) for j in range(m+1))
        assert g==sum(values)/len(values)
    print('q',q,'n',n,'g_n(T)',g)
if __name__=='__main__':
    for q,n in ((2,10),(3,7),(4,6)):
        test(q,n)
