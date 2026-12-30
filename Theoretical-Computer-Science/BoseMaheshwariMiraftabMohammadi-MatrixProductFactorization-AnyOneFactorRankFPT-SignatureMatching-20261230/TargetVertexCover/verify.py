"""Small exhaustive check of vertex-cover signature construction, no ILP needed."""
import itertools
from collections import defaultdict

def bits(x):
    while x:
        b=x&-x;yield b.bit_length()-1;x^=b

def graph_list(n):
    E=list(itertools.combinations(range(n),2))
    for m in range(1<<len(E)):
        a=[0]*n
        for j in bits(m):
            u,v=E[j];a[u]|=1<<v;a[v]|=1<<u
        yield tuple(a)

def prod(A,B):
    C=[];n=len(A)
    for row in A:
        z=0
        for w in bits(row):
            if z&B[w]:return None
            z|=B[w]
        C.append(z)
    if any(C[v]>>v&1 or any(not(C[w]>>v&1) for w in bits(C[v])) for v in range(n)):return None
    return tuple(C)

def minimum_cover(A):
    n=len(A);full=(1<<n)-1
    return min((S for S in range(1<<n) if all(not(A[v]&(full^S)) for v in bits(full^S))),key=int.bit_count)

def dot_row(row,Mat):
    vals=[0]*len(Mat)
    for j in bits(row):
        for k in bits(Mat[j]):vals[k]+=1
    return tuple(vals)

def candidate(A,S):
    n=len(A);active=sum(1<<u for u in range(n) if A[u]); O=list(bits(active&~S)); S=list(bits(active&S)); k=len(S)
    if not active:return True
    at=[sum((1<<j) for j,s in enumerate(S) if A[v]>>s&1) for v in O]
    itarget=[tuple(a>>j&1 for j in range(k)) for a in at]
    starget=tuple(sum(1<<j for j,s in enumerate(S) if A[v]>>s&1) for v in S)
    for B0,C0 in itertools.product(graph_list(k),repeat=2):
        bc=[[sum(B0[u]>>w&1 and C0[w]>>v&1 for w in range(k)) for v in range(k)] for u in range(k)]
        if any(bc[u][v]>(starget[u]>>v&1) for u in range(k) for v in range(k)):continue
        pairs=[(b,c,rho) for b in range(1<<k) for c in range(1<<k) if not b&c
               for rho in range(3) if (rho==0 and b and c or rho==1 and c or rho==2 and b)]
        for labels in itertools.product(pairs,repeat=len(O)):
            if any(b&cc for b,c,rho in labels for bb,cc,rr in labels):continue
            if any(bc[u][v]+sum((b>>u&1) and (c>>v&1) for b,c,rho in labels)!=(starget[u]>>v&1)
                   for u in range(k) for v in range(k)):continue
            # Group identical base labels with same target attachment.
            groups=defaultdict(list)
            for i,(b,c,rho) in enumerate(labels):groups[(at[i],b,c,rho)].append(i)
            T=list(groups);q=len(T)
            sig_lists=[]
            for t,(a,b,c,rho) in enumerate(T):
                target=tuple(a>>j&1 for j in range(k))
                allowed=sum(1<<t2 for t2,(_,_,_,rr) in enumerate(T) if rho==rr and rr!=0)
                local=[]
                for mask in range(1<<q):
                    if mask&~allowed:continue
                    d=mask if rho==1 else 0;e=mask if rho==2 else 0
                    m1=dot_row(b,C0);m2=dot_row(c,B0)
                    if tuple(m1[j]+sum(T[z][2]>>j&1 for z in bits(d)) for j in range(k))!=target:continue
                    if tuple(m2[j]+sum(T[z][1]>>j&1 for z in bits(e)) for j in range(k))!=target:continue
                    if not b and not d or not c and not e:continue
                    local.append(mask)
                if not local:break
                sums={(0,)*q}
                for _ in groups[T[t]]:
                    sums={tuple(z[i]+(mask>>i&1) for i in range(q)) for z in sums for mask in local}
                sig_lists.append([x for x in sums if x[t]%2==0])
            if len(sig_lists)!=q:continue
            for Z in itertools.product(*sig_lists):
                # Different categories have disjoint supports; same-category equality handles
                # either B or C separately, and category N has only zeros.
                if all(Z[i][j]==Z[j][i] for i in range(q) for j in range(i)):return True
    return False

def run():
    instances=yes=0
    for n in range(1,6):
        G=list(graph_list(n)); achievable=set()
        for B,C in itertools.product(G,repeat=2):
            A=prod(B,C)
            if A is not None:achievable.add(A)
        for A in G:
            S=minimum_cover(A)
            if n==5 and S.bit_count()>2:continue
            got=candidate(A,S); exp=A in achievable
            assert got==exp,(A,S,got,exp)
            instances+=1;yes+=got
        print(f"n<={n}: {instances} targets, {yes} accepted",flush=True)
    print("ALL EXACT CHECKS PASSED")
if __name__=='__main__':run()
