from fractions import Fraction as Q
from math import comb, factorial
from itertools import permutations
def det(M):
    n=len(M); result=0
    for p in permutations(range(n)):
        term=Q((-1)**sum(p[i]>p[j] for i in range(n) for j in range(i+1,n)))
        for i,j in enumerate(p): term*=M[i][j]
        result+=term
    return result
b=Q(17,5); clo=Q(32,5); chi=Q(169,25)
def lo(c): return (-175*c*c+3240*c-11157)/255
def hi(c): return (25*c*c-220*c+722)/35
def LB(c,d): return [[b-2,c-b-1,d-c-1],[b,c-1,d-b],[2*b-2,b+c-1,b+d-2]]
def CS(c,d): return [[1+c-2*b,1+d-b-c],[c-1-b,d-2*b]]
# All polynomial identities in c have degree <=2 after cancellation.
for c in (Q(0),Q(1),Q(2)):
    assert hi(c)-lo(c)==(50*c-339)**2/1785
    assert lo(c)-(2*c-b)==-7*(5*c*c-78*c+294)/51
    assert lo(c)-(c-1)**2/b==-2*(5*c-39)*(25*c-144)/255
    assert 4*b-(1+2*b-c)**2/(4-b)-hi(c)==-(50*c*c-678*c+2277)/21
    assert det(LB(c,lo(c)))==0
    assert det(LB(c,lo(c)+1))==b*(4-b)
    assert det(CS(c,hi(c)))==0
    assert det(CS(c,hi(c)+1))==2-b
assert 2*b-1<clo and (b-1)**2<clo and chi<1+b*b/2
assert 50*chi<339
for c in (clo,chi):
    assert 5*c*c-78*c+294<0
    assert 50*c*c-678*c+2277<0
    assert 5*c<39 and 25*c>144
# Convex quadratics negative throughout between endpoints.
assert lo(clo)<Q(48,5)<hi(clo)
# f(x) safe, exact sparse integer coefficient accumulation.
P0={20:1,27:-3,34:1,44:2,68:-1}; P1={5:2,15:-2,22:-2,39:2}; P2={10:1,17:-1}; D={0:1,10:-2,27:2,34:-1}
F=[0]*83
for arr,shift,sgn in ((P0,0,1),(P1,32,1),(P2,64,1),(D,48,-1)):
    for k,v in arr.items(): F[k+shift]+=sgn*v
assert all(v==0 for v in F[:20])
F=F[20:]
g=[sum(F[i]*comb(k-i+2,2) for i in range(k+1)) for k in range(60)]
assert g[0]==1 and sum(g)==37
for k in range(63):
    assert F[k]==sum(g[k-j]*coef for j,coef in enumerate((1,-3,3,-1)) if 0<=k-j<60)
H=[sum(g[k]*comb(59-k,j) for k in range(60-j)) for j in range(60)]
assert min(H)==1 and all(v>0 for v in H)
# Strict rational failure witnesses, Taylor enclosure.
def taylor(a):
    return sum((-a)**k/Q(factorial(k)) for k in range(41))
err=Q(11,10)**41/factorial(41)
margin=24*4*8*err
bad=[]
for d in (hi(chi),Q(5389,500)):
    rates=[Q(0),Q(1),b,chi,d]
    entries=[taylor(v/10) for v in rates]
    assert max(rates)/10<Q(11,10)
    assert all(abs(v)<2 for v in entries)
    approx=det([[entries[abs(i-(j+1))] for j in range(4)] for i in range(4)])
    assert approx+margin<0
    bad.append(float(approx))
    if d==hi(chi):
        assert -Q(4,10**6)<approx-margin and approx+margin<-Q(3,10**6)
assert det(LB(chi,Q(5389,500)))==Q(7,12500)
assert det(CS(chi,Q(5389,500)))==Q(1,2500)
# Exact identity for the constant-time exceptional coefficient.
for B in (Q(0),Q(1),Q(2),Q(3),Q(4)):
    A=1-B+B*B
    assert A*A-3*A*B+2*A*B*B+B*B-B**4==(B-1)**3*(2*B-1)
print({'safe_coefficients':len(H),'minimum':min(H),'safe_g_at_1':sum(g),'negative_witnesses':bad,'core_dets':['7/12500','1/2500']})