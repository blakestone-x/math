"""Direct all-indices mixed-frame stress, not a substitute for the proof.

Two separately strictly convex sets may be exact translates. These
synthetic fixtures deliberately stress the frame lemma without using
any global nearest/farthest-witness hypotheses on the union.
"""
from itertools import combinations, product
from collections import defaultdict,Counter
from fractions import Fraction as F

def plus(a,b):return a[0]+b[0],a[1]+b[1]
def sub(a,b):return a[0]-b[0],a[1]-b[1]
def mul(a,b):return a[0]*b[0]-a[1]*b[1],a[0]*b[1]+a[1]*b[0]
def conj(a):return a[0],-a[1]
def sq(a):return a[0]*a[0]+a[1]*a[1]
def div(a,b):
    u,v=mul(a,conj(b))
    return F(u,sq(b)),F(v,sq(b))
def dist(a,b):return sq(sub(a,b))
def cross(a,b):return a[0]*b[1]-a[1]*b[0]
def circlepop(S):
    H=2
    for p,q,r in combinations(S,3):
        a,b=sub(q,p),sub(r,p)
        d=2*cross(a,b)
        if not d:continue
        u=sq(a)*b[1]-sq(b)*a[1]
        v=a[0]*sq(b)-b[0]*sq(a)
        H=max(H,sum(d*sq(sub(x,p))==2*(u*(x[0]-p[0])+v*(x[1]-p[1])) for x in S))
    return H
def run(A,B):
    U=set(A+B);h=len(U);assert h==len(A)+len(B)
    H=circlepop(U)
    families=defaultdict(list)
    T=[]
    for pts in (A,B):
        for a,b,c in zip(pts,pts[1:]+pts[:1],pts[2:]+pts[:2]):
            assert all(x in (a,b) or cross(sub(b,a),sub(x,a))>0 for x in pts)
            families[dist(a,b),dist(a,c),dist(b,c)].append(len(T))
            T.append((a,b,c))
    # Use g_i x = conjugate(edge_i) * (x - first_i).
    # This differs from an isometry normalization by only a *common*
    # scale on each family. No floating-point arithmetic is used.
    row={i:conj(sub(b,a)) for i,(a,b,c) in enumerate(T)}
    add={i:mul(row[i],sub((0,0),a)) for i,(a,b,c) in enumerate(T)}
    def g(i,x):return plus(mul(row[i],x),add[i])
    def inv(i,y):return div(sub(y,add[i]),row[i])
    G=[{g(i,x):x for x in U} for i in range(h)]
    distinct=ties=roots=rotation_labels=pair_intersections=domain_hits=0
    for J in families.values():
        t=len(J)
        E=Counter();dcount=0
        for i,j in product(J,repeat=2):
            if row[i]==row[j]:
                if i!=j:ties+=1
                dcount+=1
            else:
                w=div(sub(mul(row[j],add[i]),mul(row[i],add[j])),sub(row[j],row[i]))
                E[w]+=1
                # Evaluate actual admissible intersection on all U, then
                # compute the image-filtered domains separately, over U.
                centers={k:inv(k,w) for k in J}
                domains={k:[set(),set()] for k in J}
                for k in J:
                    rotation_labels+=1
                    for z in U:
                        x=inv(k,g(j,z))
                        y=inv(k,g(i,z))
                        if g(j,z) in G[k] and g(i,z) in G[k]:
                            assert x in U and y in U
                            domain_hits+=1
                        X=inv(j,g(k,z))
                        Y=inv(k,g(i,X))
                        if Y in U:
                            domains[k][int(Y in B)].add(z)
                    for z in U:
                        if g(j,z) in G[k] and g(i,z) in G[k]:
                            assert inv(k,g(j,z)) in domains[k][int(inv(k,g(i,z)) in B)]
                for l,k in combinations(J,2):
                    for color in (0,1):
                        P,Q=domains[l][color],domains[k][color]
                        if centers[k]==centers[l]:assert P==Q
                        else:
                            assert len(P & Q)<=2
                            pair_intersections+=1
                for color in (0,1):
                    w0=sum(len(domains[k][color]) for k in J)
                    assert w0*w0<=h*(max(Counter(centers.values()).values())*w0+2*t*t)
        assert dcount<=2*t
        roots+=len(E)
        fibers=[]
        for w,count in E.items():
            Fw=defaultdict(set)
            for k in J:Fw[inv(k,w)].add(k)
            sizes=list(map(len,Fw.values()))
            assert sum(r*(r-1) for r in sizes)==count and max(sizes)<=H
            fibers+=list(Fw.values())
        assert all(len(P&Q)<=1 for P,Q in combinations(fibers,2))
        # Direct profile overlaps, independently of the frame identity.
        Fprofiles={i:{tuple(dist(x,a) for a in T[i]) for x in U} for i in J}
        assert all(len(Fprofiles[i])==h for i in J)
        assert all(len(Fprofiles[i]&Fprofiles[j])==len(set(G[i])&set(G[j])) for i,j in product(J,repeat=2))
        distinct+=1
    return (1,distinct,ties,roots,rotation_labels,pair_intersections,domain_hits)
cases=[]
for pts in ([(1,0),(0,1),(-1,0),(0,-1)],
            [(5,0),(3,4),(0,5),(-4,3),(-5,0),(-3,-4),(0,-5),(4,-3)],
            [(5,0),(4,3),(3,4),(0,5),(-3,4),(-4,3),(-5,0),(-4,-3),(-3,-4),(0,-5),(3,-4),(4,-3)]):
    for step in [(1,2),(5,-7),(20,0)]:
        for drop in [0,1]:
            other=[plus(x,step) for x in pts[drop:]]
            if len(set(pts+other))==len(pts)+len(other):
                cases.append(run(pts,other))
totals=list(map(sum,zip(*cases)))
assert min(totals)>0
print('fixtures, families, nonidentity equal-angle pairs, family centers, conjugate labels, output-class intersection tests, double hits:',*totals)
