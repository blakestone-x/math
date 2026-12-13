"""Independent exact unit-vector grid stress for 2033. Finite diagnostics only."""
from collections import Counter
from fractions import Fraction as F
from itertools import combinations

assert F(21,200)-F(21,200)**3/6>F(1,10)
assert F(5,6)*(1-F(21,200)**2/6)>F(83,100)
assert 2*(1-F(21,100)**2/6)>F(198,100)
assert (1-F(158,1000)**2/6)**2*F(5,6)*F(1415,1000)**2>1
assert (1-F(21,100)**2/6)**2>F(992,1000)**2
P=F(992,1000)**2
assert P*4>F(12,10)**2+F(24,10)
assert P*F(183,100)**2>1+F(12,10)*F(183,100)
assert 2*P*F(183,100)>F(12,10)
assert 2*F(22,7)/32<F(1,5) and 2*F(22,7)/38<F(1,6)
print("analytic rational gates PASS")

def cosines(c,n):
    r=[1,c]
    while len(r)<=n:r.append(2*c*r[-1]-r[-2])
    return r

def test(branch,c,t,outer,inner):
    cos=cosines(c,15)
    points=[(1,i) for i in outer]+[(t,i) for i in inner]
    center=len(points);points.append((0,0))
    dist={(i,j):r*r+s*s-2*r*s*cos[abs(x-y)]
          for (i,(r,x)),(j,(s,y)) in combinations(enumerate(points),2)}
    vals=sorted(set(dist.values()))
    idx={d:i for i,d in enumerate(vals)}
    edges={e:idx[d] for e,d in dist.items()}
    stop=[idxv+1 for idxv,m in enumerate(vals) if 25*m<=t*t]
    stop=max(stop+[0])
    end=[sum(d<m*(4-m/(t*t)) for d in vals) for m in vals[:stop]]
    tested=tight=rich=0
    for mask in range(1,1<<(center+1)):
        n=mask.bit_count()
        if n<5 or mask%2**len(outer)==0 or not (mask>>len(outer))%(2**len(inner)):continue
        counts=Counter(d for (i,j),d in edges.items() if (mask>>i)&(mask>>j)&1)
        mi,ma=min(counts),max(counts)
        if mi>=stop:continue
        assert ma>=end[mi]
        assert any(v<=n and j<end[mi] for j,v in counts.items())
        assert counts[ma]<=n
        tight+=vals[ma]==vals[mi]*(4-vals[mi]/(t*t))
        tested+=1;rich+=counts[mi]>n
    print(branch, "tests",tested,"m rich",rich,"diameter at right end",tight)
    if branch.endswith("equality"):assert rich

q=F(1,50)
c=(1-3*q*q)/(1+3*q*q)
u=6*q/(1+3*q*q) # sqrt(3)*sin(delta)
# L(delta) at equality with a two-step chord on one shell.
assert 1+(c-u)**2-2*c*(c-u)==4*(1-c*c)
assert (c+u)**2+1-2*c*(c+u)==4*(1-c*c)
test("outer equality",c,c-u,range(0,13,2),range(1,13,4))
test("inner equality",c,1/(c+u),range(1,13,2),range(0,13,2))
test("coaxial",1-F(1,128),F(7,8),range(0,7),range(0,7,2))
test("arbitrary",c,F(19,20),range(0,12,2),range(1,13,2))

# No mixed shortest: a consecutive short outer arc and a full inner hexagon.
t=F(1,16)
c=1-t*t/2
for a in [38,63,64,79,93]:
    lengths=[2*(1-z) for z in cosines(c,a)[1:a]]
    assert lengths[0]==t*t and lengths[1]==t*t*(4-t*t)
    assert min(lengths[2:])>lengths[1]>lengths[0]
    assert lengths[1]<(1-t)**2 and lengths[1] not in [j*t*t for j in [1,3,4]]
    assert (a-1)+12>a+7>=a-2
print("center + hexagon: rich m=t, rare two-step, n=45,70,71,86,100 PASS")
