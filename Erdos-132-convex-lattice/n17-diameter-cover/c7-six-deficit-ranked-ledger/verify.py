"""Exact necessary six-deficit offset ledger; no third-party dependencies."""
from itertools import permutations,product
from fractions import Fraction as Q
from collections import Counter
def canon(x):
    return min(y[i:]+y[:i] for y in (x,x[::-1]) for i in range(7))
def ws(d):
    return sorted({canon(x) for x in permutations(tuple(range(6))+(d,))})
def pair_types(w):
    return tuple(sorted(set(tuple(sorted((a,b))) for a,b in zip(w,w[1:]+w[:1]))))
def hull(d):
    M=[1+(j==d) for j in range(6)]
    return [p for p in product(range(3),repeat=6) if tuple(sorted(p))==p and sum(a*b for a,b in zip(p,M))<6]
def ledger(word,d):
    E=pair_types(word);n=len(E)
    lo=[[i for i,(a,b) in enumerate(E) if i<j and a<=p and b<=q] for j,(p,q) in enumerate(E)]
    out=set()
    for u in hull(d):
        for novel in range(7):
            C=[]
            for a,b in E:
                row=[k+int(k>=novel) for k in range(6) if u[a]+u[k]>=2 and u[b]+u[k]>=2]
                if novel==6 or (u[a]+u[novel]>=2 and u[b]+u[novel]>=2):row.append(novel)
                if not row:break
                C.append(sorted(row,reverse=True))
            if len(C)!=n:continue
            v=[-1]*n
            def go(i):
                if i==n:
                    out.add((novel,tuple(v)));return
                m=min([7]+[v[j] for j in lo[i]])
                for q in C[i]:
                    if q<m:
                        v[i]=q;go(i+1)
            go(0)
    return out
def ineqs(E,n,V):
    out={}
    def add(pair,b):
        z=[0]*6
        for k,v in pair:z[k]+=v
        z=tuple(z)
        out[z]=max(out.get(z,b),b)
    add(((0,1),),Q(0))
    for i in range(5):add(((i,-1),(i+1,1)),Q(0))
    add(((5,-1),),Q(-1,3));add(((5,1),),Q(1,5))
    for (a,b),j in zip(E,V):
        hi=(n if n<6 else None) if j==n else j-(j>n)
        lo=(n-1 if n>0 else None) if j==n else j-(j>n)
        if hi is not None:
            add(((a,1),(hi,1)),Q(1,3));add(((b,1),(hi,1)),Q(1,3))
            if hi<=b and a<b:add(((b,1),),Q(1,5))
            if hi<b and a==b:add(((b,1),),Q(1,5))
        if lo is not None:
            add(((a,-2),(lo,-1)),Q(-2,3))
            if lo>=a and a<b:add(((a,-1),),Q(-1,5))
            if lo>a and a==b:add(((a,-1),),Q(-1,5))
    for i,(a,b) in enumerate(E):
        for j,(c,d) in enumerate(E):
            if i!=j and a<=c and b>=d and V[i]<=V[j]:
                add(((a,1),(b,1),(c,-1),(d,-1)),Q(0))
    return tuple(sorted(out.items(),key=str))
FARKAS= [(1, (0, 1, 2, 1, 5, 3, 4), 4, (6, 5, 5, 4, 4, 3), ((15, 2, 23), (22, 5, 23), (23, 4, 23), (24, 6, 23), (26, 2, 23), (30, 4, 23))), (1, (0, 1, 2, 1, 5, 3, 4), 5, (6, 5, 5, 4, 4, 3), ((6, 1, 6), (22, 1, 6), (24, 1, 6), (26, 1, 3), (28, 1, 6))), (1, (0, 1, 2, 1, 5, 3, 4), 6, (6, 5, 5, 4, 4, 3), ((5, 1, 7), (15, 1, 7), (22, 1, 7), (24, 1, 7), (26, 2, 7), (29, 1, 7))), (1, (0, 2, 1, 1, 5, 3, 4), 4, (6, 5, 6, 5, 4, 4, 3), ((17, 2, 23), (24, 5, 23), (26, 4, 23), (27, 6, 23), (29, 2, 23), (35, 4, 23))), (1, (0, 2, 1, 1, 5, 3, 4), 5, (6, 5, 6, 5, 4, 4, 3), ((17, 2, 27), (24, 5, 27), (26, 2, 9), (28, 10, 27), (31, 4, 27))), (1, (0, 2, 1, 1, 5, 3, 4), 6, (6, 5, 6, 5, 4, 4, 3), ((16, 2, 27), (23, 5, 27), (25, 2, 9), (27, 10, 27), (30, 4, 27))), (2, (0, 2, 1, 2, 5, 3, 4), 4, (6, 5, 5, 4, 4, 3), ((15, 2, 23), (22, 5, 23), (23, 6, 23), (25, 2, 23), (26, 4, 23), (30, 4, 23)))]
proof={(d,w,n,V):p for d,w,n,V,p in FARKAS}
assert len(proof)==len(FARKAS)==7
visited=set()
for d in range(6):
    words=ws(d); before=0; kept=0; good=set(); rejected=0; gaps=Counter()
    for w in words:
        E=pair_types(w)
        for novel, V in sorted(ledger(w,d)):
            before+=1
            p=proof.get((d,w,novel,V))
            if p:
                R=ineqs(E,novel,V);M=[1+(i==d) for i in range(6)]
                assert sum(Q(i,j) for _,i,j in p)==1
                assert len({r for r,_,_ in p})==len(p)
                assert all(0<=r<len(R) and i>0 and j>0 for r,i,j in p)
                U=[sum(Q(i,j)*R[r][0][k] for r,i,j in p) for k in range(6)]
                B=sum(Q(i,j)*R[r][1] for r,i,j in p)
                assert all(a<=B*b for a,b in zip(U,M))
                visited.add((d,w,novel,V));rejected+=1
            else:
                kept+=1;good.add(w)
                i,j=[j for j,k in enumerate(w) if k==d]
                gaps[min(j-i,7-(j-i))]+=1
                if d==5: print('repeat max',tuple(i+1 for i in w),novel,V)
    print('rank',d+1,'words',len(words),'hull',len(hull(d)),'before',before,'reject',rejected,
          'keep',kept,'retained words',len(good),'separations',sorted(gaps.items()))
assert visited==proof.keys()
