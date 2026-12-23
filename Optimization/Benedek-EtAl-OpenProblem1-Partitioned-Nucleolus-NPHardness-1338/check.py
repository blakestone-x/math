# Supplementary exact coalitionwise replay. Pure Python integer Hungarian and
# brute source b-matching subsets. This does not compute the nucleolus itself.
import itertools, random
rng=random.Random(1338)
def maxassign(w):
    n=len(w)
    if not n:return 0
    # Standard primal-dual Hungarian for square minimization, negate weights.
    u=[0]*(n+1);v=[0]*(n+1);p=[0]*(n+1);way=[0]*(n+1)
    for i in range(1,n+1):
        p[0]=i;j0=0;mn=[10**12]*(n+1);used=[False]*(n+1)
        while True:
            used[j0]=True;i0=p[j0];delta=10**12;j1=0
            for j in range(1,n+1):
                if used[j]:continue
                cur=-w[i0-1][j-1]-u[i0]-v[j]
                if cur<mn[j]:mn[j]=cur;way[j]=j0
                if mn[j]<delta:delta=mn[j];j1=j
            for j in range(n+1):
                if used[j]:u[p[j]]+=delta;v[j]-=delta
                else:mn[j]-=delta
            j0=j1
            if p[j0]==0:break
        while True:
            j1=way[j0];p[j0]=p[j1];j0=j1
            if j0==0:break
    return sum(w[p[j]-1][j-1] for j in range(1,n+1))
def brute_b(edges,b,S):
    E=[(i,j,w) for i,j,w,o in edges if i in S and j in S];best=0
    for mask in range(1<<len(E)):
        d=[0]*len(b);val=0
        for k,(i,j,w) in enumerate(E):
            if mask>>k&1:d[i]+=1;d[j]+=1;val+=w
        if all(d[i]<=b[i] for i in S):best=max(best,val)
    return best
def transformed(edges,b,A,S):
    vertices=[];weight={};side={}
    for i in S:
        for k in range(b[i]):
            c=('c',i,k);vertices.append(c);side[c]=(i in A)
    for k,(i,j,w,o) in enumerate(edges):
        if o not in S:continue
        a=('r',k,i);z=('r',k,j)
        vertices.extend((a,z));side[a]=(i not in A);side[z]=(j not in A)
        weight[a,z]=weight[z,a]=w
        for h in range(b[i]):
            c=('c',i,h)
            if c in side:weight[c,a]=weight[a,c]=w
        for h in range(b[j]):
            c=('c',j,h)
            if c in side:weight[c,z]=weight[z,c]=w
    left=[i for i in vertices if side[i]];right=[i for i in vertices if not side[i]]
    # Max matching by padded assignment with zero entries for absent arcs.
    m=max(len(left),len(right))
    mat=[[weight.get((left[i],right[j]),0) if i<len(left) and j<len(right) else 0 for j in range(m)] for i in range(m)]
    match=maxassign(mat)
    # Directed permutation must forbid absent arcs, not fill them with zero.
    neg=-1-sum(weight.values())
    cycle=maxassign([[weight.get((i,j),0 if i==j else neg) for j in vertices] for i in vertices])
    complete=maxassign([[weight.get((i,j),0) for j in vertices] for i in vertices])
    return match,cycle,complete
checks=0;graphs=0
for n in range(2,6):
    A=set(range(n//2)); B=set(range(n))-A
    for _ in range(35):
        edges=[(i,j,rng.randint(1,6),rng.choice((i,j))) for i in A for j in B if rng.random()<0.7]
        b=[rng.randint(1,3) for i in range(n)];graphs+=1
        for mask in range(1<<n):
            S={i for i in range(n) if mask>>i&1}
            expected=brute_b(edges,b,S)+sum(w for i,j,w,o in edges if o in S)
            mat,perm,complete=transformed(edges,b,A,S)
            assert mat==expected and perm==complete==2*expected,(edges,b,S,expected,mat,perm,complete)
            checks+=1
print("PASS",graphs,"weighted bipartite graphs;",checks,"all-coalition matching/sparse-permutation/zero-completed-permutation worth identities")
