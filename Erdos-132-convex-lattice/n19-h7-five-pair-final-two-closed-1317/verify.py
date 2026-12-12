"""Check the transversal, support order and cone-charging data in the final two labels."""
from ast import literal_eval
from hashlib import sha256
from itertools import combinations, combinations_with_replacement
from pathlib import Path
import sys

data=Path(sys.argv[1]).read_bytes()
assert sha256(data).hexdigest()=='4c418ede9c6cd3e8f32cc6d4559a8b2775980cbe940703c2b72e3d6577cf6ff9'
lines=[line for line in data.decode().splitlines() if ' | ' in line]
assert len(lines)==2
transversal={8:{1:'0567'},9:{0:'34567',3:'01238',4:'01234',6:'12345'}}
for b,line in zip((8,9),lines):
    n,t,body=line.split(' | ')[0].split(' ',2)
    assert int(n)==b and t=='0'
    C,E,G,M=literal_eval(body.replace(')) ((', ')), (('))
    H=range(7)
    V=set(range(b))
    assert set(sum(C,()))==V
    assert len(E)==4 and len(set(sum(E,())))==8
    def forbidden(i,x):
        for a,c in E:
            if {a,c}.intersection(C[i]) or x in (a,c):continue
            if (a<x<c)!=(a<C[i][0]<c):return True
        return False
    arcs=[j for j in H if C[j][0]!=C[j][1]]
    options={}
    for i,digits in transversal[b].items():
        T=set(map(int,digits))
        assert T<=V and len(T)==b-4
        assert all(len(T.intersection(e))==1 for e in E)
        assert all(forbidden(i,x) and x not in C[i] for x in T)
        pool=sorted(x for x in V if not forbidden(i,x))
        options[i]=[j for j in arcs if set(C[j]).intersection(C[i])]
        print('b',b,'center',i,'pool',pool,'transversal',digits,'smooth arcs',options[i])
    L=list(combinations_with_replacement(arcs,12-b))
    keep=[p for p in L if all(set(p).intersection(q) for q in options.values())]
    print('allocations',len(L),'retained',keep)
    assert len(L)==35
    if b==8:
        assert not keep
        continue
    assert keep==[(0,2,5)] and all(set(keep[0]).intersection(options[i])=={5} for i in (4,6))
    assert G==((0,3),(0,4),(1,5),(2,6))
    assert M==((0,2),(1,4),(1,6),(2,5),(3,6))
    assert not set(C[3]).intersection(C[4])
    N=[{sum(e)-i for e in G if i in e} for i in H]
    assert [i for i in H if len(N[i])==2]==[0]
    common=[(i,j) for i,j in combinations(H,2) if N[i]&N[j]]
    assert common==[(3,4)]
    assert not any((min(i,j),max(i,j)) in G for i in (0,3) for j in (1,5))
    print('shared diameter neighbor',common,'minimum edges at most',12+6+1)

