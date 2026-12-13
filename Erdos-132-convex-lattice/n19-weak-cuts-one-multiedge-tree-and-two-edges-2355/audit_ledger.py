"""Literal side/leg/arm masks, independent of the submitted score word code."""
from itertools import product
from collections import Counter
from fractions import Fraction as Q
assert __debug__
# Vacancies: signed selections and absent marks as two-bit masks.
# Occupied: absent arms on the left and right as two-bit masks.
opts=[(occupied,a,b) for occupied in [0,1] for a,b in product(range(4),repeat=2)]
def n(x):return x.bit_count()
def tag(A):
    c,x,y=A
    return "C"+str(n(x)+n(y)) if c else "FAB"[n(y)]+str(n(x))
def score(A):
    c,x,y=A
    return 1-n(x)-n(y) if c else n(x)-n(y)
def conflict(A,B):
    if A[0] and B[0]:return False
    if A[0] or B[0]:
        C,V,side = (A,B,A[2]) if A[0] else (B,A,B[1])
        if side:return False
        # Cut-F needs a selected full vacancy; C-A2 needs a
        # double-selected half-marked vacancy.
        return bool(V[1]) and (not V[2] or (V[1]==3 and n(V[2])==1))
    if n(A[1])+n(B[1])>=3:
        if A[1]==3 and A[2]!=3:return True
        if B[1]==3 and B[2]!=3:return True
    if not A[2] and not B[2] and A[1] and B[1]:return True
    for U,V in [(A,B),(B,A)]:
        if U[1]==3 and ((U[2]==0 and V[2]!=3) or
                        (n(U[2])==1 and V[2]==0)):return True
    return False
coarse=set()
count=Counter()
adj=Counter()
labels=Counter()
for l,m,r in product(opts,repeat=3):
    W=l,m,r
    if sum(A[0] for A in W) not in (1,2):continue
    value=sum(map(score,W))
    if value<2 or tag(l)=="F2" or tag(r)=="F2":continue
    coarse.add(tuple((a,n(b),n(c)) for a,b,c in W))
    count["initial"]+=1
    assert value<=4
    if conflict(l,m) or conflict(m,r):continue
    assert value==2
    count["balanced"]+=1
    if tag(l)=="F1" or tag(r)=="F1":continue
    assert sum(A[0] for A in W)==2
    if m[0]:
        a,b=(l,m) if l[0] else (m,r)
        assert not a[2] and not b[1] and "C0" in (tag(a),tag(b))
        adj[tag(a),tag(b)]+=1
    else:
        if tag(m)=="F2":
            assert n(l[2])==n(r[1])==1 and not l[1] and not r[2]
        else:
            assert tag(l)==tag(r)=="C0"
        if tag(m)=="A1":
            # Marked cross edge joins row i on the left to row 1-i
            # on the right. Read from its unique selected endpoint.
            i=0 if m[2]==2 else 1
            side=0 if m[1]==1 else 1
            assert (side==i) != (side==1-i)
        labels[tuple(map(tag,W))]+=1
assert len(coarse)==172
assert labels==Counter({("C1","F2","C1"):4,("C0","A1","C0"):4,
                        ("C0","B2","C0"):1,("C0","F0","C0"):1})
print("literal masks",count["initial"],"balanced",count["balanced"],"coarse",len(coarse))
print("adjacent C-C",sorted(adj.items()))
print("residuals",sorted(labels.items()))
# Directed scale and sign checks. chi+psi exceeds pi/4 at p=1/8.
p=Q(1,8)
assert 8-p>Q(14,5)**2
assert (2-p-p*Q(14,5))/(2*(1+p))<Q(7,10)
def facts(x,y,u,k):
    p=x*y*u
    a,b=(x+y)/2,(x-y)/2
    H2=1+p-a*a
    C2=1-b*b
    assert C2-H2==x*y-p
    assert b*b+H2+k*k==1+p-x*y+k*k
    # W=0, R=(a,H), N=(x,k), S=(b,H+k). Reversing both
    # vectors about old R exchanges x,y and negates k.
    assert a-b==y and a-x==-b
    assert (1+k*k/(x*x))*x*x==x*x+k*k
    assert (1+k*k/(y*y))*y*y==y*y+k*k
    # p=abu reduced projections for the half-marked chart.
    i=(x-u*y)/2;j=(y-u*x)/2
    assert 1-2*x*i+x*x==1+p
    assert 1-2*y*j+y*y==1+p
    assert (x/2-i)==u*y/2
rows=0
for a,b,c,d in product((1,3,7,11,16),repeat=4):
    for sign in (-1,0,1):
        facts(Q(a,16),Q(b,16),Q(c,16),sign*Q(d,256))
        rows+=1
print("rational identity checks including signed k and zero",rows)
