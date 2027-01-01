"""Independent finite and symbolic checks for late.tex and perturb.tex.

Run from a copy of the packet with Python 3.10+ and SymPy. No Lean or network
access is used. The last check reads transcripts and cannot replace a build.
"""
from fractions import Fraction as Q
from itertools import product
from math import comb
from pathlib import Path
import re
import sympy as S

root = Path(__file__).resolve().parent


def dilation():
    # Work with arbitrary space-time fields. Verify the coefficients of
    # every derivative, including the pressure gradient and divergence.
    X = S.symbols("x:3")
    a = S.symbols("a:3")
    d, nu, t = S.symbols("d nu t", positive=True)
    data = {t: t*d**2/nu, **{x: z+d*x for x, z in zip(X, a)}}
    fields = [S.Function("u"+str(i))(*X, t) for i in range(3)]
    p = S.Function("p")(*X, t)
    pull = lambda z: z.subs(data, simultaneous=True)
    def equations(u, p, visc):
        def div(v):
            return sum(v[i].diff(x) for i, x in enumerate(X))
        yield div(u)
        for i, x in enumerate(X):
            yield (u[i].diff(t) - visc*sum(u[i].diff(y, 2) for y in X)
                   + div([u[i]*z for z in u]) + p.diff(x))
    # Use independent new variables to avoid notational differences in
    # the unevaluated Subs objects SymPy uses for transparent chain rules.
    y = S.symbols("y:3")
    w = S.symbols("w")
    Y = {**dict(zip(X,y)),t:w}
    evalat = dict(zip(y+(w,),tuple(data[x] for x in X)+(data[t],)))
    expected = list(equations(fields, p, nu))
    result = list(equations([d/nu*pull(z) for z in fields], d**2/nu**2*pull(p), 1))
    for i, (u, v) in enumerate(zip(result,expected)):
        factor = d**2/nu if i == 0 else d**3/nu**2
        v = v.xreplace(Y)
        # Apply the known coefficients to physical derivatives and rewrite
        # the substituted jets as formal symbols with the same arguments.
        assert u != 0
        def jets(expr):
            def label(z, variables):
                tag = z.func.__name__
                return S.Symbol(tag+'_'+''.join(sorted(variables)))
            def sub(s):
                deriv = s.expr
                assert isinstance(deriv, S.Derivative)
                assert len(s.variables) == len(s.point)
                mapping = dict(zip(s.variables, s.point))
                assert list(deriv.expr.xreplace(mapping).args)==list(evalat.values())
                ids = [str(list(evalat.values()).index(mapping[v])) for v in deriv.variables]
                return label(deriv.expr, ids)
            expr = expr.replace(lambda r: isinstance(r,S.Subs), sub)
            def plain(z):
                assert tuple(z.args)==tuple(evalat.values())
                return label(z,[])
            return expr.replace(lambda r: r.is_Function, plain)
        def physical(expr):
            def deriv(z):
                assert tuple(z.expr.args)==tuple(evalat)
                ids = [str(list(evalat).index(v)) for v in z.variables]
                return S.Symbol(z.expr.func.__name__+'_'+''.join(sorted(ids)))
            expr=expr.replace(lambda r:isinstance(r,S.Derivative),deriv)
            return expr.replace(lambda r:r.is_Function,lambda z:S.Symbol(z.func.__name__+'_'))
        assert S.expand(jets(u)-factor*physical(v)) == 0
    # Derivative of pressure kernel O(L^-4) against O(L) mass on dyadic shells.
    assert sum(Q(1,8)**k for k in range(24)) < Q(8,7)
    print("Unforced dilation verified for divergence and all three momentum components.")


def orbits():
    tests=0
    for q,H in product([Q(101,100),Q(9,8),Q(4,3),Q(2),Q(7,2)], [Q(3), Q(71,5)]):
        P=2*H*(1+q)/(q-1)
        for k in range(-34,35):
            a,b=q**k,q**(k+1)
            assert (P-H)*b-(P+H)*a==H*(a+b)>0
            # Reindexing for DSS, energy, and the truncated distribution.
            assert (P*a*q)==P*b
            assert sum(q**(3*i) for i in range(-40,k+1)) < a**3/(1-q**(-3))
            tests+=1
        for R in [1,2,11,101]:
            for h in [Q(i,13) for i in range(14)]:
                s=Q(1)
                while s*q <= 1+h/R:
                    s*=q
                assert 0<=h-(s-1)*R<=(q-1)*(R+1)
                assert 0<=s*s-1<=(2*h/R+(h/R)**2)
        D=Q(13,11)
        bound=D*q*q+Q(1,1000)
        for k in range(40):
            lo,hi=q**(2*k),q**(2*k+2)
            for j in range(14):
                t=lo+(hi-lo)*Q(j,13)
                assert t<=hi<hi*D<bound*t
    print(f"Checked {tests} two-sided orbit gaps, scaled distributions, mesh and late windows.")


