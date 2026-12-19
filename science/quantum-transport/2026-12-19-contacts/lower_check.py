"""Constructive reciprocal lower bound using exact Fermi moment enclosures."""
from pathlib import Path
from fractions import Fraction as F
import json
from heat_intervals import Box,box,moments,weights,benchmark

if not __debug__:
    raise RuntimeError('Enable assertions.')

def rounded(x):
    return Box(F((x.lo*10**30)//1,10**30), F(-((-x.hi*10**30)//1),10**30))


def add(x,y):
    return tuple(rounded(a+b) for a,b in zip(x,y))


def scale(c,x):
    return tuple(rounded(c*a) for a in x)


def main():
    src=json.loads(Path(__file__).with_name('contacts.json').read_text(),parse_float=F)
    v=F(src['v']); assert v>0
    leads=[(v/2,F(1,2)),(F(0),F(1))]
    nodes=set()
    total=(box(0),box(0))
    controls={}
    H=(box(0),box(0))
    R=box(0)
    prev=None
    direct=[]
    for j,row in enumerate(src['bands']):
        l,r,*values=map(F,row)
        assert l<r and (prev is None or l>=prev)
        if prev is not None and l>prev:
            direct.append((prev,l))
        prev=r
        for k in range(2):
            u,w=values[2*k:2*k+2]
            slope=(w-u)/(r-l)
            assert F(1,2)<slope<1
            z=(u-l*slope,slope)
            assert z not in nodes
            nodes.add(z)
            state=[leads[k],z]
            moment=tuple(rounded(a) for a in moments(state,(0,1),l,r))
            if k==0 and j in src['control']:
                controls[j]=(z,moment)
                continue
            if k==0:
                H=add(H,moment)
            total=add(total,moment)
            R=rounded(R-z[0]*moment[0]-z[1]*moment[1])
    assert len(controls)==2 and len(direct)==1
    z0,z1=tuple(nodes)[:2]
    assert any((z[0]-z0[0])*(z1[1]-z0[1])!=(z[1]-z0[1])*(z1[0]-z0[0]) for z in nodes)
    target=tuple(-a for a in total)
    tau=weights(*(z[1] for z in controls.values()),target)
    for (z,moment),t in zip(controls.values(),tau):
        print('control transmission',t.brief())
        H=add(H,scale(t,moment))
        total=add(total,scale(t,moment))
        R=rounded(R-t*(z[0]*moment[0]+z[1]*moment[1]))
    assert all(a.lo<=0<=a.hi for a in total)
    I,X=add(H,moments(leads,(0,1),*direct[0]))
    power=v*I
    heat=X+v*I
    pstar,qstar=benchmark()
    gain=100*(power/pstar-1)
    assert heat.lo>0 and heat.hi<qstar.lo and R.lo>0
    assert src['bands'][0][0]>=-38
    It,Xt=moments(leads,(0,1),-40,-38)
    heat_tail=Xt+v*It
    alpha=(qstar-heat)/heat_tail
    alpha.inside(0,1)
    exact=power+alpha*v*It
    gain_eq=100*(exact/pstar-1)
    assert exact.lo>F('0.4316226')
    assert gain_eq.lo>F('36.4397')
    assert 100*(F('0.431628')/pstar.lo-1)<F('36.4415')
    print('probe signatures',len(nodes))
    print('entropy reserve',R.brief(),'heat',heat.brief(),'heat slack',(qstar-heat).brief())
    print('power',power.brief(),'relative gain (%)',gain.brief())
    print('tail control',alpha.brief(),'tail heat at unit transmission', heat_tail.brief())
    print('equal-heat power',exact.brief(),'relative gain (%)',gain_eq.brief())
    assert power.lo>F('0.4316226')
    assert gain.lo>F('36.4397')


if __name__=='__main__':
    main()
