"""Exact finite checks of the five-vertex-leafage reduction and local interval DP."""
from itertools import combinations,product
from random import Random
R=Random(91815500)

def mask(ids):
    return sum(1<<x for x in ids)

def minimal_cover(sets,target):
    covered=0
    for s in sets:covered|=s
    if covered!=target:return False
    for i,s in enumerate(sets):
        other=0
        for j,t in enumerate(sets):
            if j!=i:other|=t
        if not(s&~other):return False
    return True

def subtree_instance(p,N,edges):
    groups=[]
    for i in range(p):groups.append((i,))
    for i,j in combinations(range(p),2):groups.append((i,j))
    vals=[]
    for g in groups:
        if len(g)==1:vals.append([(a,) for a in range(N+1)])
        else:vals.append(sorted(edges[g]))
    if any(not x for x in vals):return None
    C=sum(map(len,vals));M=C+2;L=p*M*N+C+5;K=len(groups)*(L-1)+p*M*N+len(groups)
    ptr=1
    private=[]
    for _ in groups:
        private.append(tuple(range(ptr,ptr+L)));ptr+=L
    cmp=[]
    for i in range(p):
        cmp.append((tuple(range(ptr,ptr+M*N)),tuple(range(ptr+M*N,ptr+2*M*N))));ptr+=2*M*N
    cand=[];cgroup=[]
    for j,g in enumerate(groups):
        for a in vals[j]:
            ids=[0,private[j][0]]
            for i,x in zip(g,a):
                plus,minus=cmp[i]
                ids+=list(plus[:M*x])+list(minus[:M*(N-x)])
            cand.append(mask(ids));cgroup.append(j)
    # Actual node-to-subtree incidence of all vertices, used to verify maximal cliques.
    allsets=cand+[1]+[mask(P) for P in private]+[1<<x for P in private for x in P[1:]]+[1<<x for pair in cmp for A in pair for x in A]
    node_cliques=[0]*ptr
    for i,s in enumerate(allsets):
        while s:
            bit=s&-s;s-=bit
            node_cliques[bit.bit_length()-1]|=1<<i
    # Unique singleton nodes are automatically maximal; explicitly check every first marker.
    subset_checks=0
    for P in private:
        Q=node_cliques[P[0]]
        for j,T in enumerate(node_cliques):
            if j!=P[0]:
                assert Q&~T;subset_checks+=1
    target=(1<<ptr)-1;opt=0;checked=0
    for h in range(1<<C):
        checked+=1
        A=[s for j,s in enumerate(cand) if h>>j&1];cover=0
        for s in A:cover|=s
        local=[]
        if not A:local.append(1)
        for P in private:
            if cover>>P[0]&1:local += [1<<x for x in P[1:]]
            else:local.append(mask(P))
        for pair in cmp:
            for B in pair:
                local += [1<<x for x in B if not(cover>>x&1)]
        # Every local choice has a private node in this canonical completion.
        localcover=0
        for s in local:localcover|=s
        assert cover|localcover==target
        # Verify candidate minimality with actual bitset-covered private nodes.
        ok=True
        for i,s in enumerate(A):
            other=localcover
            for j,t in enumerate(A):
                if i!=j:other|=t
            if not(s&~other):ok=False;break
        if ok:opt=max(opt,len(A)+len(local))
    return opt,K,checked,subset_checks

def brute_intervals(m,intervals):
    target=(1<<m)-1
    a=[mask(range(l-1,r)) for l,r in intervals]
    best=-1
    for x in range(1<<len(a)):
        if x.bit_count()<=best:continue
        if minimal_cover([s for i,s in enumerate(a) if x>>i&1],target):best=x.bit_count()
    return best

def interval_dp(m,intervals):
    if m==0:return 0
    A=sorted(set(intervals))
    states={}
    for i,(l,r) in enumerate(A):
        if l==1:states[(-1,i)]=1
    best=-1
    for i,(l,r) in enumerate(A):
        for (prev,j),value in list(states.items()):
            if j!=i:continue
            rp=A[prev][1] if prev>=0 else 0
            if r==m and max(l,rp+1)<=r:best=max(best,value)
            for k in range(i+1,len(A)):
                ll,rr=A[k]
                if ll>l and rr>r and ll<=r+1 and max(l,rp+1)<=min(r,ll-1):
                    states[(i,k)]=max(states.get((i,k),-1),value+1)
    return best

total=cliques=cases=yes=no=0
for run in range(36):
    p=2 if run<8 else 3; N=1
    edges={(i,j):{(a,b) for a,b in product(range(N+1),repeat=2) if R.random()<.43} for i,j in combinations(range(p),2)}
    if any(not E for E in edges.values()):continue
    truth=any(all((v[i],v[j]) in edges[(i,j)] for i,j in combinations(range(p),2)) for v in product(range(N+1),repeat=p))
    opt,K,t,c=subtree_instance(p,N,edges)
    assert (opt>=K)==truth
    total+=t;cliques+=c;cases+=1;yes+=truth;no+=not truth
print('reduction instances:',cases,'yes:',yes,'no:',no)
print('candidate-subset completions:',total)
print('actual marker-clique maximality checks:',cliques)
for run in range(600):
    m=R.randint(0,8)
    A=[tuple(sorted((R.randint(1,m),R.randint(1,m)))) for _ in range(R.randint(0,10))] if m else []
    assert interval_dp(m,A)==brute_intervals(m,A),(m,A)
print('interval-cover DP instances:',600)
print('PASS')
