"""A necessary condition on just two measured B outputs at a common hot input."""
from math import prod
from integrate import F, load
from check import root
import argparse


def bounds(d):
    m=d['m']
    u=d['mix']
    r=2*root(m)*u+m*u*u
    return (1-r)*(1-d['suppression']),1+r,d['extra']


def test(d,x,y,err):
    assert err>=0
    if min(x,y)+err<0 or max(x,y)-err>1:
        return 'check calibration'
    l,h,e=bounds(d)
    reject=(max(x,y)-err-e)*l>(min(x,y)+err+e)*h
    return 'reject' if reject else 'inconclusive'


def demo(d):
    # A 100 kHz full-width band around an exact unit-transmission root.
    p,z,g=d['s']
    x=p[3] if d['m']==6 else p[2]
    dx=F(1,2000)
    a=g*prod(abs(x-t)-dx for t in z)
    b=prod(abs(x-t)+dx for t in p)
    assert all(abs(x-t)>dx for t in z)
    s=a*a/(a*a+b*b)
    assert s>F('.999')
    # A deliberate 0.02 radian row rotation. Worst case over all weights
    # in the band and both signs of readback error in the unfavorable direction.
    delta=F('.04')-F('.04')**3/6
    err=F('.001')
    high=s*(1+delta)/d['m']
    low=(1-delta)/d['m']
    assert test(d,high-err,low+err,err)=='reject'
    assert test(d,F(1,d['m']),F(1,d['m']),err)=='inconclusive'
    l,h,e=bounds(d)
    print(d['name'],'center Hz',int(5000000000+100000000*x),
          'ratio limit',float(h/l),'rotation rejected with error',float(err))


if __name__=='__main__':
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('row',choices=['P','W','M','demo'])
    parser.add_argument('data',nargs='*',type=F,metavar='number')
    args=parser.parse_args()
    if args.row=='demo':
        for i in range(3):
            demo(load(i))
    else:
        if len(args.data)!=3:
            parser.error('Supply two linear power fractions and their absolute error bound.')
        print(test(load('PWM'.index(args.row)),*args.data))