def powers():
    half=Q(1,2)
    coarse=Q(7,4)
    trace=Q(5,3)
    cutoff=Q(3,5)
    b=Q(8,5)
    assert 1/cutoff==trace<coarse
    assert min(trace,4-trace)>b>Q(3,2)
    assert 3/cutoff>4
    assert 4-coarse==Q(9,4) and min(2*b,4-coarse)>trace
    assert 2*4>5
    flux=3*coarse/2-1
    assert flux==Q(13,8)<trace
    assert max(coarse-b,coarse-2,3*half+coarse/2-4,flux,0)<trace
    x=trace
    for value in [Q(3,2),Q(5,4),Q(7,8),Q(5,16),0]:
        x=max(0,3*x/2-1)
        assert x==value
    # Both exponent functions are affine. Include the endpoint only to
    # test the estimates, never the exponential number of trials there.
    for s in [Q(0),half]:
        gamma=1-2*s
        h=Q(7,20)
        assert 3*h>gamma and h<1-cutoff
        assert 2*s-trace<0
        assert gamma-1+3-3*h-(3-trace)*cutoff==Q(23,20)-2*s>0
        assert gamma-1+2*s==0
    assert -1+3*(1-cutoff)==Q(1,5)
    assert Q(1,10)-2*Q(1,40)==Q(1,20)
    print("Checked energy descent, pressure and force exponents, Sobolev costs and averaging.")


def trials():
    total=0
    for n in range(1,10):
        # The fixed background eliminates sites at cost a^2 per site.
        # For each small configuration let both hits and later removals
        # vary arbitrarily among the sites. Worst case is total overlap.
        for h,d in product(range(1<<n),repeat=2):
            H=h.bit_count()
            D=d.bit_count()
            if D*2<=H:
                assert (h & ~d).bit_count()*2>=H
            if D*2>=n:
                r=Q(1,2**n)
                a=Q(3,7)
                w=(2*n-1)*r
                assert w*a*a<=4*r*D*a*a
            total+=1
        for num in [1,2,5,10,11]:
            p=Q(num,11)
            mu=n*p
            mass=[comb(n,k)*p**k*(1-p)**(n-k) for k in range(n+1)]
            assert sum(mass)==1
            assert sum(t*(k-mu)**2 for k,t in enumerate(mass))==mu*(1-p)
            assert sum(t for k,t in enumerate(mass) if 2*k<=mu)<=4/mu
    # A mere 1/2 retention guarantee chosen after observing successes
    # cannot replace deterministic preselection.
    hits=0b00001111
    retained=0b11110000
    assert retained.bit_count()==4 and not (hits & retained)
    print(f"Checked {total} paired subsets, finite binomial bounds and an order-of-selection control.")


def transcripts():
    log=(root/'recurrence-lean-run.txt').read_text(encoding='utf8')
    assert not re.search(r'error:|warning:|sorry|admit',log,re.I)
    assert log.count('Exit 0')==2
    expected=[]
    for name in ('SingularOrbits','GaussianProbes'):
        s=(root/(name+'.lean')).read_text(encoding='utf8')
        seq=re.findall(r'^theorem (\w+)',s,re.M)
        assert seq==re.findall(r'^#print axioms (\w+)',s,re.M)
        assert not re.search(r'\b(?:axiom|sorry|admit)\b',s)
        expected.extend(name+'.'+x for x in seq)
    assert len(expected)==14
    actual=re.findall(r"^'([^']+)' depends on axioms: \[propext, Classical.choice, Quot.sound\]$",log,re.M)
    assert actual==expected
    print("14 transcript entries agree with the two Lean sources. This script does not run Lean.")


if __name__=='__main__':
    if not __debug__:
        raise RuntimeError("Run without -O so that checks are active.")
    dilation()
    orbits()
    powers()
    trials()
    transcripts()
    print("Finite and symbolic checks passed. No claim of PDE or external theorem verification.")
