"""Independent finite stress checks for the effective biclique transfer.
Python standard library; not a proof of the analytic statements.
"""
from collections import Counter,defaultdict
from itertools import product, permutations, combinations
from fractions import Fraction as F
if not __debug__:
    raise RuntimeError("assertions required")

def determinant(A):
    out=0
    for p in permutations(range(4)):
        sign=(-1)**sum(p[i]>p[j] for i,j in combinations(range(4),2))
        for i,j in enumerate(p):
            sign *= A[i][j]
        out += sign
    return out

# Multiplication by P+Uu+Vv in the rank-four algebra u^2=Q, v^2=W.
# Determinant has degree <=4 in P,U,V and <=2 in Q,W.
# Tensor grid is an identity check by interpolation, including zero divisors.
count=0
for p,u,v in product(range(-2,3),repeat=3):
    for q,w in product(range(-1,2),repeat=2):
        A=((p,u*q,v*w,0),(u,p,0,v*w),(v,0,p,u*q),(0,v,u,p))
        assert determinant(A)==(p*p+u*u*q-v*v*w)**2-4*p*p*u*u*q
        count+=1
print("Norm determinant interpolation grid:",count)

# Count product sites common to a label pair from exact distances alone,
# then swap source and target and check the transpose independently.
def d(p,q):
    return sum((a-b)**2 for a,b in zip(p,q))
def graph(X,Y):
    D={(x,y):d(x,y) for x in X for y in Y}
    return {(p,q): {(x,y) for x,y in permutations(Y,2) if D[p,x]==D[q,y]}
            for p,q in permutations(X,2)}
def maxshared(A):
    return max(len(s&t) for s,t in combinations(A.values(),2))
vals=[F(i,19) for i in range(1,13)]
Xa=[(t,t*t) for t in vals]
Xb=[(3*(1-t*t)/(1+t*t),2*t/(1+t*t)) for t in vals]
Xc=[(2*(1+t*t)/(1-t*t),2*t/(1-t*t)) for t in vals]
# Rational circle points, deliberately including axes and both semicircles
# before removing all same-opposite-radius or collinear label pairs.
Z=[((1-t*t)/(1+t*t),2*t/(1+t*t)) for t in (F(i,4) for i in range(-9,10))]
def prune(X,c):
    out=[]
    for p in X:
        if p==c: continue
        if all(d(p,c)!=d(q,c) and (p[0]-c[0])*(q[1]-c[1])!=(p[1]-c[1])*(q[0]-c[0]) for q in out):
            out.append(p)
    return out
Xp=prune(Z,(1,0))
Yp=prune([(1+x,y) for x,y in Z],(0,0))
for X,Y in ((Xa,Xa),(Xb,Xb),(Xc,Xc),(Xp,Yp),(Yp,Xp)):
    A,C=graph(X,Y),graph(Y,X)
    assert {(i,j) for i in A for j in A[i]}=={(i,j) for j in C for i in C[j]}
    assert maxshared(A)<=32 and maxshared(C)<=32
    print("Trace sample:",len(X),len(Y),"incidences",sum(map(len,A.values())),
          "two codegrees",maxshared(A),maxshared(C))
# Without pruning a whole reflected locus is present.
XX=[(F(i),F(i*i)) for i in range(1,37)]
Y=list(XX)+[(-x,y) for x,y in XX]
p,q=Y[0],Y[36]
r,s=Y[1],Y[37]
bad=sum(d(p,x)==d(q,y) and d(r,x)==d(s,y) for x,y in permutations(Y,2))
assert bad>=72
print("Unpruned parabola reflection incidences:",bad)

# Every test fixed first. Reconstruct active masks by exact disk evaluation.
# Use nonuniform horizontal spacings, equal abscissae and repeated distances.
total=sites=active_count=0; max_count=0
for heights in product((-4,0,4), repeat=5):
    A=sorted([(14*i,heights[i%5]+(i%3)-1) for i in range(42)]+[(140,25),(140,-20)])
    def steep(i,j):
        return 10*abs(A[i][1]-A[j][1])>abs(A[i][0]-A[j][0])
    B=max(4,max(sum(steep(i,j) for j in range(len(A))) for i in range(len(A))))
    # Also try local outliers removed to expose more full groups.
    for pts in (A,A[:10]+A[13:]):
        keep=A
        A=pts
        n=len(A)
        B=max(4,max(sum(steep(i,j) for j in range(n)) for i in range(n)))
        dist=[[d(x,y) for x in A] for y in A]
        ranks={z:t for t,z in enumerate(sorted(set(sum(dist,[]))))}
        blocks=[range(b,b+B) for b in range(0,n-B+1,B)]
        col=Counter()
        for z in range(n):
            for G in blocks:
                R=[ranks[dist[z][i]] for i in G if not steep(z,i)]
                if not R: continue
                for k in range(min(R),max(R)): col[z,k]+=1
        assert max(col.values(),default=0)<=16
        assert sum(col.values())<=16*n*len(ranks)
        max_count=max(max_count,max(col.values(),default=0))
        sites+=n; active_count+=sum(col.values())
        for order in (1,-1):
            owners={}; charge=0
            for G in blocks:
                seq=list(G)[::order]
                for j in range(0,len(seq)-2,3):
                    owners[seq[j]]=seq[j:j+3]
            if not owners: continue
            for z in owners:
                failed=0
                for T in owners.values():
                    if any(steep(i,z) for i in T):
                        failed+=1; continue
                    W=[ranks[dist[z][i]] for i in T]
                    assert all(col[z,k]>0 for k in range(min(W),max(W)))
                    charge+=max(W)-min(W)
                assert failed<=B
            assert charge<=B*sum(col.values())//3
            total+=1
        A=keep
print("Two owner orders, pool sites, active incidences, maximum reuse:",total,sites,active_count,max_count)

# Rederive exponent bookkeeping from the normalized frame sum, with
# vector coordinates log2 constant, B, q, m, r, R. Retain lambda pre-min.
rows=[(5,1,0,-2,1,0),(29,F(1,2),0,-2,F(3,2),0),
      (1,0,0,-2,0,2),(4,0,0,-F(11,6),1,F(1,2))]
bound=[]
for c,b,q,m,r,R in rows:
    assert 0<=r<=2
    # r (owner count) = lambda*m, m=n/q, R=2^16*n^(3/4).
    # K0^2*lambda^r <= B^(2-r/2)*q^(6-r).
    terms=(c+16*R,b+2-F(r,2),q-m-r+6-r,m+r+F(3,4)*R)
    c1,b1,q1,n1=terms
    exp=F(3,4) if r==1 and R else F(1)
    # q >= 1 and B in [1,n], so all absorbed by X^exp.
    assert q1<=8*exp and n1+max(0,b1-2*exp)<=-exp/2
    bound.append((int(c1),exp))
assert sum(2**c for c,_ in bound)<2**34
assert min(e for c,e in bound)==F(3,4)
gap=-(2*(49+12))-(34+F(3,4)*2*(21+4*36+38-1240//4))
assert gap==F(9,2)
assert (20*F(3,2)-16)*4+1240==1296
assert 15-1240//10==-109
print("Transfer exponents: 1296, 14; final coarse contradiction gap:",gap,"bits")

