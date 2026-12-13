"""Auxiliary finite accounting for the three-contact readings."""
from itertools import combinations
def e(a,b):return ''.join(sorted(a+b))
def pairs(x):return {e(a,b) for a,b in x.split()}
D=pairs('12 54 XY')
G=pairs('5X 4Y X2 Y1')
legs=pairs('5Y 4X X1 Y2')
order='15X24Y'
table={}
for t in ('5X24Y1','4Y15X2','2X51Y4','1Y42X5'):
    assert t in order*2 or t[::-1] in order*2
    b,p,k,f,q,o=t
    assert {e(b,f),e(p,q),e(k,o)}==D
    A=frozenset((e(b,p),e(f,q),e(p,k)))
    B={e(b,q),e(p,f)}
    assert len(B)==2 and B<=legs
    table[A]=B
assert set(table)==set(map(frozenset,combinations(G,3)))
cases=0
for a in range(8,20):
    for j in range(min(19-a,4)+1):
        for J in combinations(G,j):
            E=6
            if E+19-a+j<20:continue
            assert a<=9 and j>=3 and 19-a>=10
            cases+=1
            E-=len(set().union(*(B for A,B in table.items() if A<=set(J))))
            assert E+19-a+j<20
print(len(table),'three-gap choices;',cases,'potentially rich active-count / subset pairs, none survive')
