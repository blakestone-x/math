"""Rational enclosure of exact binary-log coefficients from replay.txt."""
from fractions import Fraction as Q
from pathlib import Path

if not __debug__: raise RuntimeError("Assertions required.")

def natural(q):
    assert 1<=q<=2
    t=(q-1)/Q(q+1)
    n=24
    lo=2*sum(t**(2*j+1)/(2*j+1) for j in range(n))
    hi=lo+2*t**(2*n+1)/((2*n+1)*(1-t**2))
    return lo,hi

def log2bounds(p):
    a,b=natural(2)
    r=p.bit_length()-1
    c,d=natural(Q(p,2**r))
    return r+c/b,r+d/a

def value(pairs):
    x=y=Q()
    for p,q in pairs:
        a,b=log2bounds(p)
        x+=min(a*q,b*q)
        y+=max(a*q,b*q)
    return x,y

def parse(name):
    data=Path(__file__).with_name(name).read_text().splitlines()
    for b,line in enumerate(data,1):
        assert line.startswith(f'b {b} ')
        text=line.split('prime:coefficient ')[1].split()[0]
        yield [(int(p),Q(q)) for item in text.split(',') for p,q in [item.split(':')]]

def show(z):
    sign='-' if z<0 else ''
    return sign+str(abs(z)//10**6)+'.'+str(abs(z)%10**6).zfill(6)

direct=list(parse('direct.txt'))
fast=list(parse('replay.txt'))
assert len(direct)==4 and fast[:4]==direct and len(fast)==6
for b,pairs in enumerate(fast,1):
    x,y=value(pairs)
    if b==1:
        assert x==y==4
        print('b 1 = 4')
    else:
        t=x*10**6
        lo=t.numerator//t.denominator
        assert lo<10**6*x<=10**6*y<lo+1
        assert 0<x or y<0
        print('b',b,show(lo),'< c <',show(lo+1))
