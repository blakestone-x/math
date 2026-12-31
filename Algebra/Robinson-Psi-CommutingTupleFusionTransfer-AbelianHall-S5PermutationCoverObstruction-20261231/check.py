from fractions import Fraction as Q
from itertools import product
I=tuple(range(5))
def comp(a,b): return tuple(a[b[i]] for i in range(5))
def closure(seed):
    S={I}; todo=[I]
    while todo:
        x=todo.pop()
        for g in seed:
            y=comp(x,g)
            if y not in S: S.add(y); todo.append(y)
    return frozenset(S)
def subgroups(G):
    S={frozenset({I})}; todo=list(S)
    while todo:
        H=todo.pop()
        for x in G-H:
            K=closure(list(H)+[x])
            if K not in S: S.add(K);todo.append(K)
    return S
def typ(x):
    seen=set(); lengths=[]
    for i in range(5):
        if i in seen: continue
        j=i; n=0
        while j not in seen: seen.add(j); j=x[j]; n+=1
        lengths.append(n)
    return tuple(sorted(lengths,reverse=True))
types=[(1,1,1,1,1),(2,1,1,1),(2,2,1),(4,1),(5,)]
def counts(H): return tuple(sum(typ(x)==t for x in H) for t in types)
def L(c):return (2*c[1]-2*c[2]+Q(5,2)*c[3]+Q(5,4)*c[4])/sum(c)
D=closure([(1,2,3,0,4),(0,3,2,1,4)])
F=closure([(1,2,3,4,0),tuple(2*i%5 for i in range(5))])
for name,G in [('D8',D),('F20',F)]:
    S=subgroups(G); C=sorted({counts(H) for H in S})
    assert all(L(c)<=1 for c in C)
    print(name,'order',len(G),'subgroups',len(S),'distinct types',len(C),'maximum',max(L(c) for c in C))
    for c in C:print(c,L(c))
mu=(Q(7,40),Q(1,4),Q(1,8),Q(1,4),Q(1,5))
assert sum(mu)==1 and L(mu)==Q(9,8)
# Actual ordinary character rows agree with CTblLib 1.3.11 ctoalter.tbl A5.2 after class reordering.
rows=[(1,1,1,1,1),(1,-1,1,-1,1),(4,2,0,0,-1),(4,-2,0,0,-1),(5,1,1,-1,0),(5,-1,1,1,0),(6,0,-2,0,1)]
mult=[sum(a*b for a,b in zip(row,mu)) for row in rows]
assert mult==[1,0,1,0,1,1,1]
assert all(rows[4][i]==rows[1][i]+rows[2][i] for i in range(5))
assert all(rows[5][i]==rows[0][i]+rows[3][i] for i in range(5))
print('target L=',L(mu),'ordinary mult=',mult,'PIM coefficients=(1,0,1,0,1) in chosen order')
print('PASS')

