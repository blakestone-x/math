"""Unbounded singles per supporting arc, compressed to its two extremes.
Uses public 2296 tests only, not its order-19 conclusion or allocations.
Run Python 3 with assertions.  No external data.
"""
from itertools import combinations, product
from collections import Counter
assert __debug__
def e(a,b):return (a,b) if a<b else (b,a)
def nb(A,j):return {x for x in V if e(j,x) in A}
def plus(j,k=1):return (j+k)%N
def after(j):return e(j,plus(j))
def before(j):return e(j,plus(j,-1))

def path(start):
    t=4
    global V,G,D,O,N
    L=[[start,1-start]]
    for k in range(t-1):
        W=L[-1].copy();W[(start+k)%2]=k+2;L.append(W)
    S=[[t+1,t+2]]
    R=L+S
    Z=[v[h] for h in range(2) for i,v in enumerate(R) if not i or v[h]!=R[i-1][h]]
    N=len(Z);V=range(N)
    def edge(x,y):return e(Z.index(x),Z.index(y))
    D={edge(*v) for v in R}
    marks={edge(i,i+3) for i in range(t-2)}
    ctrl={}
    for H,T in [(L[-1],S[0]),(S[-1],L[0][::-1])]:
        for j in range(2):
            marks.add(edge(H[j],T[1-j]))
            ctrl[edge(H[j],T[j])]=set(edge(H[1-j],T[1-j]))
    G={after(j) for j in V}
    O=set(ctrl)
    assert len(O)==4 and not G&(marks|D)
    assert len(D)==5 and len(marks)==6 and N==7 and not marks&D
    for J in combinations(sorted(O),2):
        if any(tuple(sorted(ctrl[g])) in J for g in J):continue
        yield set(J),marks,ctrl.copy()
def weak(J,marks,ctrl):
    high0=D|marks
    for g in G:
        a,b=g
        if g not in O:
            ctrl[g]=nb(D,a)&nb(D,b)
            assert len(ctrl[g])==1
        else:
            c,d=sorted(ctrl[g])
            assert e(c,d) in O and ctrl[e(c,d)]=={a,b}
            assert all(e(v,w) in high0 for v in g for w in (c,d))
            assert sum(e(v,w) in D for v in g for w in (c,d))==2
    flank={};left={};right={}
    for a in V:
        h=nb(high0,a)
        Z=[t for t in range(1,N) if plus(a,t) in h]
        assert Z==list(range(min(Z),max(Z)+1)) and 1<min(Z)<=max(Z)<N-1
        flank[a]={plus(a,min(Z)-1),plus(a,max(Z)+1)}
        left[a]=list(nb(marks,a)&nb(D,plus(a,-1)))
        right[a]=list(nb(marks,a)&nb(D,plus(a)))
        assert len(left[a])<=1 and len(right[a])<=1
        assert sorted(left[a]+right[a])==sorted(nb(marks,a))
    base=[(a,b) for a,b in combinations(V,2) if a in flank[b] and b in flank[a]]
    tally=Counter()
    highsets=[nb(high0,a) for a in V]
    single=[set().union(*(ctrl[g] for g in (before(a),after(a)) if g not in J)) for a in V]
    for ns in product(range(3),repeat=N):
        near=[s.copy() for s in highsets]
        slots=[[] for a in V];jj={};control={};candidates=list(base)
        for a in V:
            for _ in range(ns[a]):
                x=len(near);slots[a].append(x);near.append({a});near[a].add(x)
                control[x]=single[a]
                candidates.extend([(plus(a,-1),x),(plus(a),x)])
            if after(a) in J:
                x=len(near);jj[after(a)]=x;near.append(set(after(a)))
                for t in after(a):near[t].add(x)
                control[x]=ctrl[after(a)]
                candidates.extend([(plus(a,-1),x),(plus(a,2),x)])
        assert len(near)==9+sum(ns)
        for x,y in combinations(range(N,len(near)),2):
            if near[x]&control[y] and near[y]&control[x]:
                candidates.append((x,y))
        tests=[[] for _ in near]
        for a in V:
            row=left[a]+([jj[before(a)]] if before(a) in J else [])+slots[a]+([jj[after(a)]] if after(a) in J else [])+right[a]
            for k,x in enumerate(row):
                tests[x].append((a,set(row[:k]),set(row[k+1:])))
        def allowed(x,y):
            for a,L,R in tests[x]:
                if (y==plus(a) or L-near[y]) and (y==plus(a,-1) or R-near[y]):return False
            return True
        C={(x,y) for x,y in candidates if allowed(x,y) and allowed(y,x)}

        assert len(C)<=14
        tally[len(C)]+=1
    return tally
total=Counter()
for start in range(2):
    tot=Counter()
    for J,M,ctrl in path(start):
        c=weak(J,M,ctrl)
        print("orientation",start,"selected",sorted(J),"profiles",sum(c.values()),"max",max(c))
        assert sum(c.values())==3**7
        tot.update(c)
    assert sum(tot.values())==4*3**7
    total.update(tot)
print("total",sum(total.values()),"max",max(total),"histogram",sorted(total.items()))
assert sum(total.values())==17496 and max(total)==14
