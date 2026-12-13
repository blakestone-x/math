"""Independent finite diagnostics for the connected eight-path proof."""
from itertools import combinations, product
from collections import Counter
def subsets(xs):
    for j in range(len(xs)+1):
        for c in combinations(xs,j):
            yield set(c)
records=Counter()
for h,t,S,O,H,R in product(range(3),range(3),subsets(range(2,8)),range(3),
                           subsets(range(2,7)),range(3)):
    s=len(S); i=t+int(h==0); j=s+O-int(h==2)
    ea=len(H)+R; e=ea+h
    if h==2 and O==0: continue
    if not(5<=e<=7 and 0<=j<=5 and e+10-t+j>=20):continue
    if e==7 and not t:continue
    assert j>=4 and ea+11-i+s+O==e+10-t+j
    if O==2 and S & {2,3,6,7} and R:continue
    if any({k,k+1,k+2}<=S and H&{k,k+1} for k in range(2,6)):continue
    B=11-i
    if not any(alpha+k<=2*i-1 and 2*s<=2*(k+B-8+alpha)+len(S&{3,6})
               for alpha in range(9) for k in range(1,B+1)):continue
    assert i>=1 and s<=i+3
    records['incidence']+=1
    if s==i+3:
        assert {3,6}<=S and ea+O>=6
        # In the both-incidences branch the common selected angle
        # exceeds tau, and neither an adjacent nor one-apart pair
        # of selected positions admits a mark along its intervening run.
        if any(d-c<=2 and H&set(range(c,d)) for c,d in combinations(sorted(S),2)):continue
        # A marked odd-length interval with equal endpoint turns forces tau.
        if any((d-c)%2 and set(range(c,d))<=H for c,d in combinations(sorted(S),2)):continue
        raise AssertionError((h,t,S,O,H,R))
    assert ea+O>=7
    if s<3:
        assert h<=1 and S=={4,5} and O==2
        assert {1,8,7,2}|{k+d for k in S for d in (-1,1)}==set(range(1,9))
        records['eight centers']+=1
        continue
    assert len(H)==5 or (len(H)==4 and R==2)
    if len(H)==5:
        records['all hinges']+=1
        continue
    # The missing hinge is at k in zero-based turn *boundaries*.
    k,=set(range(2,7))-H
    u=k-1
    positions={v-2 for v in S}
    if u>3:
        u=6-u
        positions={5-p for p in positions}
    if min(positions)<u<=max(positions):
        word=''.join('x' if t%2==0 else 'y'
                     for t in list(reversed(range(u)))+list(range(6-u)))
        assert word in ('xxyxyx','yxxyxy','xyxxyx')
        if u==3:
            assert len(positions)>=3
            if all(word[t]=='x' for t in positions):
                assert {0,2}<=positions or {3,5}<=positions
        records['both']+=1
    else:
        width=(u if max(positions)<u else 6-u)
        assert width in (4,5)
        if width==4:
            assert len({v%2 for v in positions})==2
        records['single']+=1
print('Relaxed integer rows:',sorted(records.items()))
# Laurent phases: a=exp(i*x/2), b=exp(i*y/2), c=exp(i*tau/2).
# Use integers modulo 101. Multiplication by a^6 b^6 c^6 clears
# negative powers. Degree <=12 in each variable, so the tensor
# grid is unisolvent. All coefficients of differences have abs <20.
p=101
inv=lambda z:pow(z,-1,p)
diff=lambda z:(z-inv(z))%p
for a,b,c in product(range(1,14),repeat=3):
    def imag(w):
        Z=1
        for t in w:Z=Z*t%p
        E=inv(Z)
        v=0
        for t in w[:-1]:
            E=-E*t*t%p
            v+=diff(E)
        return v%p
    assert imag([a,a,b,a,b,a])==(diff(a*a)-diff(b*b))%p
    assert imag([b,a,a,b,a,b])==-diff(a*inv(b))%p
    assert imag([a,b,a,a,b,a])==0
    A=a*b*inv(c*c); B=b*inv(a)
    assert imag([a,b,c,c,c,c])==(diff(c**4*B)-diff(c**4*A)+(c*c+inv(c*c)-1)*diff(A))%p
print('Four Laurent phase identities on 2197 tensor nodes each.')
