"""Exact finite tests for counts.md. Python 3.10+, standard library only."""
from fractions import Fraction as Q
from itertools import combinations, combinations_with_replacement, product, permutations
from math import comb, factorial


def add(a,b):
    return tuple(x+y for x,y in zip(a,b))


def sub(a,b):
    return tuple(x-y for x,y in zip(a,b))


def mul(k,a):
    return tuple(k*x for x in a)


def dot(a,b):
    return sum(x*y for x,y in zip(a,b))


# Bloch vectors of effects use (scalar,x,y,z). All arithmetic rational.
def bil(a,b):
    return a[0]*b[0]-dot(a[1:],b[1:])


def T(a,b,c,d):
    return (bil(a,b)*bil(c,d)+bil(a,c)*bil(b,d)+bil(a,d)*bil(b,c))/3


def ispos(a):
    return a[0]>0 and bil(a,a)>0


def strict(route):
    assert all(ispos(sub(b,a)) for a,b in zip(route,route[1:]))


I=(Q(1),Q(0),Q(0),Q(0))
O=mul(0,I)
axes=[(1,0,0),(-1,0,0),(0,1,0),(0,0,1),(0,0,-1)]
vs=[mul(Q(1,2),(1,)+v) for v in axes]
k=4
anchors=[mul((i+Q(1,12))/k,I) for i in range(k)]
h=Q(1,4*k)
alpha=Q(1,4)
t=h*alpha
eps=Q(1,1000)
ws=[add(v,mul(eps,I)) for v in vs]
for v,w in combinations(vs,2):
    assert ispos(sub(add(v,w),mul(alpha,I)))


def moment(points):
    route=[O,*points,I]
    strict(route)
    ds=[sub(b,a) for a,b in zip(route,route[1:])]
    # Independent two-qubit singlets. Aggregate by cumulative counts.
    pairs=[(i,j,bil(a,b)) for i,a in enumerate(ds) for j,b in enumerate(ds)]
    assert sum(p for i,j,p in pairs)==1
    mean=Q(0)
    for (i,j,p),(l,m,q) in product(pairs,repeat=2):
        coeff=1
        labels=(i,j,l,m)
        for r in range(4):
            coeff*=sum(a<=r for a in labels)
        mean+=coeff*p*q
    return mean


# Every mixed finite difference on strictly separated patches cancels
# repeated-label terms. Check some directions with boundary null norm too.
cases=[[I]*4,vs[:4],[vs[0],vs[0],vs[1],vs[1]],ws[1:],[vs[1]]*4]
step=Q(1,10)
for dirs in cases:
    result=Q(0)
    for bits in product([0,1],repeat=4):
        f=moment([add(a,mul(step*b,v)) for a,b,v in zip(anchors,bits,dirs)])
        result+=(-1)**sum(bits)*f
    assert result==factorial(k)*step**k*T(*dirs)
print(len(cases),"mixed moment identities via explicit four-label summation passed")

# The finite occupancy witness uses two routes per anchor and unordered pair.
choices=[[set() for j in ws] for a in anchors]
local_routes=0
for i,a in enumerate(anchors):
    for p,q in combinations(range(len(ws)),2):
        b=add(a,mul(h,ws[p]))
        c=add(b,mul(h,ws[q]))
        strict([O,a,b,c,I])
        strict([O,a,add(a,mul(t,I)),c,I])
        local_routes+=2
        choices[i][p].add((a,b))
        choices[i][q].add((b,c))
assert local_routes==2*k*comb(k+1,2)
count=0
joint_total=Q(0)
for j,w in enumerate(ws):
    options=[sorted(row[j]) for row in choices]
    assert all(len(z)==j+int(j<k) for z in options)
    for route in product(*options):
        strict([O,*[x for pair in route for x in pair],I])
        intervals=[sub(b,a) for a,b in route]
        assert all(x==mul(h,w) for x in intervals)
        # Occupancy of four designated intervals requires a permutation.
        joint=sum(bil(intervals[a],intervals[b])*bil(intervals[c],intervals[d])
                  for a,b,c,d in permutations(range(k)))
        assert joint==factorial(k)*h**k*bil(w,w)**2
        count+=1
        joint_total+=joint
assert count==610
# Every admissible occupied direction set misses at most one column.
classes=[set(i for i,b in enumerate(bits) if b)
         for bits in product([0,1],repeat=k+1)
         if all(bits[p] or bits[q] for p,q in combinations(range(k+1),2))]
for grouping in product(classes,repeat=k):
    assert set.intersection(*grouping)
signal=factorial(k)*t**k
gap=(signal-joint_total)/(1+local_routes+count)
assert gap>0
print(1+local_routes+count,"strict route tests,",len(classes)**k,"admissible occupancy patterns, TV floor",gap)

# Finite directional Gram configurations. Use integer vectors of length 3.
vecs=[v for v in product(range(-3,4),repeat=3) if dot(v,v)==9]
gram=[[dot(v,w) for w in vecs] for v in vecs]
checked=0
for i,j,k1,l in combinations_with_replacement(range(len(vecs)),4):
    a,b,c,d,e,f=gram[i][j],gram[i][k1],gram[i][l],gram[j][k1],gram[j][l],gram[k1][l]
    # S9=9S and M81=81M
    S9=a+b+c+d+e+f
    M81=a*f+b*e+c*d
    assert S9>=-18 and M81<=243 and M81>=9*S9-243 and 3*M81+45*S9+729>=0
    checked+=1
print(checked,"integer Gram configurations satisfy all four facet inequalities")

vertices=[(Q(6),Q(3)),(Q(0),Q(-3)),(Q(-2),Q(3)),(Q(-2),Q(1,3))]
def feasible(s,m):
    return s>=-2 and m<=3 and m>=s-3 and 3*m+5*s+9>=0
assert all(feasible(*v) for v in vertices)
tet=[v for v in product([-1,1],repeat=3) if v[0]*v[1]*v[2]==1]
assert all(Q(dot(x,y),3)==-Q(1,3) for x,y in combinations(tet,2))
blind=[(1+s/3+m/15)/16 for s,m in vertices]
assert min(blind)==blind[3]==Q(1,45)
assert add(mul(Q(1,10),vertices[0]),mul(Q(9,10),vertices[2]))==(-Q(6,5),Q(3))
for i in range(101):
    w=Q(i,100)
    assert feasible(-6*w,15*w)==(w<=Q(1,5))
    for j in range(101):
        q=Q(j,100)
        assert feasible(-3*(w+q),15*w*q)==(w+q<=Q(2,3) and w+q-3*w*q<=Q(3,5))
print("White visibility 1/5, blind leakage 1/45, 10201 two-pair comparisons passed")
