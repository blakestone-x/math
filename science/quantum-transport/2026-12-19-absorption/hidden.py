"""Additional exact brackets on auxiliary heat, conditional on verified row 2."""
from fractions import Fraction as Q
from pathlib import Path
import json

if not __debug__:raise RuntimeError('Assertions required')
row=json.loads(Path(__file__).with_name('data.json').read_text(),parse_float=Q,parse_int=Q)[2]
v=row['v']; p=1-row['survival']
assert v==Q('1.538') and p==Q('.005')
# Machin, alternating bounds
def arctan(n,j):
    return sum(Q((-1)**k,(2*k+1)*n**(2*k+1)) for k in range(j))
l=16*arctan(5,12)-4*arctan(239,13)
u=16*arctan(5,13)-4*arctan(239,12)
assert Q('3.14159265358979')<l<u<Q('3.14159265358980')
a=row['center']
r=row['radius']
auxlo=auxhi=0
debitlo=debithi=0
for i in [None,0,2]:
    if i is None:
        Tmin=Tmax=Q(2)
        xlo=xhi=-v
    else:
        beta=-a[i+1]
        Tmin=1/(beta+r[i+1])
        Tmax=1/(beta-r[i+1])
        assert 1<Tmin<Tmax<2 and -a[i]>r[i]>0
        # x=mu_i-v=v+a[i]*T
        xlo=v+(a[i]-r[i])*Tmax
        xhi=v+(a[i]+r[i])*Tmin
        assert 0<xlo*xhi and xlo<xhi
    auxlo+=p*(u*u*(1-Tmax*Tmax)/6-max(xlo*xlo,xhi*xhi)/2)
    auxhi+=p*(l*l*(1-Tmin*Tmin)/6-min(xlo*xlo,xhi*xhi)/2)
    debitlo-=p*v*xhi
    debithi-=p*v*xlo
print('Electrical debit',float(debitlo),float(debithi))
print('Auxiliary heat out',float(auxlo),float(auxhi))
print('Cold heat out, visible',float(Q('.3149945')-Q('1.517619')-auxhi),
      float(Q('.3149948')-Q('1.5176184')-auxlo))
print('Entropy production',float(Q('1.5176184')/2-Q('.3149948')),
      float(Q('1.517619')/2-Q('.3149945')))
assert Q('.02342935')<debitlo<debithi<Q('.02342953')
assert Q('-.06115829')<auxlo<auxhi<Q('-.06115787')
assert Q('-1.14146663')<Q('.3149945')-Q('1.517619')-auxhi
assert Q('.3149948')-Q('1.5176184')-auxlo<Q('-1.14146531')
