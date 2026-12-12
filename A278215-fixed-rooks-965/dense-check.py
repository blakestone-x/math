from itertools import product
from math import comb
from collections import Counter
def empty(h,w,R):
    P=0
    for size, nr, rev in [(w,h,False),(h,w,True)]:
        for row in range(nr):
            C=[i for i in range(size) if ((i,row) if rev else (row,i)) in R]
            P+=(C[0]+size-1-C[-1]) if C else 2*size
    return P
M=[]
for a,b,c,d in product((0,1),repeat=4):
    if b+d==c+d==1 and min(a+b,a+c)>=1:
        M.append({(i,j) for i,j in product(range(2),repeat=2) if (a,b,c,d)[2*i+j]})
assert sorted(map(len,M))==[2,2,3]
for h,w in [(5,5),(5,8),(8,5),(8,8),(11,13)]:
    p=2*(h+w)-4
    base={(i,j) for i,j in product(range(h),range(w))
          if ((i in (0,h-1) and 2<=j<w-2) or (j in (0,w-1) and 2<=i<h-2))}
    c=Counter()
    for motifs in product(M,repeat=4):
        R=set(base)
        for (di,dj),S in zip(product((0,1),repeat=2),motifs):
            R.update((i if not di else h-1-i,j if not dj else w-1-j) for i,j in S)
        q=p-len(R)
        assert empty(h,w,R)==2*q
        c[q]+=1
    assert c=={q:comb(4,q)*2**q for q in range(5)}
    print(h,w,dict(sorted(c.items())))
