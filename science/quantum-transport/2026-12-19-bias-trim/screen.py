"""H to C, no probe readout. The through-power test can only reject."""
import sys
import json
from fractions import Fraction as F
from math import isqrt
from pathlib import Path

if not __debug__:
    raise RuntimeError("Run with assertions enabled")

rows={r['name']:r for r in json.loads(Path(__file__).with_name('inputs.json').read_text(),parse_float=F)}
tones={'A':F('.3282'),'B':F('.3454'),'C':F('.2646')}
half=F('.00002')
error=F('.001')


def bounds(name,shift=None):
    row=rows[name]
    G=row['roots'][0]
    x=tones[name]
    g=row['angles'][0]
    a,b=(1-g*g)/(1+g*g),2*g/(1+g*g)
    eta=row['phase'] if shift is None else F(0)
    for c,y in G:
        if shift is not None and abs(y)==min(abs(t) for _,t in G):
            c+=shift*abs(y)
        z=x-c
        u=z*z+y*y
        r,s=(z*z-y*y)/u,-2*z*y/u
        a,b=a*r-b*s,a*s+b*r
        d=F(isqrt((10**24*u).__floor__()),10**12)
        h=half
        if shift is None:
            h+=F('1.415')*row['rho']*abs(y)
        assert h<d
        eta+=h/(d-h)
    val=(1+a)/2
    if shift is None:
        return (val-eta)*(1-row['suppression'])-row['extra'],val+eta+row['extra']
    return val-eta,val+eta


def reject(name,y,e):
    assert e>=0 and y+e>=0 and y-e<=1
    lo,hi=bounds(name)
    return y+e<lo or y-e>hi


def test():
    for name,x in tones.items():
        lo,hi=bounds(name)
        print(name,'band center Hz',int(5_000_000_000+100_000_000*x),
              'through bound (rounded)',float(lo),float(hi))
        assert lo>0 and hi<1
        for sign in (-1,1):
            shift=F(sign,100)
            a,b=bounds(name,shift)
            gap=max(lo-b,a-hi)
            assert gap>2*error
            assert reject(name,a-error,error) and reject(name,b+error,error)
            print(' shift',float(shift),'through',float(a),float(b),'gap after errors',float(gap-2*error))


if __name__=='__main__':
    if sys.argv[1:]==['test']:
        test()
    else:
        _,name,y,e=sys.argv
        print('reject' if reject(name,F(y),F(e)) else 'inconclusive')
