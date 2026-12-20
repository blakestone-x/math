"""Conditional lower bound on heat for the steady forward two-probe bridge.
Input is an audit envelope, not signed raw instrument readings. Read meter.md.
"""
from fractions import Fraction as F
from math import exp, log1p
import json, sys

k=F("1.380649e-23")
h=F("6.62607015e-34")
e=F("1.602176634e-19")
D=10**44
def up(n,d):
    return -(-n//d)

def decaye(x):
    """Bounds on exp(-x), in integer units of 1/D."""
    if x<0:
        raise ValueError("Expected nonnegative argument")
    if x>128:
        # exp(1)>5/2, (5/2)^128 > 10^44
        return 0,1
    l=int(x*D//256)
    u=int(-(-x*D//256))
    a=b=s=t=D
    for j in range(1,29):
        a=a*l//(D*j)
        b=up(b*u,D*j)
        s+=a
        t+=b
    t+=up(b,29)
    for _ in range(8):
        s=s*s//D
        t=up(t*t,D)
    return D*D//t,up(D*D,s)

def trial(z,B,i):
    # Only a hint. The rational certificate works at any nonnegative r.
    try:
        q=exp(-float(z))
        C=float(B)
        A=C+1
        def amount(t):
            return log1p(q)-A*log1p(q*exp(-t/A))+C*log1p(q*exp(-t/C))
        l,u=0.,max(1.,64*A)
        for _ in range(65):
            r=(l+u)/2
            if amount(r)<float(i):
                l=r
            else:
                u=r
        return F(str((l+u)/2))
    except (OverflowError,ValueError,ZeroDivisionError):
        return F(0)

def upper(z,B,r):
    """Upper sums for K(infty), A(r), independently truncating each Fermi tail."""
    A=1+B
    q0,q1=decaye(z)
    _,u1=decaye(z+r/A)
    v0,_=decaye(z+r/B)
    u0,_=decaye(z+r/A)
    _,v1=decaye(z+r/B)
    vals=[q0,q1,u0,u1,v0,v1]
    powers=[D]*6
    cap=w=F(0)
    for j in range(1,66):
        powers=[up(p*d,D) if ix%2 else p*d//D for ix,(p,d) in enumerate(zip(powers,vals))]
        q,Q,u,U,v,V=powers
        cap+=F(Q if j%2 else -q,D*j)
        def top(m,lo,hi):
            a=m*(j*r-m)
            return a*(Q if a>0 else q)+m*m*hi
        def bottom(m,lo,hi):
            a=m*(j*r-m)
            return a*(q if a>0 else Q)+m*m*lo
        # Hot integral uses odd partial sum, cold integral uses even partial sum.
        if j%2:
            w+=(top(A,u,U)-(bottom(B,v,V) if j<65 else 0))/(D*j*j)
        else:
            w+=(top(B,v,V)-bottom(A,u,U))/(D*j*j)
    return cap,w

def read(a):
    mandatory={'voltage_min_V','current_min_A','hot_max_K','cold_min_K','channels_max','heat_max_W','model'}
    if set(a)!=mandatory or a['model']!='forward-full-contacts-steady':
        raise ValueError('Require exactly the documented fields and model')
    n=a['channels_max']
    if type(n) is not int or n<1:
        raise ValueError('Require a positive integer channel ceiling')
    if any(type(v)!=str for key,v in a.items() if key!='channels_max'):
        raise ValueError('Supply SI limits as decimal strings')
    V,I,H,C,L=map(F,[a[p] for p in ('voltage_min_V','current_min_A','hot_max_K','cold_min_K','heat_max_W')])
    if min(I,V,C)<=0 or H<=C or L<0:
        raise ValueError('Require positive inputs and ordered temperatures')
    E=k*(H-C)
    z=(e*V+2*h*I/e)/E
    B=C/(H-C)
    i=h*I/(e*n*E)
    base=V*I*(1+B)+(h/e**2)*I*I*(1+2*B)
    r=trial(z,B,i)
    cap,w=upper(z,B,r)
    floor=base+n*E*E/h*max(0,r*i-w)
    verdict=('EXCLUDED_CURRENT' if i>cap else
             'EXCLUDED_HEAT' if floor>L else 'INCONCLUSIVE')
    return {'decision':verdict,'witness_r':str(r),'heat_floor_W_units_1e-24':floor*10**24//1,
        'reversible_floor_W_units_1e-24':V*I*(1+B)*10**24//1}

def unique(pairs):
    if len(dict(pairs))!=len(pairs):
        raise ValueError("Duplicate JSON key")
    return dict(pairs)

if __name__=='__main__':
    if len(sys.argv)!=2:
        raise SystemExit('Usage: python3 meter.py limits.json')
    with open(sys.argv[1],encoding='utf-8') as f:
        print(json.dumps(read(json.load(f,object_pairs_hook=unique)),indent=2))
