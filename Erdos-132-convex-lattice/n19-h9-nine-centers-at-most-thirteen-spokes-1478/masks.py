"""Check the six-letter assumptions and choose a fourth diameter."""
from itertools import combinations
from sys import argv

def decode(s):
    return {tuple(map(int,s[i:i+2])) for i in range(0,len(s),2)}
def edge(x,y):
    return min(x,y),max(x,y)
def pairs(v):
    return set(combinations(sorted(v),2))

H=set(range(9))
sides={edge(x,(x+1)%9) for x in H}
rows=[line.split() for line in open(argv[1]) if line.endswith(' open\n')]
assert len(rows)==len({tuple(row[:3]) for row in rows})==45
count=0
for g,j,m,test,word,_ in rows:
    assert test=='marked'
    G,M,J=decode(g),decode(m),sides-decode(j)
    B,P,E,F,Q=map(int,word)
    step=(P-B)%9
    assert step in (1,8)
    def index(i):return step*(i-B)%9
    A=(B-step)%9
    v=[B,P,E,F,Q,A]
    assert len(set(v))==6 and v==sorted(v,key=index)
    assert index(A)==8 and index(F)==index(E)+1 and index(Q)==index(F)+1
    h=pairs(v)
    assert G&h=={edge(B,F),edge(P,Q),edge(E,A)}
    assert (M&h)-{edge(A,F)}=={edge(B,Q),edge(P,F),edge(B,E)}
    assert J&h=={edge(B,P),edge(E,F)}
    fourth=[(r,s) for r in H-set(v) for s in H-set(v)
            if index(P)<index(r)<index(E) and index(Q)<index(s)<index(A)
            and edge(r,s) in G and len(G & pairs(v+[r,s]))<=5]
    assert fourth
    R,S=min(fourth)
    marked=int(edge(A,F) in M)
    count+=marked
    print(g,j,m,''.join(map(str,v+[R,S])),marked)
print('rows',len(rows),'AF low',len(rows)-count,'AF unit',count)
