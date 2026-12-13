"""Independent exact diagnostics: realized index-order filters, not coordinate searches."""
from fractions import Fraction as F
from itertools import combinations, product
from math import factorial
def cl(t):
    return sum((-1)**j*t**(2*j)/factorial(2*j) for j in range(6))
D=F('1.14');m=F('.16')
assert cl(F('.729'))>(3-D*D)/(2*D)
assert cl(F('.352'))>(1+1/D)/2
assert F('2.4494')**2<6
assert 2*(F('.729')+F('2.4494')*F('.352'))>F('3.1416')
assert ((D*D-1-m*m)/m)**2<3 and (D+3*m)**2<3
assert (1-4*D*m-4*m*m)>0 and (1-6*D*m-9*m*m)>-F(1,2)
assert 1-F('1.732')/2<cl(F(80,180)*F('3.1416'))
print("cut-angle and contact margins: OK")
def coverfee(i):
    e=list(combinations(range(i),2))
    return max(sum(deg)+sum(mask) for mask in product((0,1),repeat=len(e))
        for deg in product(range(4),repeat=i)
        if all(not p or deg[j]+deg[k]<6 for p,(j,k) in zip(mask,e)))
fees=[coverfee(i) for i in range(4)]
assert fees==[0,3,6,10]
def cuts(c):
    # All labeled pairs wholly covering both lists; only retain alternating
    # endpoint order. Test forest independently via component merging.
    for f in range(1,c):
        cells=list(product(range(f),range(f,c)))
        for s in range(max(f,c-f),len(cells)+1):
            for w in combinations(cells,s):
                if len(set(sum(w,())))<c:continue
                if any(a<x and b>y for (a,b),(x,y) in combinations(w,2)):continue
                merges=[{j} for j in range(c)]
                for a,b in w:
                    u=next(j for j in merges if a in j)
                    v=next(j for j in merges if b in j)
                    assert u!=v
                    u.update(v);merges.remove(v)
                assert len(w)==c-len(merges)
                yield len(w)
ct={c:list(cuts(c)) for c in range(2,10)}
print("cut chain counts by c:",[len(v) for v in ct.values()])
best=[0]*4
tight=set()
for a in range(10,20):
    for b in range(2,20-a):
        i=19-a-b
        for r in range(6,a+1):
            for c in range(2,b+1):
                for ecut in set(ct[c]):
                    for eact in range(r-2):
                        for arms in range(5):
                            for j in range(min(r-2,b-c)+1):
                                if ecut+eact+arms+b-c+j<20:continue
                                assert j and r>=7 and i<4
                                bound=a-r+b-c+b-1+fees[i]
                                best[i]=max(best[i],bound)
                                if bound==19:tight.add((a,b,r,i,c))
print("unsupported maxima:",fees,"overall maxima:",best,"tight profiles:",sorted(tight))
assert max(best)<=19
