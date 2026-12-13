"""Independent full dihedral inventory and retained-distance certificate for A=5.
Read exactly the prior (1726) and closure (1730) receipts, not their code."""
from itertools import combinations,product
from collections import Counter
from ast import literal_eval
import sys
def pair(x,y):return tuple(sorted((x,y)))
def ed(word):return set(combinations(sorted(word),2))
def parse(w):
    return frozenset(pair(int(x),int(y)) for x,y in zip(w[::2],w[1::2])) if w!='-' else frozenset()
def crossing(e,f):
    a,b=e;c,d=f
    return not set(e)&set(f) and ((a<c<b)!=(a<d<b))
def allowed(D,e,f):
    if set(e)&set(f) or crossing(e,f):return True
    a,b,c,d=sorted(e+f)
    return ((a,c) in D)+((b,d) in D)>(e in D)+(f in D)
def sym(E,r=2,s=-1):
    return frozenset(pair((r+s*a)%9,(r+s*b)%9) for a,b in E)
def name(D,M):
    return min((tuple(sorted(sym(D,r,s))),tuple(sorted(sym(M,r,s)))) for r in H for s in (-1,1))
def slots(D,L):
    A=set().union(*D)
    N={x:{a+b-x for a,b in D if x in (a,b)} for x in A}
    deleted={x for t in A for x in N[t] if
             min((z-t)%9 for z in N[t])<(x-t)%9<max((z-t)%9 for z in N[t])}
    Z=sorted(A-deleted)
    S={pair(x,y) for x,y in zip(Z,Z[1:]+Z[:1]) if not any(crossing(pair(x,y),f) for f in L)}
    K={e for e in S if not (N[e[0]]&N[e[1]])}
    return frozenset(S),frozenset(K)
H=set(range(9));edges=ed(H)
def census():
    for B in combinations(range(9),4):
        # Inactive matching must be crossing; either it alone, or one extra side.
        p,q,r,s=B; A=H-set(B)
        MM={(p,r),(q,s)}
        for extra in [None]+sorted(ed(B)-MM):
            L=MM|({extra} if extra else set())
            pool=[p for p in ed(A) if all(crossing(p,e) for e in L)]
            for n in (3,4):
                for ds in combinations(pool,n):
                    D=frozenset(ds)
                    if set().union(*D)!=A or not all(allowed(D,e,f) for e,f in combinations(D,2)):continue
                    S,K=slots(D,L)
                    candidates=sorted(p for p in edges-ed(B)-D if all(allowed(D,p,e) for e in D|L))
                    cap={b:2-int(any(sum(v in e for e in L)>1 for v in B if v!=b and pair(b,v) in L))
                         for b in B}
                    def select(U,c):
                        if len(U)+len(c)+len(S)+len(L)<10:return
                        if not c:
                            yield D,frozenset(U|L),S,K;return
                        e=c[0]
                        yield from select(U,c[1:])
                        if all(sum(b in z for z in U)<cap[b] for b in set(B)&set(e)):
                            yield from select(U|{e},[x for x in c[1:] if allowed(D,x,e)])
                    yield from select(set(),candidates)
printed={}
for s in open(sys.argv[1]):
    if not s[0].isdigit():break
    d,m,l,x,y,_=s.split()
    D,M,L,S,K=map(parse,(d,m,l,x,y))
    assert slots(D,L)==(S,K) and L==M&ed(H-set().union(*D))
    printed[name(D,M)]=D,M,S,K
assert len(printed)==25
allrows=set(); live=set();total=0
for D,M,S,K in census():
    total+=1;label=name(D,M);allrows.add(label)
    if len(S)+len(M)>=11 or len(K)+len(M)>=10:
        live.add(label)
        q,r,T,V=printed[label]
        assert any(all(sym(e,i,j)==f for e,f in zip((D,M,S,K),(q,r,T,V))) for i in H for j in (-1,1))
assert len(allrows)==88 and live==set(printed)
print('all orientations',total,'dihedral',len(allrows),'viable',len(live))
expect={}
for line in open(sys.argv[2]):
    if not line[0].isdigit():break
    d,m,vals=line.strip().split(maxsplit=2)
    expect[parse(d),parse(m)]=dict(literal_eval(vals))
assert len(expect)==25
def inspect(D,M,J):
    if D==parse('051537'):
        assert M==parse('04162526273638474858')
        assert J<=parse('01')
        return 'kite'
    path=D==parse('05151626')
    assert path or D==parse('051526')
    reflected=path and (5,8) not in M
    if reflected:
        assert D==sym(D)
        M,J=sym(M),sym(J)
    active={0,1,2,5,6}
    assert J<=parse('011256')
    if path:
        assert M&ed(active) in (parse('06'),parse('0625'))
        assert M&ed(active|{4,8})==M&ed(active)|parse('044858')
        if (2,5) not in M:
            mode=0; demand=parse('011256')
        elif parse('1256')<=J:mode=5; demand=parse('1256')
        elif parse('0156')<=J:mode=6; demand=parse('0156')
        else:
            mode=7;demand=parse('0112')
            assert M-ed(active)-parse('044858')-parse('3847')==parse('273637')
            assert M&parse('3847')
        assert demand<=J
        return 'path'+str(mode)+('R' if reflected else '')
    high=M&ed(active)
    assert high in (parse('16'),parse('25'),parse('1625'))
    if high!=parse('1625'):
        mode=0 if (1,6) in high else 1
        demand=parse('1256')
    elif not parse('273637')<=M:
        mode=4;demand=parse('1256')
    elif (5,6) in J:
        mode=5;demand=parse('56')
    else:
        mode=6;demand=parse('12')
    assert demand<=J
    added,highnew=({4,8},'044858') if mode==4 else ({3,7},'273637')
    assert M&ed(active|added)==high|parse(highnew)
    return 'wing'+str(mode)
out=Counter(); supports=Counter()
for D,M,S,K in printed.values():
    local=Counter()
    for bits in product((0,1),repeat=len(S)):
        J=frozenset(q for q,b in zip(sorted(S),bits) if b)
        # Independently retain actual unsupported counts, not just a maximum.
        allowed_t=[t for t in range(11-len(J)) if len(M)+10-t+len(J)>=20 and (t>0 or J<=K)]
        if not allowed_t:continue
        mode=inspect(D,M,J)
        assert max(allowed_t)<= (1 if mode=='kite' else 2)
        local[mode]+=1
        for t in allowed_t:supports[t]+=1
    assert local==expect[D,M]
    out.update(local)
assert sum(out.values())==55
print('actual slot sets',sum(out.values()),sorted(out.items()))
print('slot and t alternatives',sum(supports.values()),sorted(supports.items()))
