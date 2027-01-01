from fractions import Fraction as F
import random
from itertools import combinations
rng=random.Random(19000101)

def dot(a,b): return sum(x*y for x,y in zip(a,b))
def plus(a,b): return [x+y for x,y in zip(a,b)]
def scale(c,a): return [c*x for x in a]
def det(A):
    if not A: return F(1)
    return sum((-1)**i*A[0][i]*det([row[:i]+row[i+1:] for row in A[1:]]) for i in range(len(A)))
def spd(A):
    return all(det([row[:k] for row in A[:k]])>0 for k in range(1,len(A)+1))

# Test exact strict primal/dual construction for weighted directed incidences,
# with loops/parallel edges and random incidence orders.
graphs=blocks=recurrences=dist_checks=0
for n in range(1,15):
    for case in range(40):
        edges=[]
        if n==1: edges.append((0,0,F(1,2)))
        else:
            for v in range(1,n): edges.append((v,rng.randrange(v),F(rng.randint(1,7),rng.randint(1,9))))
        for _ in range(rng.randint(0,3*n)):
            edges.append((rng.randrange(n),rng.randrange(n),F(rng.randint(1,7),rng.randint(1,9))))
        inc=[[] for _ in range(n)]
        for j,(v,w,h) in enumerate(edges):
            inc[v].append((2*j,w,h));inc[w].append((2*j+1,v,h))
        for L in inc:rng.shuffle(L)
        incoming=[F(0)]*n
        for v,L in enumerate(inc):
            for eid,w,h in L:incoming[w]+=1+2*h*h
        M=2+max(len(L)-1+incoming[v] for v,L in enumerate(inc))
        # Realize arbitrary reciprocal edge-compatible vectors exactly by signed permutations.
        x=[[F(rng.randint(-3,3)) for _ in range(4)] for v in range(n)]
        y={}
        for j,(v,w,h) in enumerate(edges):
            perm=list(range(4));rng.shuffle(perm);signs=[rng.choice((-1,1)) for _ in perm]
            y[2*j]=[signs[k]*x[w][perm[k]] for k in range(4)]
            rev=[F(0)]*4
            for k,l in enumerate(perm): rev[l]=signs[k]*x[v][k]
            y[2*j+1]=rev
            assert dot(x[v],y[2*j])==dot(x[w],y[2*j+1])
        for v,L in enumerate(inc):
            u=b=F(0); s=[F(0)]*4; aa=F(1,n)
            # Build actual equality dual coefficient accumulation, not only closed formulas.
            sizes=[2]+[3]*(len(L)-1)
            mat=[[[F(0) for _ in range(k)] for _ in range(k)] for k in sizes]
            mat[0][0][0]+=M-incoming[v]
            for i in range(1,len(L)): mat[i][0][0]+=1;mat[0][0][0]-=1
            for i,(eid,w,h) in enumerate(L):
                mat[i][-1][-1]+=1+2*h*h
                alpha=F(1,2**(i+1)) if i<len(L)-1 else F(0)
                if i<len(L)-1:
                    mat[i+1][1][1]+=alpha;mat[i][-1][-1]-=alpha*h*h
                    if i:
                        mat[i][1][1]-=alpha
                        mat[i][1][-1]-=alpha*h;mat[i][-1][1]-=alpha*h
                P=[[aa,F(0)],[F(0),aa]] if i==0 else [[aa,F(0),F(0)],[F(0),u,F(0)],[F(0),F(0),aa]]
                assert spd(P);u+=h*h*aa;blocks+=1
                # Exact arbitrary Gram state-update check.
                prev=s; s=plus(prev,scale(h,y[eid])); c=dot(x[v],y[eid]);d=dot(prev,y[eid]);Y=dot(y[eid],y[eid])
                assert dot(x[v],s)==b+h*c
                assert dot(s,s)==dot(prev,prev)+2*h*d+h*h*Y
                b=dot(x[v],s);recurrences+=1
            for Q in mat:assert spd(Q)
            lamq=F(rng.randint(-7,7),rng.randint(1,5))
            residual=plus(scale(lamq,x[v]),scale(-1,s))
            exact=lamq*lamq*dot(x[v],x[v])-2*lamq*b+dot(s,s)
            assert dot(residual,residual)==exact;dist_checks+=1
        graphs+=1
print('Graph fixtures:',graphs,'strict primal/dual blocks:',blocks,'partial Gram recurrences:',recurrences,'residual identities:',dist_checks)
# General complex weighted aggregate identities, exact Gaussian integer arithmetic.
complex_checks=0
for q in range(0,5):
    for k in range(1,6):
        for d in range(1,11):
            dim=q+k+1
            anchors=[[complex(rng.randint(-2,2),rng.randint(-2,2)) for _ in range(dim)] for _ in range(q)]
            ys=[[complex(rng.randint(-2,2),rng.randint(-2,2)) for _ in range(dim)] for _ in range(d)]
            ws=[[complex(rng.randint(-2,2),rng.randint(-2,2)) for i in range(d)] for j in range(k)]
            def gram(vs): return [[sum(a.conjugate()*b for a,b in zip(x,y)) for y in vs] for x in vs]
            states=[[0j]*dim for j in range(k)]
            for i,y in enumerate(ys):
                vs=anchors+states+[y]; B=gram(vs)
                T=[[0j]*(q+k) for _ in range(q+k+1)]
                for j in range(q+k):T[j][j]=1
                for j in range(k):T[-1][q+j]=ws[j][i]
                upd=[[sum(T[a][p].conjugate()*B[a][b]*T[b][r] for a in range(q+k+1) for b in range(q+k+1)) for r in range(q+k)] for p in range(q+k)]
                states=[plus(states[j],scale(ws[j][i],y)) for j in range(k)]
                assert upd==gram(anchors+states);complex_checks+=1
print('Complex aggregate congruences:',complex_checks)
print('PASS')
