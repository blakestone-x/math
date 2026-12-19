"""Rationally verify sparser finite forests and their resource bounds."""
from fractions import Fraction as F
from pathlib import Path
import json
from six import (folder, Box, box, moments, positive, benchmark, rounded, scale, add)
if not __debug__:
    raise RuntimeError("Enable assertions.")

def determinant(x,y,z):
    return (x[0]*(y[1]*z[2]-y[2]*z[1])-x[1]*(y[0]*z[2]-y[2]*z[0])
            +x[2]*(y[0]*z[1]-y[1]*z[0]))

def verify(data,leads,v,direct,bins):
    chosen = data['bins']
    ctr = data['controls']
    assert len(set(chosen))==len(chosen)
    assert len(set(ctr))==len(ctr)==3 and all(i in chosen for i in ctr)
    shift = F(data['shift'])
    assert 0<shift<F(1,2)
    # Force conservation and the shifted moment equation.
    # sum q = sum xq = sum q*(z+sgn(q)*shift) = 0.
    points = {}
    columns = {}
    rhs = [box(0),box(0),box(0)]
    for i in chosen:
        l,lo,hi,j,m,x,z = bins[i]
        assert lo >= F(data['end']) and hi <= direct[0]
        assert not j.lo<=0<=j.hi
        sign=1 if j.lo>0 else -1
        y=rounded(z+sign*shift)
        points[i]=(l,sign,x,y)
        col = [j,m,rounded(y*j)]
        columns[i]=col
        if i not in ctr:
            rhs=[rounded(a-b) for a,b in zip(rhs,col)]
    mat=[columns[i] for i in ctr]
    det=determinant(*mat)
    ratios={}
    for k,i in enumerate(ctr):
        trial=mat[:]
        trial[k]=rhs
        ratios[i]=rounded(determinant(*trial)/det).inside(0,1)
    check=[box(0),box(0),box(0)]
    hot=(box(0),box(0))
    work=F(0)
    for i in chosen:
        l,sign,x,y=points[i]
        col=scale(ratios.get(i,box(1)),columns[i])
        check=add(check,col)
        if l==0: hot=add(hot,col[:2])
        z=bins[i][6]
        worst=max(abs(z.lo),abs(z.hi))+2*shift
        cutoff=F(-((-worst*1000)//1),1000)
        f=positive(cutoff)[0]
        work+=(sign*col[0]).hi/(f.lo*(1-f.hi))
    assert all(a.lo<=0<=a.hi for a in check)
    assert hot[0].lo>0
    # Every hot chord and every cold chord satisfy both endpoint tests.
    X0=F(data['left'])
    X1=F(data['right'])
    assert X0<X1 and all(points[i][2].hi<X0 for i in chosen)
    L,R=[],[]
    for l in (0,1):
        pos=[i for i in chosen if points[i][0]==l and points[i][1]>0]
        neg=[i for i in chosen if points[i][0]==l and points[i][1]<0]
        assert pos and neg
        left,right=[],[]
        for i in pos:
            for j in neg:
                x,y=points[i][2:]
                a,b=points[j][2:]
                assert x.lo>a.hi if l==0 else a.lo>x.hi
                slope=((y-b)/(x-a)).inside(F(1,2),1)
                left.append(y+slope*(X0-x))
                right.append(y+slope*(X1-x))
        L.append(Box(min(w.lo for w in left),max(w.hi for w in left)))
        R.append(Box(min(w.lo for w in right),max(w.hi for w in right)))
    assert L[0].lo>L[1].hi and R[0].hi<R[1].lo
    worst=max(abs(L[0].lo),abs(R[0].hi))+shift
    f=positive(F(-((-worst*1000)//1),1000))[0]
    work+=hot[0].hi/(f.lo*(1-f.hi))
    groups=len(chosen)-3
    probes=6*groups
    modes=4*groups+2*(10*groups+(8*work/shift**2).__ceil__())

    I,X=add(hot,moments(leads,(0,1),*direct))
    pstar,qstar=benchmark()
    end=F(data['end'])
    assert -42<end<=direct[0]
    it,xt=moments(leads,(0,1),-42,end)
    alpha=((qstar-X-v*I)/(xt+v*it)).inside(0,1)
    power=v*(I+alpha*it)
    gain=100*(power/pstar-1)
    assert gain.lo>F(data['gain']) and power.lo>F(data['power'])
    print('shift',data['shift'],'bins',len(chosen),'groups <=',groups,'probes <=',probes,
          'modes <=',modes,'power',power.brief(),'gain (%)',gain.brief(),
          'trim',alpha.brief(),flush=True)

def main():
    src=json.loads((folder/'contacts.json').read_text(),parse_float=F)
    v=F(src['v'])
    assert v==F('2.14')
    leads=[(v/2,F(1,2)),(F(0),F(1))]
    bins=[]
    prior=None
    gaps=[]
    for row in src['bands']:
        left,right,*state=map(F,row)
        assert left<right and (prior is None or prior<=left)
        if prior is not None and prior<left:
            gaps.append((prior,left))
        prior=right
        for l,(a,b) in enumerate(leads):
            u,w=state[2*l:2*l+2]
            B=(w-u)/(right-left)
            assert F(1,2)<B<1
            A=u-B*left
            line=[leads[l],(A,B)]
            x0=(a-A)/(B-b)
            cuts=sorted([left,right]+([x0] if left<x0<right else []))
            for lo,hi in zip(cuts,cuts[1:]):
                j,m=(rounded(c) for c in moments(line,(0,1),lo,hi))
                x=rounded(m/j).inside(lo,hi)
                bins.append((l,lo,hi,j,m,x,rounded(A+B*x)))
    assert len(gaps)==1
    for row in json.loads(Path(__file__).with_name('trades.json').read_text()):
        verify(row,leads,v,gaps[0],bins)

if __name__=='__main__':
    main()
