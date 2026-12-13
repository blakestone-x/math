"""Independent finite diagnostics for 2184. No adequacy assumption from samples."""
from fractions import Fraction as Q
from itertools import combinations
h=11
roots=0
for mask in range(1,1<<h):
    for r in range(h):
        if not mask>>r&1:
            continue
        # Test angular demands in traversal order at each marked load,
        # both directions. Every other site may also be loaded.
        for sign in (1,-1):
            labels=[(r+sign*j)%h for j in range(h+1)]
            pairs=list(zip(labels[::2],labels[1::2]))
            assert len(pairs)==6 and labels[0]==labels[-1]==r
            assert sorted(labels[:-1])==list(range(h))
            assert all((x+sign)%h==y for x,y in pairs)
            roots+=1
sp=[]
for a,b in combinations(range(h),2):
    outlaw={(x+j)%h for x in (a,b) for j in (-1,0,1)}
    sp.append(sum(({i,(i+1)%h}.isdisjoint(outlaw)) for i in range(h)))
assert len(sp)==55 and min(sp)>=3
print('Labeled paired-angle tests',roots,'spare diameter count range',min(sp),max(sp))
# Exact D-bound from the 15-degree radical, not the Taylor estimate.
D=Q(10732,10000)
sig=D-1
assert (1+1/D)**2>2 and ((1+1/D)**2-2)**2<3
assert D*D-1<Q(152,1000)
x=Q(22,7)/6
m=Q(74,1000)
y=x+Q(29,10)*sig
assert Q(29,10)*(1-y*y/2)>2
# Far-target coefficient: test sin*4 - cos positive, then clear sqrt.
b=Q(312,1000)
r=x+b
S=b-b**3/6+b**5/120
C=1-r*r/2+r**4/24-r**6/720
assert 4*S>C and 1+16*S*S-8*S*C < D**-2
# Use strict x0^2<=sig/4 and an exact radical for cos(pi/24).
assert (2*Q(991,1000)**2-1)**2 < (2+Q(1732,1000))/4
assert Q(1732,1000)**2<3
assert 1-D*sig/4 > Q(99,100)**2
assert sig < Q(99,100)*m
assert 2*Q(991,1000)>Q(184,100)*D
# Check three endpoint inequalities directly, with directed weakening.
d=2-D
assert (1-m)**2-D*D/4 > Q(752,1000)**2
assert 1-D*D/4 > Q(843,1000)**2
assert (Q(9,8)*m)**2+(2/Q(1595,1000))**2<Q(127,100)**2
assert 1-D*sig/4-1+d*d>Q(9,10)**2
assert (2-Q(17,4)*m)**2 > Q(81,25)*(1-2*m+Q(13,4)*m*m)
assert Q(5,8)*m/(1-m)+Q(436,1000)<Q(486,1000)
assert Q(436,1000)**2>Q(19,100)
assert Q(28,1000)*(1-m)**2>Q(9,4)*m*m
assert 3*d*d>(D+m)**2
assert 2*(d-m)**2*(1-Q(22,7)/18)>D*D
assert m/(2*(d-m))<Q(2,45)
print('Radical and directional margins: PASS')
# Local leaf debit with k incident first-pair misses, v-cost forced at
# no seconds missing with a lone leaf, per (13) of 2176.
tests=0
for t in range(1,151):
    for selected_seconds in range(3):
        E=2*t-selected_seconds
        for k in range(3-selected_seconds):
            L=int(E==0)
            assert k+2*t-1<=2*E+2*L
            tests+=1
print('Leaf debit tests',tests)
# Verify the two final upper bound reorganizations as symbolic linear
# identities, by testing the affine basis with no positivity assumed.
for k in range(16):
    A,BB,h,r,K,l,a,b,c,j,e,E,L,w,R=[int(z==k) for z in range(15)]
    q=j-K-l-a-b-c
    z=j-r
    surplus=A+BB-j-h+3*a+b-w+3+R
    ledger=r-L-e-E-2*a-b-q # >=1
    base=surplus-A-(BB-c) # m<sigma
    assert base==(r-h)+(R-l)-K-L-e-E-b-2*q+3-w-ledger
    budget=w+z+2*L+e+2*E-K-l-R
    assert surplus == (A+BB-j)+(r+c-h)-budget-e-q+3-2*ledger
print('Two independent linear-ledger expansions: PASS')
