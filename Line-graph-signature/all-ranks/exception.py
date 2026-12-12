"""Exercise the K_{2,3} switch, including the deficient first choice, exactly."""
from itertools import combinations

def allsets(S,k):
    for A in combinations(sorted(S),k):
        yield set(A)
def induced(E,S):
    return {edge for edge in E if set(edge)<=S}
def degrees(E,S):
    return {v:sum(v in e for e in E) for v in S}
def forest(E,S):
    S=set(S)
    while S:
        d=degrees(induced(E,S),S)
        if min(d.values())>=2:return False
        S.remove(min(d,key=d.get))
    return True
def maximum(E,S):
    E=induced(E,S)
    for k in range(len(S)//2,-1,-1):
        for M in combinations(sorted(E),k):
            T=set(''.join(M))
            if len(T)==2*k and forest(E,T):return M
    raise AssertionError
B=set('pqsuvwlr')
E={'ps','qs','pu','qv','sw'} | {x+y for x in 'uvw' for y in 'lr'}
assert degrees(E,B)=={x:(2 if x in 'pq' else 3) for x in B}
assert all(len(induced(E,A))<3 for A in allsets(B,3))
# Count the outside edge at each port in the cubic graph.
def boundary(A):
    return len(A&set('pq'))+sum(len(A&set(e))==1 for e in E)
assert boundary(B)==2
assert min(boundary(A) for k in range(1,len(B)) for A in allsets(B,k))>=3
# A whole host can be made from two copies joined at like ports.
# Neither proper part of either side may form a smaller cut shore.
V=B|set(x.upper() for x in B);F=E|{e.upper() for e in E}|{'pP','qQ'}
assert all(d==3 for d in degrees(F,V).values())
for k in range(1,9):
    assert min(sum(len(A&set(e))==1 for e in F) for A in allsets(V,k))>=(3 if k<8 else 2)
for p,t in [('p','u'),('q','v')]:
    M=maximum(E,B-set('pqs'))
    M2=maximum(E,B-set('pq'+t))
    assert len(M)==1 and len(M2)==2
    selected=set(''.join(M2))|{p,p.upper()}
    assert forest(F,selected)
    print('Port',p,'first choice s:',M,'switched to',t,':',M2,'plus',p+p.upper())
