"""Exact integer replay of the dimension-nine antipodal-defect-three seed.
Two independent certificates: planar Gale/slack obstruction test and full
facet list with strict supporting normals and ridge closure.
"""
from itertools import combinations, product
from collections import Counter
from math import gcd

BITS="011100001 011100010 100100011 101000011 001101111 001110111 100011110 100011101 011011100 010111100 110010000 110001000 111111111 111111000 100000100 010000111 001100000 000011011"
V=[tuple(2*int(c)-1 for c in x) for x in BITS.split()]
M=[(1,0),(1,0),(0,1),(0,1),(1,4),(1,4)]
H=[(-16,-92),(20,112),(20,16),(-4,40),(-28,-68),(8,-8)]
FACET_MASKS="070fc,071f8,072f4,073f0,0742f,0746e,074ad,074ec,0752b,0756a,075a9,075e8,07627,07666,076a5,076e4,07723,07762,077a1,077e0,0781f,0785e,0789d,078dc,0791b,0795a,07999,079d8,07a17,07a56,07a95,07ad4,07b13,07b52,07b91,07bd0,07c0f,07c4e,07c8d,07ccc,07d0b,07d4a,07d89,07dc8,07e07,07e46,07e85,07ec4,07f03,07f42,07f81,07fc0,0bf03,0d03f,0d07e,0d0bd,0d0fc,0d13b,0d17a,0d1b9,0d1f8,0d237,0d276,0d2b5,0d2f4,0d333,0d372,0d3b1,0d3f0,0d42f,0d46e,0d4ad,0d4ec,0d52b,0d56a,0d5a9,0d5e8,0d627,0d666,0d6a5,0d6e4,0d723,0d762,0d7a1,0d7e0,0d81f,0d85e,0d89d,0d8dc,0d91b,0d95a,0d999,0d9d8,0da17,0da56,0da95,0dad4,0db13,0db52,0db91,0dbd0,0dc0f,0dc4e,0dc8d,0dccc,0dd0b,0dd4a,0dd89,0ddc8,0de07,0de46,0de85,0dec4,0df03,0df42,0df81,0dfc0,1303f,1307e,130bd,1313b,1317a,131b9,13237,13276,132b5,13333,13372,133b1,1503f,1507e,150bd,1513b,1517a,151b9,15237,15276,152b5,15333,15372,153b1,160fc,161f8,162f4,163f0,1642f,1646e,164ad,164ec,1652b,1656a,165a9,165e8,16627,16666,166a5,166e4,16723,16762,167a1,167e0,1681f,1685e,1689d,168dc,1691b,1695a,16999,169d8,16a17,16a56,16a95,16ad4,16b13,16b52,16b91,16bd0,16c0f,16c4e,16c8d,16ccc,16d0b,16d4a,16d89,16dc8,16e07,16e46,16e85,16ec4,16f03,16f42,16f81,16fc0,1701f,1702f,1705e,1706e,1707c,1709d,170ad,170bc,1711b,1712b,1715a,1716a,17178,17199,171a9,171b8,17217,17227,17256,17266,17274,17295,172a5,172b4,17313,17323,17352,17362,17370,17391,173a1,173b0,1c03f,1c07e,1c0bd,1c13b,1c17a,1c1b9,1c237,1c276,1c2b5,1c333,1c372,1c3b1,1c42f,1c52b,1c627,1c723,1c762,1c7a1,1c81f,1c91b,1ca17,1cb13,1cb52,1cb91,1cc0f,1cd0b,1ce07,1cf03,2303f,2307e,230bd,230fc,2313b,2317a,231b9,231f8,23237,23276,232b5,232f4,23333,23372,233b1,233f0,2342f,2346e,234ad,234ec,2352b,2356a,235a9,235e8,23627,23666,236a5,236e4,23723,23762,237a1,237e0,2381f,2385e,2389d,238dc,2391b,2395a,23999,239d8,23a17,23a56,23a95,23ad4,23b13,23b52,23b91,23bd0,23c0f,23c4e,23c8d,23ccc,23d0b,23d4a,23d89,23dc8,23e07,23e46,23e85,23ec4,23f42,23f81,23fc0,2903f,2907e,290bd,290fc,2913b,2917a,291b9,291f8,29237,29276,292b5,292f4,29333,29372,293b1,293f0,2942f,2946e,294ad,294ec,2952b,2956a,295a9,295e8,29627,29666,296a5,296e4,29723,29762,297a1,297e0,2981f,2985e,2989d,298dc,2991b,2995a,29999,299d8,29a17,29a56,29a95,29ad4,29b13,29b52,29b91,29bd0,29c0f,29c4e,29c8d,29ccc,29d0b,29d4a,29d89,29dc8,29e07,29e46,29e85,29ec4,29f42,29f81,29fc0,2af03,2b703,2bb03,2bd03,2be03,2bf01,2bf02,2c0fc,2c1f8,2c2f4,2c3f0,2c46e,2c4ad,2c4ec,2c56a,2c5a9,2c5e8,2c666,2c6a5,2c6e4,2c7e0,2c85e,2c89d,2c8dc,2c95a,2c999,2c9d8,2ca56,2ca95,2cad4,2cbd0,2cc4e,2cc8d,2cccc,2cd4a,2cd89,2cdc8,2ce46,2ce85,2cec4,2cf42,2cf81,2cfc0,3203f,3207e,320bd,320fc,3213b,3217a,321b9,321f8,32237,32276,322b5,322f4,32333,32372,323b1,323f0,3242f,3246e,324ad,324ec,3252b,3256a,325a9,325e8,32627,32666,326a5,326e4,32723,32762,327a1,327e0,3281f,3285e,3289d,328dc,3291b,3295a,32999,329d8,32a17,32a56,32a95,32ad4,32b13,32b52,32b91,32bd0,32c0f,32c4e,32c8d,32ccc,32d0b,32d4a,32d89,32dc8,32e07,32e46,32e85,32ec4,32f03,32f42,32f81,32fc0,340fc,341f8,342f4,343f0,3446e,344ad,344ec,3456a,345a9,345e8,34666,346a5,346e4,347e0,3485e,3489d,348dc,3495a,34999,349d8,34a56,34a95,34ad4,34bd0,34c4e,34c8d,34ccc,34d4a,34d89,34dc8,34e46,34e85,34ec4,34f42,34f81,34fc0,3803f,3807e,380bd,3813b,3817a,381b9,38237,38276,382b5,38333,38372,383b1,3842f,3852b,38627,38723,38762,387a1,3881f,3891b,38a17,38b13,38b52,38b91,38c0f,38d0b,38e07,38f03,3c05e,3c06e,3c07c,3c09d,3c0ad,3c0bc,3c15a,3c16a,3c178,3c199,3c1a9,3c1b8,3c256,3c266,3c274,3c295,3c2a5,3c2b4,3c370,3c3b0,3c42d,3c42e,3c529,3c52a,3c562,3c5a1,3c625,3c626,3c662,3c6a1,3c742,3c760,3c781,3c7a0,3c81d,3c81e,3c919,3c91a,3c952,3c991,3ca15,3ca16,3ca52,3ca91,3cb42,3cb50,3cb81,3cb90,3cc0d,3cc0e,3cd09,3cd0a,3ce05,3ce06,3cf01,3cf02"

