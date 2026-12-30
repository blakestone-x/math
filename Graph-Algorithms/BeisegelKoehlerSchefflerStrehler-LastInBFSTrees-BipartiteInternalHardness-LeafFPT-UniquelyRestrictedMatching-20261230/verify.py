from itertools import permutations,product,combinations
from collections import deque

def urm(A,B,E):
    # Independent exhaustive fixed-size submatrix perfect matching count.
    for q in range(min(A,B),0,-1):
        for aa in combinations(range(A),q):
            for bb in combinations(range(B),q):
                cnt=0
                for pp in permutations(bb):
                    if all((a,b) in E for a,b in zip(aa,pp)):
                        cnt+=1
                        if cnt>1: break
                if cnt==1: return q
    return 0

def bfsopt(G,r):
    ds={r:0}; Q=deque([r])
    while Q:
        u=Q.popleft()
        for v in G[u]:
            if v not in ds:ds[v]=ds[u]+1;Q.append(v)
    assert len(ds)==len(G)
    L=[[v for v in G if ds[v]==i] for i in range(max(ds.values())+1)]
    # Exhaustive queue-compatible layer permutation dynamic program,
    # recurrence computes internal count, min/max leaves follow by n subtraction.
    d={(r,): (0,0)}
    transitions=0
    for i in range(len(L)-1):
        dd={}
        perms=list(permutations(L[i+1]))
        for p,(lo,hi) in d.items():
            f={v:min(j for j,u in enumerate(p) if u in G[v]) for v in L[i+1]}
            t={v:max(j for j,u in enumerate(p) if u in G[v]) for v in L[i+1]}
            c=len(set(t.values()))
            for s in perms:
                if any(f[u]>f[v] for u,v in zip(s,s[1:])):continue
                transitions+=1
                old=dd.get(s,(10**9,-1))
                dd[s]=(min(old[0],lo+c),max(old[1],hi+c))
        d=dd
    return min(x[0] for x in d.values()),max(x[1] for x in d.values()),transitions,L

def graph(A,B,E,h=1):
    G={0:set()}
    def edge(u,v):G.setdefault(u,set()).add(v);G.setdefault(v,set()).add(u)
    for c in range(h):
        for a in range(A):edge(0,(c,'A',a))
        for a,b in E:edge((c,'A',a),(c,'B',b))
    return G

count=roots=trans=0
maxleaf_width=0
for A,B in [(1,1),(1,2),(2,2),(2,3),(3,2),(3,3)]:
    P=list(product(range(A),range(B)))
    for mask in range(1,1<<len(P)):
        E={x for j,x in enumerate(P) if mask>>j&1}
        if len({a for a,b in E})<A or len({b for a,b in E})<B:continue
        m=urm(A,B,E)
        latest=max(len({max(p.index(a) for a in range(A) if (a,b) in E) for b in range(B)}) for p in permutations(range(A)))
        assert latest==m
        count+=1
        G=graph(A,B,E)
        for r in G:
            lo,hi,T,L=bfsopt(G,r)
            assert len(G)-hi>=max(map(len,L))
            assert hi<=4*(m+1)
            if r==0:assert hi==1+m
            roots+=1;trans+=T;maxleaf_width+=1

# Complement equality blocks, all label assignments on row/column length <= 4.
complement_cases=0
for A,B in [(3,3),(3,4),(4,3),(4,4)]:
    for x in product(range(2),repeat=A):
        for y in product(range(2),repeat=B):
            E={(i,j) for i in range(A) for j in range(B) if x[i]!=y[j]}
            assert urm(A,B,E)<=2
            complement_cases+=1
# Three labels are necessary to test all distinct possibilities, include all 3x3.
for x in product(range(3),repeat=3):
    for y in product(range(3),repeat=3):
        E={(i,j) for i in range(3) for j in range(3) if x[i]!=y[j]}
        assert urm(3,3,E)<=2
        complement_cases+=1
# Lower-sublevel triangular blocks with two replicas each.
tri_cases=0
for R in range(1,5):
    E={(i,j) for i in range(2*R) for j in range(2*R) if i//2>=j//2}
    # Direct triangular witness exhaustive for R+1: no matching with that size.
    assert urm(2*R,2*R,E)==R
    tri_cases+=1

# Two-copy graph exact diagnostics: every noncentral root, normal-copy bound
# is implied by complete layer order and last-parent computations.
copy_graphs=copy_roots=copy_trans=0
A=B=2
P=list(product(range(A),range(B)))
for mask in range(1,1<<len(P)):
    E={x for j,x in enumerate(P) if mask>>j&1}
    if len({a for a,b in E})<A or len({b for a,b in E})<B:continue
    m=urm(A,B,E);G=graph(A,B,E,2)
    copy_graphs+=1
    for r in G:
        lo,hi,T,L=bfsopt(G,r)
        assert len(G)-hi>=max(map(len,L))
        if r==0:assert hi==1+2*m
        else:assert hi<=1+m+4*(m+1)
        copy_roots+=1;copy_trans+=T
print('PASS bipartite unique-perfect-matching versus latest-neighbor permutations:',count)
print('PASS rooted BFS orders/layer width and internal bounds:',roots,'DP arcs:',trans)
print('PASS complement-equality block cases:',complement_cases)
print('PASS strict lower-sublevel block cases:',tri_cases)
print('PASS two-copy graphs:',copy_graphs,'roots:',copy_roots,'DP arcs:',copy_trans)
