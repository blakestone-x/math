"""Small exact checks for signed prefix counts and clipped-window tests."""
from collections import Counter
from itertools import product
from bisect import bisect_left

def words(n,q=2):
    return product(range(q),repeat=n)

def signed(n,k,q):
    scores=Counter()
    events=[(i,j) for j in range(n-k+1) for i in range(j)]
    for x in words(n,q):
        leaf=1-sum(x[i:i+k]==x[j:j+k] for i,j in events)
        for p in range(n+1):
            scores[x[:p]]+=leaf
    todo=[((),{ij:k for ij in events})]
    while todo:
        u,live=todo.pop()
        p=len(u)
        hist=Counter(live.values())
        assert scores[u]==q**(n-p)-sum(c*q**(n-p-d) for d,c in hist.items())
        if p==n: continue
        for a in range(q):
            next_live=live.copy()
            for j in range(max(0,p-k+1),min(n-k,p)+1):
                for i in range(j):
                    if (i,j) not in next_live: continue
                    if u[p-j+i]==a: next_live[i,j]-=1
                    else: del next_live[i,j]
            todo.append((u+(a,),next_live))
    return len(scores)

def gram_hash(u):
    h=1
    for a in u: h=h*2+a
    return h*0x4152&(1<<15)-1

def evaluate(y,k):
    m=max(0,len(y)-k+1)
    occ={}
    grams=[y[i:i+k] for i in range(m)]
    p=[0]
    for i,g in enumerate(grams):
        p.append(p[-1]^gram_hash(g))
        occ.setdefault(g,[]).append(i)
    counts=[[0]*(m+1) for _ in range(m+1)]
    for i in range(m):
        for j in range(m):
            counts[i+1][j+1]=counts[i+1][j]+counts[i][j+1]-counts[i][j]+(i<j and grams[i]==grams[j])
    cases=0
    for lo in range(len(y)+1):
        for hi in range(lo,len(y)+1):
            for lit in ((),(0,),(1,),(0,1)):
                w=y[:lo]+lit+y[hi:]
                for N in {len(w),max(0,len(w)-1),max(0,lo+len(lit)-1)}:
                    x=w[:N]
                    ranges=[]
                    external=set(range(len(x)-k+1))
                    h=0
                    for u,a,b in [(0,0,lo),(lo+len(lit),hi,len(y))]:
                        end=a+min(b-a,max(0,len(x)-u))-k+1
                        if end<=a: continue
                        ranges.append((a,end))
                        h^=p[end]^p[a]
                        external.difference_update(range(u,u+end-a))
                    good=not any(counts[b][d]-counts[a][d]-counts[b][c]+counts[a][c] for a,b in ranges for c,d in ranges)
                    seen=set()
                    for j in external:
                        g=x[j:j+k]
                        starts=occ.get(g,())
                        if g in seen or any(bisect_left(starts,a)<bisect_left(starts,b) for a,b in ranges): good=False
                        h^=gram_hash(g)
                        seen.add(g)
                    allgrams=[x[j:j+k] for j in range(len(x)-k+1)]
                    assert good==(len(set(allgrams))==len(allgrams))
                    for g in allgrams: h^=gram_hash(g)
                    assert h==0
                    cases+=1
    return cases

if __name__=='__main__':
    print('Signed prefix scores checked',sum(signed(n,k,q) for q in (2,3) for n in range(1,8) for k in range(1,n+1)),flush=True)
    print('Window checks and XOR filters checked',sum(evaluate(y,k) for n in range(1,7) for y in words(n) for k in range(1,n+1)))