def det(a):
    a=[list(r) for r in a]; n=len(a); sign=1; prev=1
    for k in range(n-1):
        if a[k][k]==0:
            j=next((j for j in range(k+1,n) if a[j][k]),None)
            if j is None:return 0
            a[k],a[j]=a[j],a[k]; sign=-sign
        p=a[k][k]
        for i in range(k+1,n):
            for j in range(k+1,n):
                z=a[i][j]*p-a[i][k]*a[k][j]
                assert z%prev==0
                a[i][j]=z//prev
            a[i][k]=0
        prev=p
    return sign*a[-1][-1]

def onseg(p,a,b):
    u=(b[0]-a[0],b[1]-a[1]); v=(p[0]-a[0],p[1]-a[1])
    if u==(0,0):return p==a
    return u[0]*v[1]==u[1]*v[0] and 0<=sum(x*y for x,y in zip(u,v))<=sum(x*x for x in u)

def gale():
    assert len(set(V))==18 and all(len(v)==9 and set(v)<={-1,1} for v in V)
    assert all(V[i+6]==tuple(-x for x in V[i]) for i in range(6))
    assert sum(tuple(-x for x in v) in V for v in V)==12
    assert all(sum(v[i] for v in V)==0 for i in range(9))
    assert det([V[i] for i in [0,1,2,3,4,5,12,13,14]])==-4352
    assert all(sum(h[c] for h in H)==0 for c in range(2))
    assert H[0][0]*H[1][1]-H[0][1]*H[1][0]!=0
    for j in range(9):
        for c in range(2):
            assert sum(H[i][c]*V[i+12][j] for i in range(6)) == -12*sum(M[i][c]*V[i][j] for i in range(6))
    S={e:tuple(6*sum(e[i]*M[i][j] for i in range(6)) for j in range(2)) for e in product((-1,1),repeat=6)}
    Q=[tuple(3*x for x in h) for h in H]
    assert len(S)==64 and len(set(S.values()))==27
    for e,a in S.items():
        assert not any(onseg(a,p,q) for p,q in combinations(Q,2))
        for j in range(6):
            other=tuple(-x if i==j else x for i,x in enumerate(e))
            assert not any(onseg(p,a,S[other]) for p in Q)
    # Human-readable lattice-chord check after dividing all coordinates by 12.
    assert all(x%4==0 for h in H for x in h)
    Qsmall=[tuple(x//4 for x in h) for h in H]
    Ssmall={tuple(x//12 for x in a) for a in S.values()}
    assert Ssmall=={(u+w,v+4*w) for u,v,w in product((-1,0,1),repeat=3)}
    bad=set()
    for a,b in combinations(Qsmall,2):
        dx,dy=b[0]-a[0],b[1]-a[1];g=gcd(dx,dy)
        for j in range(g+1):
            x=a[0]+j*dx//g;y=a[1]+j*dy//g
            if -2<=x<=2 and -5<=y<=5:bad.add((x,y))
    assert bad=={(2,-5),(-2,-1),(2,-2),(1,-3),(1,2)}
    assert not bad&Ssmall
    print("GALE PASS rank9, defect3, 64 corners, 27 distinct images, all cube edges")

def hull():
    masks=[int(x,16) for x in FACET_MASKS.split(",")]
    assert len(set(masks))==606
    assert all(0<m<(1<<18) and m.bit_count()==9 for m in masks)
    F=[tuple(i for i in range(18) if m>>i&1) for m in masks]
    ridge=Counter();edges=set()
    for f in F:
        mat=[(1,)+V[i] for i in f]
        normal=[(-1)**j*det([r[:j]+r[j+1:] for r in mat]) for j in range(10)]
        assert any(normal)
        val=[sum(x*y for x,y in zip(normal,(1,)+v)) for v in V]
        assert all(val[i]==0 for i in f)
        other=[val[i] for i in range(18) if i not in f]
        assert min(other)>0 or max(other)<0
        ridge.update(combinations(f,8));edges.update(combinations(f,2))
    assert set(ridge.values())=={2} and len(ridge)==2727
    assert 153-len(edges)==6
    print("HULL PASS 606 facets, 2727 ridges, 6 nonedges")

if __name__=="__main__":
    gale();hull()
