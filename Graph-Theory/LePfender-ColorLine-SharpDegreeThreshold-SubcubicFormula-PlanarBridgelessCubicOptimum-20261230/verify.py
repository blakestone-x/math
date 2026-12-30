"""Finite checks of the cubic block formula and cube equality degree bound."""
from itertools import combinations, product

def pairs(S):return {tuple(sorted(e)) for e in combinations(S,2)}

def blocks(n,E):
    triangles=[set(c) for c in combinations(range(n),3) if pairs(c)<=E]
    B=[]
    while triangles:
        C=triangles.pop();change=True
        while change:
            change=False
            for D in triangles[:]:
                if C&D:C|=D;triangles.remove(D);change=True
        B.append(C)
    covered=set().union(*B) if B else set()
    B.extend({i} for i in range(n) if i not in covered)
    return B

def parts_formula(n,E):
    deg=[sum(i in e for e in E) for i in range(n)]
    if max(deg,default=0)>3:return None,0
    B=blocks(n,E);owner={v:i for i,C in enumerate(B) for v in C}
    ext=sorted(e for e in E if owner[e[0]]!=owner[e[1]])
    R={x for C in B if len(C)==1 for x in C if deg[x]==3}
    opt=n+1; count=0
    for mask in range(1<<len(ext)):
        F=[ext[i] for i in range(len(ext)) if mask>>i&1]
        used=set().union(*(set(e) for e in F)) if F else set()
        if len(used)!=2*len(F) or not R<=used:continue
        parts=[set(e) for e in F]; expected=len(F)
        for C in B:
            left=C-used
            if not left:continue
            if len(C)==1:parts.append(left);expected+=1
            elif len(C)==3:parts.append(left);expected+=1
            elif len(C)==4 and pairs(C)<=E:parts.append(left);expected+=1
            elif len(C)==4 and len(left)<4:parts.append(left);expected+=1
            elif len(C)==4:
                missing=next(e for e in pairs(C) if e not in E)
                cores=sorted(C-set(missing));parts.extend([{cores[0],missing[0]},{cores[1],missing[1]}]);expected+=2
            else:raise AssertionError(C)
        assert len(parts)==expected and sum(map(len,parts))==n
        assert all(pairs(C)<=E for C in parts)
        remaining=E-(set().union(*(pairs(C) for C in parts)) if parts else set())
        # Build local Krausz memberships from intact triangles and remaining edges.
        intact=[C for C in B if len(C)==3 and pairs(C)<=remaining]
        cliques=intact+[{a,b} for a,b in sorted(remaining) if not any({a,b}<=T for T in intact)]
        covered=set();slots=[[] for _ in range(n)]
        for j,Q in enumerate(cliques):
            assert not covered&pairs(Q);covered|=pairs(Q)
            for v in Q:slots[v].append(j)
        assert covered==remaining
        assert all(len(L)<=2 for L in slots)
        opt=min(opt,expected);count+=1
    return opt,count

def is_line(n,E):
    # Direct exact Krausz partition search, no graph library.
    qs=[(set(Q),pairs(Q)) for r in range(2,n+1) for Q in combinations(range(n),r) if pairs(Q)<=E]
    def rec(rem,uses):
        if not rem:return True
        e=min(rem)
        for Q,ed in qs:
            if e in ed and ed<=rem and all(uses[v]<2 for v in Q):
                nxt=uses[:]
                for v in Q:nxt[v]+=1
                if rec(rem-ed,nxt):return True
        return False
    return rec(E,[0]*n)

def brute(n,E):
    best=n+1
    def rec(v,P):
        nonlocal best
        if len(P)>=best:return
        if v==n:
            deleted=set().union(*(pairs(Q) for Q in P)) if P else set()
            if is_line(n,E-deleted):best=len(P)
            return
        for Q in P:
            if all(tuple(sorted((u,v))) in E for u in Q):
                Q.add(v);rec(v+1,P);Q.remove(v)
        P.append({v});rec(v+1,P);P.pop()
    rec(0,[]);return best

def cube():
    E=[(a,b) for a,b in combinations(range(8),2) if (a^b).bit_count()==1 and (a,b)!=(0,1)]
    out={}
    for x,w in product((0,1),repeat=2):
        found=0
        for bits in product((0,1),repeat=len(E)):
            deg=[0]*8;deg[0]=x;deg[1]=w
            for b,(u,v) in zip(bits,E):
                deg[u]+=b;deg[v]+=b
            found+=all(d==1 for d in deg)
        assert (found>0)==(x==w);out[x,w]=found
    return E,out

def clause_graph(m,E):
    # Base cubic bipartite circulant with left and right index 0..m-1.
    clauses=[]
    for c in range(m):clauses.append({('x',v,c) for v in range(m) if (c-v)%m in (0,1,2)})
    for v in range(m):
        for c in ((v+d)%m for d in (0,1,2)):
            for i in range(8):
                Q={('edge',v,c,a,b) for a,b in E if i in (a,b)}
                if i==0:Q.add(('x',v,c))
                if i==1:Q.add(('w',v))
                assert len(Q)==3;clauses.append(Q)
    N=[set() for _ in clauses];occ={}
    for i,Q in enumerate(clauses):
        for x in Q:occ.setdefault(x,[]).append(i)
    assert all(len(V) in (2,3) for V in occ.values())
    for i,j in combinations(range(len(clauses)),2):
        inter=clauses[i]&clauses[j];assert len(inter)<=1
        if inter:N[i].add(j);N[j].add(i)
    for i,Q in enumerate(clauses):
        groups=[set(occ[x])-{i} for x in Q]
        assert all(groups) and len(set().union(*groups))==sum(map(len,groups))
        for A,B in combinations(groups,2):assert all(not N[a]&B for a in A)
        assert len(N[i]) in (3,4)
    # Verify every edge nonbridge by connectivity after deleting it.
    edges=[(i,j) for i in range(len(N)) for j in N[i] if i<j]
    for a,b in edges:
        seen={a};todo=[a]
        while todo:
            u=todo.pop()
            for v in N[u]:
                if {u,v}=={a,b}:continue
                if v not in seen:seen.add(v);todo.append(v)
        assert b in seen
    return len(clauses),len(edges)

if __name__=='__main__':
    checks=feasible=brutes=0
    for n in range(1,7):
        es=list(combinations(range(n),2))
        for mask in range(1<<len(es)):
            E={e for j,e in enumerate(es) if mask>>j&1}
            opt,c=parts_formula(n,E)
            if opt is None:continue
            checks+=1;feasible+=c
            if n<=5:
                assert opt==brute(n,E),(n,E,opt,brute(n,E));brutes+=1
    print('Labelled subcubic graphs n<=6:',checks,'admissible external matchings checked:',feasible)
    print('Exact formula vs exhaustive proper clique partition n<=5:',brutes)
    E,out=cube();print('Cube port assignment counts:',out)
    V=A=0
    for m in range(3,9):
        v,a=clause_graph(m,E);V+=v;A+=a
    print('Six full clause graphs: vertices',V,'nonbridge edge checks',A)
