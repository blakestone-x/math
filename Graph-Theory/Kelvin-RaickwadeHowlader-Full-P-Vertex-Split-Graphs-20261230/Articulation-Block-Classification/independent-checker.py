from functools import lru_cache
from itertools import combinations
def comps(adj,s):
    ans=[]
    while s:
        todo=s&-s;c=0
        while todo:
            v=todo&-todo;todo^=v
            if c&v:continue
            c|=v;todo|=adj[v.bit_length()-1]&s&~c
        ans.append(c);s^=c
    return ans
def direct(adj,s):
    # Hall on bipartite double cover, equivalent to fractional PM.
    t=s
    while t:
        nei=0;v=t
        while v:
            b=v&-v;v^=b;nei|=adj[b.bit_length()-1]&s
        if nei.bit_count()<t.bit_count():return False
        t=(t-1)&s
    return True
def run(n):
    ed=list(combinations(range(n),2));valid=positive=queries=0
    for e in range(1<<len(ed)):
        a=[0]*n
        for k,(i,j) in enumerate(ed):
            if e>>k&1:a[i]|=1<<j;a[j]|=1<<i
        @lru_cache(None)
        def classify(s):
            nonlocal queries
            queries+=1
            if not s:return True,True
            if s.bit_count()==1:return True,False
            cs=comps(a,s)
            if len(cs)>1:
                z=[classify(c) for c in cs]
                return all(x for x,y in z),all(y for x,y in z)
            for i in range(n):
                if not (s>>i&1):continue
                v=1<<i;cs=comps(a,s^v)
                if len(cs)>1:
                    # Class hereditary iff v-branches belong; true for one-vertex gluing.
                    h=[classify(c|v) for c in cs]
                    if not all(x for x,y in h):return False,False
                    return True,any(h[k][1] and all(classify(c)[1] for j,c in enumerate(cs) if j!=k) for k in range(len(cs)))
            vs=[i for i in range(n) if s>>i&1];m=len(vs)
            degrees=[(a[i]&s).bit_count() for i in vs]
            if all(d==m-1 for d in degrees):return True,True
            cr=sum(degrees)//2-m+1
            if cr==1:return True,True
            if cr!=2:return False,False
            # theta: inspect parity of endpoint paths directly.
            x,y=[i for i in vs if (a[i]&s).bit_count()==3];counts=[]
            ns=a[x]&s
            while ns:
                b=ns&-ns;ns^=b;prev=x;curr=b.bit_length()-1;length=1
                while curr!=y:
                    nxt=((a[curr]&s)&~(1<<prev)).bit_length()-1
                    prev,curr=curr,nxt;length+=1
                counts.append(length+1)
            return True,any(c%2==0 for c in counts)
        s=(1<<n)-1;ok,res=classify(s)
        if ok:
            valid+=1;positive+=res
            assert res==direct(a,s),(n,e,res)
    print(n,1<<len(ed),valid,positive,queries)
if __name__=='__main__':
    for n in range(1,7):run(n)
