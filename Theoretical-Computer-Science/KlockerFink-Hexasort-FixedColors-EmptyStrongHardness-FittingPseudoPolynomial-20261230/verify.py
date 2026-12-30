"""Exact finite diagnostics for marker reduction and type-transition quotient."""
from itertools import combinations
from random import Random
rng=Random(316227)

def partition3(A,B):
    A=tuple(sorted(A))
    def rec(a):
        if not a:return True
        for i,j in combinations(range(1,len(a)),2):
            if a[0]+a[i]+a[j]==B and rec(tuple(x for k,x in enumerate(a) if k not in (0,i,j))):return True
        return False
    return rec(A)

def marker_game(A,B):
    m=len(A)//3; M=m+1;t=2*(m*B*M+m+1);h=t-B*M-1
    seq=[h]*m+[M*a for a in A]+[1]*m
    states={(0,)*m}
    for x in seq:
        ns=set()
        for st in states:
            for i,a in enumerate(st):
                y=list(st);y[i]=0 if a+x>=t else a+x
                ns.add(tuple(sorted(y)))
        states=ns
    return (0,)*m in states

def concrete(st,adj,c,h,t):
    for x,a in enumerate(st):
        if a is not None:continue
        nxt=list(st); z=h
        for y in adj[x]:
            if st[y] is not None and st[y][0]==c:
                z+=st[y][1];nxt[y]=None
        nxt[x]=None if z>=t else (c,z)
        yield tuple(nxt)

def make_cover(adj):
    used=set()
    for u in range(len(adj)):
        if u in used:continue
        for v in sorted(adj[u]):
            if v not in used:
                used|={u,v};break
    return tuple(sorted(used))

def q_setup(adj,X,q):
    XI={x:i for i,x in enumerate(X)}
    ts={}
    for u in range(len(adj)):
        if u in XI:continue
        key=tuple(sorted(XI[v] for v in adj[u]))
        ts.setdefault(key,[]).append(u)
    keys=list(sorted(ts))
    return XI,keys,[ts[k] for k in keys]

def q_state(st,X,groups,q,t):
    full=tuple(st[x] for x in X)
    out=[]
    for T in groups:
        for c in range(q):
            hs=[st[y][1] for y in T if st[y] is not None and st[y][0]==c]
            out.append((len(hs),min(t,sum(hs))))
    return full,tuple(out)

def q_next(st,adj,X,XI,keys,groups,c,h,q,t):
    full,out=st
    for i,x in enumerate(X):
        if full[i] is not None:continue
        new=list(full);o=list(out);z=h
        for y in adj[x]:
            if y in XI:
                j=XI[y];v=full[j]
                if v is not None and v[0]==c:z=min(t,z+v[1]);new[j]=None
        for j,T in enumerate(keys):
            if i in T:
                a,b=o[j*q+c];z=min(t,z+b);o[j*q+c]=(0,0)
        new[i]=None if z>=t else (c,z)
        yield tuple(new),tuple(o)
    for j,T in enumerate(keys):
        if sum(out[j*q+cc][0] for cc in range(q))>=len(groups[j]):continue
        new=list(full);o=list(out);z=h
        for i in T:
            v=full[i]
            if v is not None and v[0]==c:z=min(t,z+v[1]);new[i]=None
        if z<t:
            a,b=o[j*q+c];o[j*q+c]=(a+1,min(t,b+z))
        yield tuple(new),tuple(o)

mc=0;my=0
for m in (1,2,3):
    for B in range(9,33):
        vals=[a for a in range(1,B) if B<4*a and 2*a<B]
        if not vals:continue
        for _ in range(180):
            A=[rng.choice(vals) for _ in range(3*m-1)]
            A.append(m*B-sum(A))
            if A[-1] not in vals:continue
            rng.shuffle(A)
            yes=partition3(A,B)
            assert yes==marker_game(A,B),(A,B)
            mc+=1;my+=yes
print('exact marker matching vs 3-partition:',mc,'yes:',my,'no:',mc-my)
qc=0;qs=0
for _ in range(600):
    n=rng.randrange(1,7);q=rng.randrange(1,4);t=rng.randrange(2,7)
    adj=[set() for _ in range(n)]
    for u,v in combinations(range(n),2):
        if rng.randrange(3)==0:adj[u].add(v);adj[v].add(u)
    X=make_cover(adj);XI,keys,groups=q_setup(adj,X,q)
    C={(None,)*n};Q={q_state(next(iter(C)),X,groups,q,t)}
    seq=[(rng.randrange(q),rng.randrange(1,t+1)) for _ in range(rng.randrange(1,9))]
    for c,h in seq:
        # For every concrete reachable state, verify its available quotient
        # successors coincide with abstract transition choices.
        Nc=set();Nq=set()
        for st in C:
            direct=set(concrete(st,adj,c,h,t));Nc.update(direct)
            proj={q_state(d,X,groups,q,t) for d in direct}
            predicted=set(q_next(q_state(st,X,groups,q,t),adj,X,XI,keys,groups,c,h,q,t))
            assert proj==predicted
            qs+=1
        for st in Q:Nq.update(q_next(st,adj,X,XI,keys,groups,c,h,q,t))
        C,Q=Nc,Nq
        assert Q=={q_state(st,X,groups,q,t) for st in C}
    assert bool(C)==bool(Q)
    assert ((None,)*n in C)==(q_state((None,)*n,X,groups,q,t) in Q)
    qc+=1
print('exact concrete vs abstract games:',qc)
print('statewise successor equalities:',qs)
