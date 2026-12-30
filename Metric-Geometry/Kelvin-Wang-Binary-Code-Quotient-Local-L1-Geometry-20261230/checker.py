from itertools import combinations
from math import comb
from fractions import Fraction

def w(x):return x.bit_count()
def codewords(m):
    seen=set()
    for x in range(1,1<<m):
        seen.add(frozenset((0,x)))
        for y in range(x+1,1<<m):
            seen.add(frozenset((0,x,y,x^y)))
    return sorted((C for C in seen if min(map(w,C-{0}))>=4),key=lambda C:tuple(sorted(C)))
def dist(x,C): return min(w(x^c) for c in C)
parity=folded_shells=0
for m in range(4,101):
    for j in range(1,m//2+1):
        # number of parity-pair cuts separating a shell-j pair
        assert j*(m-j)==comb(m,2)-comb(j,2)-comb(m-j,2)
        folded_shells+=1
        for k in range(2,m+1,2):
            odd=sum(comb(j,i)*comb(m-j,k-i) for i in range(1,min(j,k)+1,2) if k-i<=m-j)
            assert odd*m*(m-1)<=comb(m,k)*k*j*(m-j)
            if j==1:assert odd*m==comb(m,k)*k
            parity+=1
codes=fold_pairs=ball_pairs=shortcuts=0
for m in range(4,8):
    for C in codewords(m):
        codes+=1;d=min(map(w,C-{0}));s=min(x for x in C if w(x)==d)
        sub=[u for u in range(1<<m) if not u&~s]; reps=sorted({min(u,u^s) for u in sub})
        assert len(reps)==1<<(d-1) and len({min(u^c for c in C) for u in reps})==len(reps)
        for x,y in combinations(reps,2):
            v=x^y;assert dist(v,C)==min(w(v),d-w(v));fold_pairs+=1
        r=d//4; B=[x for x in range(1<<m) if w(x)<=r]
        assert len({min(x^c for c in C) for x in B})==len(B)
        for x,y in combinations(B,2):assert dist(x^y,C)==w(x^y);ball_pairs+=1
        R=r+1
        # choose disjoint subsets of the minimum codeword support, size R
        bits=[i for i in range(m) if (s>>i)&1]
        x=sum(1<<i for i in bits[:R]);y=sum(1<<i for i in bits[R:2*R]);assert w(x)==w(y)==R
        assert dist(x^y,C)==d-2*R<2*R;shortcuts+=1
# exact extended-Hamming dual design examples
examples=[]
for k in range(3,6):
    m=1<<k; blocks=[{x for x in range(m) if ((a&x).bit_count()&1)^b} for a in range(1,m) for b in (0,1)]
    assert all(len(B)==m//2 for B in blocks)
    point=[sum(i in B for B in blocks) for i in range(m)];pair=[sum(i in B and j in B for B in blocks) for i,j in combinations(range(m),2)]
    assert len(set(point))==len(set(pair))==1
    assert Fraction(pair[0],point[0])==Fraction(m//2-1,m-1)
    examples.append((m,len(blocks),point[0],pair[0],str(Fraction(m-1,m//2))))
print(dict(folded_shells=folded_shells,parity_inequalities=parity,codes=codes,folded_isometric_pairs=fold_pairs,small_ball_pairs=ball_pairs,forced_shortcuts=shortcuts,dual_design_examples=examples))
