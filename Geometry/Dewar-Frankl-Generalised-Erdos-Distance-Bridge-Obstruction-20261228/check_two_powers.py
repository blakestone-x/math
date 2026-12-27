"""Exact finite local checks of the paired determinant bound in two-powers.md.

Use Python 3.10+ with assertions. The simulated local actions do not need
to be simultaneous reductions of one global rotation.
"""
from collections import Counter
from fractions import Fraction as F
from itertools import combinations, product
from math import gcd, prod
from random import Random


def valuation(z, p):
    if not z:
        return float("inf")
    n,d = z.numerator,z.denominator
    power=0
    while n%p == 0:
        n//=p
        power+=1
    while d%p == 0:
        d//=p
        power-=1
    return power


def local_factor(u,v,p,k):
    # Compute the SQUARE of the local factor by the three partitions
    # AB|CD, AC|BD, AD|BC of the four forms x,y,x+u(y-x),x+v(y-x).
    rows=((F(1),F(0)),(F(0),F(1)),(1-u,u),(1-v,v))
    def power(i,j):
        a,b=rows[i]
        c,d=rows[j]
        e=valuation(a*d-b*c,p)
        if all(z.denominator%p for z in (a,b,c,d)):
            e=min(e,k)
        return e
    options=(power(0,1)+power(2,3),power(0,2)+power(1,3),
             power(0,3)+power(1,2))
    return F(p)**min(options), options


def residue(a,m):
    return a.numerator*pow(a.denominator,-1,m)%m


