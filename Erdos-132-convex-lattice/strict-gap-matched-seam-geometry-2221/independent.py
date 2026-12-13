from fractions import Fraction as F
from itertools import product
from math import isqrt

# Derive sharpened perimeter margins directly, independent of the replay.
scale = 10**11
def lo(q): return F(isqrt(int(F(q)*scale**2)),scale)
def hi(q): return lo(q)+F(1,scale)
r3 = lo(3)
for D,m in [(F(29,25),F(181,1000)),(F(6,5),F(33,200))]:
    gap=4*lo(2)-11*m-F(355,113)*D
    assert gap>F(21,1000) and D+3*m<r3 and D+m<lo(2)
    print('perimeter margin in ppm >',int(gap*10**6))

# Uniformly enclose the maximum cap increment divided by sigma.
# On a closed slab 0<=s_lo<=sigma<=s_hi, rationalize both drops.
# The negative second term is at most -(4/3)s_lo/2.
def cap(a,b):
    M=2*b/r3
    return ((2*(1+b)/r3+4*b/3)/
       (lo(1-((1+b)/2)**2)+lo(1-((1+b)/2+M)**2))-2*a/3)
blocks=[cap(F(j,10000),F(j+1,10000)) for j in range(1600)]
assert max(blocks)<1
print('uniform cap increment/sigma upper ppm <',int(max(blocks)*10**6)+1)

# Check all two-tree forests on 8/9 vertices up to isomorphism by
# building canonical unrooted tree words; remove all non-extreme
# leaves. Since non-leaf neighbors must be extremes, the number
# deleted and leaf adjacencies depend only on local degrees.
def canon(n,E):
    N=[set() for _ in range(n)]
    for u,v in E:N[u].add(v);N[v].add(u)
    def code(u,p):
        return '('+''.join(sorted(code(v,u) for v in N[u] if v!=p))+')'
    return min(code(r,-1) for r in range(n))
trees=[{}, {'()':[]}]
for n in range(2,8):
    T={}
    for E,j in product(trees[-1].values(),range(n-1)):
        F1=E+[(j,n-1)]
        T[canon(n,F1)]=F1
    trees.append(T)
def profile(n,E):
    N=[set() for _ in range(n)]
    for u,v in E:N[u].add(v);N[v].add(u)
    H=f=0
    for S in N:
        l=sum(len(N[v])==1 for v in S)
        if len(S)-l>2:return
        H+=max(len(S)-2,0)
        f+=max(l-1,0)
    return H,f
count=0
for a in [8,9]:
    for n in range(2,a//2+1):
        for T1,T2 in product(trees[n].values(),trees[a-n].values()):
            x,y=profile(n,T1),profile(a-n,T2)
            if not x or not y:continue
            H,f=map(sum,zip(x,y))
            if a-H<7:continue
            count+=1
            assert max(n-x[0],a-n-y[0])>=4
            assert f<=H+1<=a-6
            assert 3*(19-a)-3+3+3*f<=39
print('retained ordered component profiles:',count)

# Test the ray-order obstruction exactly on closed degree cells.
# The lift endpoint inequalities are affine, so at gaps >=60 all
# extrema of their closure on alpha,beta both >=60, sum<=240
# occur at the following three corners.
for a,b in [(60,60),(60,180),(180,60)]:
    L=a+b
    vmin=(a+L)/2-60
    vmax=a/2+60
    assert vmin>=L/2-30 and vmax<=L/2+30
for a,b in [(120,60),(180,60),(120,120)]:
    L=a+b
    assert (a+L)/2-(a-60)/2>=120
for a,b in [(60,60),(60,120),(120,60)]:
    assert (2*a+b)/2>=90 and a/2+90<=a+b
assert 82+60-52==90
print('closed angular-cell endpoint checks pass')
