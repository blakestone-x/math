"""Integral and rational diagnostics, not a proof by finite computation."""
from fractions import Fraction as F
from itertools import combinations, product
from math import ceil

# Counts on the actual compressed diagonal grids, not just the upper bound.
count=0
for S in range(0,36):
    for p,q in product(range(8*S+7,8*S+11),range(8*S+7,8*S+14)):
        P,Q=p-3,q-6
        bad=0
        for r,t in product(range(3),range(6)):
            a,b=len(range(r,P,3)),len(range(t,Q,6))
            assert min(a,b)>=S
            total=sum(min(S,a-max(h,0),b-max(-h,0)) for h in range(1-b,a))
            assert total==S*(a+b-S)
            bad+=total
        assert P*Q-bad==(P-3*S)*(Q-6*S)>S*Q
        assert q-1-3*S>=3*(S+1)
        count+=1
print('residue-grid windows:',count)

# Exhaust all order-preserving strict interval matchings at these sizes.
count=0
for q in range(2,10):
    for M in range(1,q):
        for starts,ends in product(combinations(range(q),M),repeat=2):
            pairs=list(zip(starts,ends))
            if any(x>=y for x,y in pairs): continue
            for J in range(1,q+1):
                N=[0]*(q-1)
                for x,y in pairs:
                    if y-x<=J:
                        for gap in range(x,y): N[gap]+=1
                assert max(N)<=min(q-M,J)
            count+=1
print('ordered matchings with all truncated coverages:',count)

count=0
for S in range(1,151):
    W=F(6*S+4,8*S+7)
    def first(w): return 6*S+3+F(9,2)*w+(3*S+F(1,4))/(2*w)
    def second(w): return F(3,2)*S+3+F(9,2)*w+(3*S*(S+1)+F(1,4))/(2*w)
    assert 8*S+7-first(W)==F(16*S*S+388*S+271,16*(3*S+2)*(8*S+7))>0
    assert 8*S+7-second(S)==F(4*S*S+20*S-1,8*S)>0
    if F(S,3)>=W:
        assert first(F(S,3))==second(F(S,3))
        assert 8*S+7-first(F(S,3))==F(4*S*S-4*S-3,8*S)>0
    for w in [W,F(S),F(S+W,2)]:
        J=ceil(3*w)
        beta=J-3*w
        saved=2*sum(3*w-i for i in range(J))
        assert saved==9*w*w+3*w+beta*(1-beta)
        H=min(S+1,J)
        # Compare the unexpanded matched cost inequalities directly.
        q=8*S+7
        assert 3*w*(q-S-1)-saved>q*w+3*H*S
        count+=1
print('cost and endpoint guards:',count)

def families(n,k):
    for h in range(k+1):
        for holes in combinations(range(1,n),h):
            yield set(range(n+1))-set(holes)

count=0
for m,n in product(range(4,12),repeat=2):
    k=(min(m,n)-1)//2
    for A,B in product(families(m,min(2,k)),families(n,min(2,k))):
        sums={a+b for a in A for b in B}
        assert all(len({u%t for u in sums})==t for t in (m,n))
        assert len(sums)>=max(len(B)+m,len(A)+n)
        count+=1
print('dense integer sumsets (both modulus orders):',count)

# Folded angular ticks exactly preserve chord order (no floating cosine).
# One T step is four ticks; both endpoints may cross a fold by one tick.
count=0
for S in range(6):
    for p,q in product((8*S+7,8*S+9),(8*S+7,8*S+23)):
        A=[0]+list(range(S+1,p+S))
        B=[0]+list(range(S+1,q+S))
        U=sorted({a+b for a in A for b in B})
        assert len(U)==p+q-1+S
        for left,right in product((-1,0,1),repeat=2):
            half=left+4*U[-1]-right
            def folded(t):
                r=t%(2*half)
                return min(r,2*half-r)
            values=[folded(left+4*z) for z in U]
            assert all(x<y for x,y in zip(values,values[1:]))
            assert 4*(max(p,q)-S)<half
            assert 4*max(max(A),max(B))<half
            for x,y in ((A,B),(B,A)):
                for i in range(1,len(x)-1):
                    if x[i+1]-x[i]==x[i]-x[i-1]==1:
                        assert all(2<left+4*(x[i]+j)<half-2 for j in y)
            count+=1
print('extremal hole and angular-fold cases:',count)