class Digit:
    """Joint local law from one common pair of independent Haar inputs.

    Condition on the input residues. If both multipliers are integral the
    outputs are fixed. Otherwise use the output of greatest expansion as
    a variable; the second output is determined by it and the first input.
    This keeps shared high digits when both multipliers expand on one side.
    """
    def __init__(self,p,k,u,v):
        self.m=m=p**k
        self.swap=valuation(u,p)>valuation(v,p)
        if self.swap:
            u,v=v,u
        self.q=p**max(0,-valuation(u,p))
        self.step=m//min(m,self.q)
        self.a=residue(u*self.q,m)
        self.b=residue(v/u if self.q>1 else v,m)
        self.u,self.v=u,v

    def output_key(self,z,w):
        if self.swap:
            z,w=w,z
        if self.q==1:
            return z,w
        return z%self.step,(w-self.b*z)%self.m

    def input_key(self,x,y):
        delta=y-x
        if self.q==1:
            z,w=(x+self.a*delta)%self.m,(x+self.b*delta)%self.m
            return z,w
        if delta%min(self.m,self.q):
            return None
        return ((x+self.a*(delta//self.q))%self.step,(1-self.b)*x%self.m)

    def brute(self,x,y):
        # Independently enumerate every extra digit of y-x. Discard
        # nonintegral outputs before checking their base residues.
        actual=Counter()
        for t in range(self.q):
            delta=y-x+self.m*t
            z,w=x+self.u*delta,x+self.v*delta
            if gcd(z.denominator*w.denominator,self.m)!=1:
                continue
            if self.swap:
                z,w=w,z
            actual[residue(z,self.m),residue(w,self.m)]+=1
        return actual


def brute_digits(stats):
    p=5
    coeffs=tuple(map(F,[0,1,-1,5,-5,10]))+(F(1,5),F(2,5),F(1,25))
    for k in (1,2):
        m=p**k
        for c,d in product(coeffs,repeat=2):
            op=Digit(p,k,c,d)
            index={}
            for z,w in product(range(m),repeat=2):
                index.setdefault(op.output_key(z,w),Counter())[z,w]+=1
            count=0
            for x,y in product(range(m),repeat=2):
                expected=index.get(op.input_key(x,y),Counter())
                assert op.brute(x,y)==expected
                count+=sum(expected.values())
                stats['extra_digit_assignments']+=op.q
            sq,_=local_factor(c,d,p,k)
            assert F(count,m*m*op.q)**2<=sq
            stats['coordinate_checks']+=1


def retained(p,k,r,b):
    # Test both windows using integer powers only.
    l=min(p,r)
    return [(j,s) for j,s in product(range(1,k+1),range(1,b+1))
            if p**(8*j)<=l*r**(16*s) and r**(16*s)<=l*p**(8*j)]


def inverse(u):
    return tuple(1/a for a in u)


def reverse(u):
    return tuple(1-a for a in u)


def split_change(p,j,r,s):
    # Negative unit perturbation permits cancellation on reversed inputs.
    t=F(p**j)
    w=F(1-r**s)
    return t,1/t,w,1/w


def masks(p,k,r,b):
    m,n=p**k,r**b
    zero=(0,0,0,0)
    yield {tuple(j if i==t else 0 for i in range(4)) for t in range(4)
           for j in ([0,1,m//p,2*m//p] if t<2 else [0,1,n//r,2*n//r])}
    H={(i*m//p,i*m//p,j*n//r,j*n//r) for i in range(3) for j in range(3)}
    yield H | {(1,0,0,1),(0,1,1,0)}
    rng=Random(p*k+r*b)
    yield {tuple(rng.randrange(4)*step for step in (m//p,m//p,n//r,n//r))
           for _ in range(14)} | {zero}


def split_pair(p,k,r,b,u,v,stats):
    moduli=((p,k),(p,k),(r,b),(r,b))
    digits=[]
    factors=[]
    for a,c,(base,e) in zip(u,v,moduli):
        digits.append(Digit(base,e,a,c))
        factors.append(local_factor(a,c,base,e))
    square=prod(t[0] for t in factors)
    if all(any(options[i]>min(options) for _,options in factors) for i in range(3)):
        stats['strict_gain_from_local_pairings']+=1
    cost=prod(op.q for op in digits)
    examples=list(masks(p,k,r,b))
    cases=[(S,S,S,S) for S in examples]
    # Also test four different masks. The normalized inequality is
    # success_mass**2 <= det_factor_squared * |A||B||C||D|.
    cases.append((*examples,{(0,0,0,0),(1,0,0,1),(0,1,1,0)}))
    for A,B,C,D in cases:
        index=Counter(tuple(op.output_key(z[t],w[t]) for t,op in enumerate(digits))
                      for z,w in product(C,D))
        count=sum(index[tuple(op.input_key(x[t],y[t]) for t,op in enumerate(digits))]
                  for x,y in product(A,B))
        assert 0<count<=len(A)*len(B)*cost
        assert F(count,cost)**2<=square*len(A)*len(B)*len(C)*len(D)
        stats['different_mask_checks']+=A!=B
        stats['joint_split_mask_checks']+=1
        stats['base_pairs']+=len(A)*len(B)
    return square


def same_prime(p,k,r,b,stats):
    candidates=retained(p,k,r,b)
    assert len(candidates)<=b and all(j<i and s<t for (j,s),(i,t) in
                                     combinations(candidates,2))
    l=min(p,r)
    for (j,s),(i,t) in product(candidates,repeat=2):
        if j>i:
            continue
        u,v=split_change(p,j,r,s),split_change(p,i,r,t)
        for w in (v,inverse(v)):
            same=w==v
            if same and j==i:
                continue
            square=split_pair(p,k,r,b,u,w,stats)
            expected=F(r**(2*s),p**(i if same else i+j))
            assert square<=expected
            assert square**8*l**7<=1
            stats['different_sizes_same_sign' if same else 'opposite_signs']+=1


def different_primes(p,k,r,b,stats):
    first,second=retained(p,k,r,b),retained(r,b,p,k)
    l=min(p,r)
    for (j,s),(i,h) in product(first,second):
        a=split_change(p,j,r,s)
        temp=split_change(r,i,p,h)
        c=temp[2:]+temp[:2]
        for u,v in product((a,inverse(a)),(c,inverse(c))):
            direct=split_pair(p,k,r,b,u,v,stats)
            opposite=split_pair(p,k,r,b,u,reverse(v),stats)
            assert direct<=F(1,p**j*r**i)
            assert opposite<=F(1,p**max(0,j-h)*r**max(0,i-s))
            assert opposite**4*l**7<=1
            stats['two_primes_both_input_orders']+=1
            if 0 in {x+y-1 for x,y in zip(u,v)}:
                assert s==i or j==h
                stats['exact_reversed_cancellations']+=1


def inert_pair(p,k,r,b,stats):
    # The partner is an unramified quadratic ring. Its rotation (1+i*t)/
    # (1-i*t) of norm one has order s of the difference from identity.
    m,n=p**k,r**b
    candidates=retained(p,k,r,b)
    l=min(p,r)
    assert len(candidates)<=b
    for (j,s),(i,t) in product(candidates,repeat=2):
        if j>i:
            continue
        for sign in (1,-1):
            if sign==1 and j==i:
                continue
            a,c=F(p**j),F(p)**(sign*i)
            u,v=r**s,sign*r**t
            def parameters(z):
                return F(1-z*z,1+z*z),F(2*z,1+z*z)
            a1,a2=parameters(u)
            b1,b2=parameters(v)
            norms=((a1-b1)**2+(a2-b2)**2,(1-b1)**2+b2**2,(1-a1)**2+a2**2)
            partner_sq=r**min(2*b,*(valuation(z,r) for z in norms))
            assert partner_sq==r**(2*s)
            sq=local_factor(a,c,p,k)[0]*local_factor(1/a,1/c,p,k)[0]*partner_sq
            assert sq**8*l**7<=1
            digits=(Digit(p,k,a,c),Digit(p,k,1/a,1/c))
            def act(x,y,u1,u2):
                g,h=y[2]-x[2],y[3]-x[3]
                return ((x[2]+u1*g-u2*h)%n,(x[3]+u2*g+u1*h)%n)
            for mask in masks(p,k,r,b):
                index=Counter((digits[0].output_key(z[0],w[0]),digits[1].output_key(z[1],w[1]),
                               z[2:],w[2:])
                              for z,w in product(mask,repeat=2))
                count=0
                for x,y in product(mask,repeat=2):
                    key=(digits[0].input_key(x[0],y[0]),digits[1].input_key(x[1],y[1]),
                         act(x,y,residue(a1,n),residue(a2,n)),
                         act(x,y,residue(b1,n),residue(b2,n)))
                    count+=index[key]
                probability=F(count,len(mask)**2*digits[0].q*digits[1].q)
                assert 0<probability<=1 and probability**2<=sq
                stats['joint_inert_mask_checks']+=1


def main():
    stats=Counter()
    brute_digits(stats)
    for p,k,r,b in [(13,8,173,2),(37,10,41,5),(41,6,37,4),(13,12,173,3),
                    (5,16,617,2),(109,16,113,8),(113,8,109,16)]:
        same_prime(p,k,r,b,stats)
        same_prime(r,b,p,k,stats)
        different_primes(p,k,r,b,stats)
    for p,k,r,b in [(13,24,167,6),(5,4,23,1),(41,8,43,4)]:
        inert_pair(p,k,r,b,stats)
    assert all(stats[name] for name in ('strict_gain_from_local_pairings',
                                        'exact_reversed_cancellations',
                                        'different_sizes_same_sign'))
    for key,value in sorted(stats.items()):
        print(key,value)
    print('All exact paired determinant checks passed.')


if __name__=='__main__':
    assert __debug__
    main()
