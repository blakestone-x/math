"""Independent polygon and incidence scan. Python 3, assertions required."""
from itertools import combinations, permutations
from collections import Counter
from math import comb
from fractions import Fraction as F
assert __debug__
def pair(a,b):return tuple(sorted((a,b)))
def cross(P,Q):
    a,b=sorted(P);c,d=sorted(Q)
    return len({a,b,c,d})<4 or (a<c<b)!=(a<d<b)
def diam(r):return {(a,a+1) for a in range(1,5)}|{(6,7),(0,r)}
def base(r):
    a=[1,3,5,6,2,4,7]
    a.insert(a.index(r+1),0)
    return a
def gapcheck(r):
    D=diam(r);V=range(8)
    count=0;cuts=0
    for rest in permutations(range(1,8)):
        a=(0,)+rest
        index={v:2*j for j,v in enumerate(a)}
        def to(p):return tuple(index[v] for v in p)
        if not all(cross(to(p),to(q)) for p,q in combinations(D,2)):continue
        count+=1
        for j,k in combinations(range(8),2):
            if not all(cross((2*j+1,2*k+1),to(p)) for p in D):continue
            cuts+=1
            # Normalize by path reversal, swapping twin leaves if needed, and cyclic reflection.
            s=[(a[z],a[(z+1)%8]) for z in (j,k)]
            keep=[x for x in V if len([p for p in D if x in p])>=2]
            P=next(x for x in keep if sum(x in p for p in D)==3)
            ray=sorted([sum(e)-P for e in D if P in e],key=lambda v:(index[v]-index[P])%16)
            leaf=ray[1]
            assert sum(leaf in p for p in D)==1
            leaves=set(range(6))-{leaf}
            for start in leaves:
                if sum(start in p and leaf not in p for p in D)!=1:continue
                path=[start]
                while len(path)<5:
                    path.append(next(v for v in leaves if v not in path and pair(path[-1],v) in D))
                done=False
                for a6,a7 in ((6,7),(7,6)):
                    mapping={v:i for i,v in enumerate([leaf]+path+[a6,a7])}
                    if {pair(mapping[p],mapping[q]) for p,q in s}!={(2,6),(1,7)}:continue
                    H=[mapping[v] for v in a]
                    expect=base(mapping[P])
                    if any([H[(H.index(1)+u*d)%8] for u in V]==expect for d in (-1,1)):
                        done=True;break
                if done:break
            assert done
    return count,cuts
def compositions(n,k):
    if k==1:
        yield [n];return
    for v in range(n+1):
        for w in compositions(n-v,k-1):yield [v]+w
def get_marks(A,D,X,Y):
    def lift(x):return tuple(A.index(y) for y in x)
    for p in combinations(range(8),2):
        if p in D or not cross(lift(p),lift((X[0],Y[0]))):continue
        for q in D:
            if cross(lift(p),lift(q)):continue
            w,x,y,z=sorted(p+q,key=A.index)
            if not {pair(w,y),pair(x,z)}<=D:break
        else:yield p
def run(c):
    g=8+c;V=range(19);R=range(8)
    out=Counter();hi=Counter()
    for r in (2,3,4):
      D=diam(r)
      for length in range(1,c):
        X=list(range(8,8+length));Y=list(range(8+length,g))
        H=base(r)
        H[H.index(6)+1:H.index(6)+1]=X;H.extend(Y)
        pre={v:H[k-1] for k,v in enumerate(H)}
        nxt={v:k for k,v in pre.items()}
        M=set(get_marks(H,D,X,Y));assert len(M)==4
        arms={(6,Y[0]),(2,Y[-1]),(7,X[0]),(1,X[-1])}
        for hops in combinations(range(c-2),length-1):
            # Monotone cells with fixed shore sizes, no birth labels.
            cuts=set()
            for j in range(c-1):
                i=sum(z<j for z in hops)
                cuts.add((X[i],Y[j-i]))
            fixed=D|M|arms|cuts|{(5,g),(6,g),(4,g+1),(7,g+1)}
            hn={v:{sum(e)-v for e in fixed if v in e} for v in V}
            blocked={}
            for v in H:
                high=hn[v]&set(H)
                assert sum(nxt[z] not in high for z in high)==1
                end=set()
                for z in high:
                    for step in (pre,nxt):
                        w=step[z]
                        if w in high:continue
                        end.add(w)
                        if w==0 and v>=8:end.add(step[w])
                blocked[v]=end
            for freq in compositions(9-c,7):
                high={v:hn[v].copy() for v in V}
                E=set(range(g,19));singles=set(range(g+2,19))
                lists=[[] for _ in R];j=g+2
                for u,k in enumerate(freq,1):
                    for w in range(j,j+k):
                        lists[u].append(w);high[w].add(u);high[u].add(w)
                    j+=k
                assert j==19 and sum(map(len,high.values()))==52
                C=set()
                for v in H:
                    for w in blocked[v]:
                        if v<w and v in blocked[w]:C.add((v,w))
                for w in E:
                    for u in high[w]:
                        for step in (pre,nxt):
                            v=step[u]
                            if v in high[w]:continue
                            C.add((v,w))
                            if v==0:C.add((step[v],w))
                C.add((g,g+1))
                # Rebuild left and right ends using neighbor incidences alone.
                for u in R:
                    contacts=high[u]-{sum(e)-u for e in D if u in e}
                    left=contacts & set(H) & high[pre[u]]
                    right=contacts & set(H) & high[nxt[u]]
                    assert len(left)<=1 and len(right)<=1
                    before=(contacts&E)&high[pre[u]]
                    after=(contacts&E)&high[nxt[u]]
                    row=list(left)+list(before)+lists[u]+list(after)+list(right)
                    assert len(row)==len(contacts) and set(row)==contacts,(r,c,u,row,contacts)
                    if len(row)<2:continue
                    for target in V:
                        line=[v for v in row if v not in high[target]]
                        if target==pre[u]:line=line[1:]
                        elif target==nxt[u]:line=line[:-1]
                        else:line=line[1:-1]
                        for v in line:C.discard(pair(v,target))
                hi[len(C)]+=1
                for subset in combinations(C,20):
                    ties={v:{sum(e)-v for e in subset if v in e} for v in (0,r-1,r+1)}
                    eligible=singles if c>2 else set(range(8,19))
                    a=eligible&high[r-1]&ties[0]&ties[r+1];b=eligible&high[r+1]&ties[0]&ties[r-1]
                    if a and b:
                        assert not a&b
                        out['opposition']+=1
                    else:
                        assert c==2 and {(1,6),(2,7),(g,g+1)}<=set(subset)
                        out['ratios']+=1
    total=sum(hi.values())
    assert total==3*(2**(c-2))*comb(15-c,6)
    print(c,total,max(hi),hi[20],hi[21],out['opposition'],out['ratios'])
if __name__=='__main__':
    print('orders/cuts by initial fan',*[gapcheck(r) for r in (2,3,4)])
    assert F(2,3)>F(816,1000)**2 and F(1,3)>F(577,1000)**2
    assert (2-F(518,1000)**2)**2<3
    assert F(518*2155,1393*1000)<F(81,100)
    for c in range(2,10):run(c)
