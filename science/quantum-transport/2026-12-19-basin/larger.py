"""Radius .010 via rescaled prices and a weighted cubic contact correction."""
from pathlib import Path
import basin as b
from basin import (B, D, ZERO, ONE, Jet, EDGES, F, crossings, edge_gains,
                   add, fixed_band, grad, logistic, mag, mesh, norm,
                   pair_term, pivots, rank, single, unit, wide)

if not __debug__:
    raise RuntimeError("Run without -O")

R = B('.010')


def prepare():
    path = Path(__file__).with_name("map10.txt")
    b.K = [[B(x) for x in row.split()] for row in path.read_text().splitlines()]
    assert len(b.K)==5 and all(len(row)==5 for row in b.K)
    b.setbox(R)
    # Affine hot intercept with the same first derivative at the center.
    lead = list(b.D1[0])
    jet = list(b.J1[0])
    center = b.J0[0][2]
    lead[2] = wide(center.x, R*norm(grad(center)))
    jet[2] = Jet(lead[2], center.d)
    b.D1[0] = tuple(lead)
    b.J1[0] = tuple(jet)
    assert b.W[0].l > D('1.5') and b.V[0].l > D('1.49')
    assert norm(b.K[4]).h < D(1)
    assert (1+2*R*R*norm(b.K[4])/b.V[0]).h < D('1.001')
    assert (4*B('.371')*R/(b.W[0]*b.V[0])).h < D('.007')


def topology():
    assert all(row[1].l>=D('.5') and abs(row[0]).h<2 for row in b.D1)
    for n,(i,j) in enumerate(EDGES):
        a,c,p,q = b.D1[i]
        e,f,g,h = b.D1[j]
        s = (c-f)*(q-h)
        u,v = crossings(b.D1,n)
        if n in (2,3):
            assert s.h<0 and u.h<0 and v.h<0
        elif n==0:
            assert a is e and s.l>0 and v.l>D('20.3') and v.h<26
        else:
            assert s.l>0 and u.l>D('.24') and u.h<v.l and v.h<D('13.6')
            if n==5:
                assert u.l>D('.33')
    # The third pairing is dominated algebraically for x>0.
    H,C,A,Bp = b.D1
    assert H[1].h<Bp[1].l and Bp[1].h<C[1].l
    assert H[1].h<A[1].l and A[1].h<C[1].l
    assert H[3].l>Bp[3].h and A[3].l>C[3].h
    total=0
    for l,h,step,win in [('0','.1','.002',0),('.33','1','.002',1),
                         (1,'13.6','.01',1),('20.3','26','.01',0)]:
        for x in mesh(l,h,step):
            g = edge_gains(b.D1,x)
            score = [g[i].pos()+g[j].pos() for i,j in [(2,3),(0,5)]]
            assert score[win].l>score[1-win].h
            total+=1
    print("Dominance cells",total)


def reversal(g,center,price,movement):
    # c is the displaced occupation crossing. Bound the density along
    # x=(1-s)c+s p_new via an upper bound on x and the two logits.
    occ = crossings(b.D1,2)[0]
    high = price+movement
    best = ZERO
    for c in mesh(occ.l,min(occ.h,high.h),'.10'):
        width = B((high-c).h)
        assert width.l>=0
        wt = ZERO
        for s in mesh(0,1,'.04'):
            x = (1-s)*c+s*high
            logits = [b.D1[q][0]+b.D1[q][1]*x for q in (0,3)]
            z = B(max(-max(a.h for a in logits),D(0)))
            l,h = B(s.l),B(s.h)
            mass = 3*h*h-2*h*h*h-3*l*l+2*l*l*l
            wt += mass*mag(logistic(z))
        den = width+g
        co = mag(wt*width*width*width/(den*den))
        if co.h>best.h:
            best=co
    positive = mag((B(occ.h)-center+movement).pos()/4)
    print("Reversed and ordinary cubic bounds",best,positive)
    return B(max(positive.h,best.h))


def contact():
    a,sl,p,d = [x-y for x,y in zip(b.J0[0],b.J0[3])]
    x,y = crossings(b.D0,2)
    gap = x-y
    assert gap.l>0
    U = grad(a+sl*x)
    V = grad(p+d*y)
    beta = abs(wide(sl.x,R*norm(grad(sl))))
    sigma = abs(wide(d.x,R*norm(grad(d))))
    assert beta.l>0 and sigma.l>0
    Y = mag(R*norm(V)/sigma)
    coef = reversal(gap,x,y,Y)/3
    ratio = sigma/beta
    print("Contact slope ratio",ratio)
    for endpoint in (ratio.l,ratio.h):
        k = B(endpoint)
        A = rank(k*(gap/4+coef),U)
        add(A,rank((gap/4+coef)/k,V))
        add(A,[[coef*(u*z+w*v) for w,z in zip(U,V)] for u,v in zip(U,V)])
        yield A


def variation(A,n,blocks):
    # The fixed-price perturbation is exactly linear. No bilinear
    # product remainder is needed in this calculation.
    m,l = EDGES[n]
    pc,pd = [x-y for x,y in zip(b.J0[m][2:],b.J0[l][2:])]
    assert max(abs(pc.x).h,abs(pd.x).h,norm(grad(pc)).h,norm(grad(pd)).h)<10
    for left,right in blocks:
        for j in (m,l):
            u,v = b.D0[j][:2]
            i,k = (0,None) if j<2 else (1,2) if j==2 else (3,4)
            for x in mesh(left,right,'.1'):
                delta = R*(ONE if k is None else ONE+mag(x))
                ar = abs(wide(u+v*x,delta))
                g = mag(logistic(B(ar.l)))
                g2 = g*(1-2*F(B(ar.h)))
                g3 = g*B(max(mag(1-6*g).h,mag(1-6*logistic(B(ar.h))).h))
                dq = norm([r+s*x for r,s in zip(grad(pc),grad(pd))])
                factor = mag(mag(pc.x+pd.x*x)*g3*delta/3+R*dq*g2)
                h = B(x.h)-B(x.l)
                A[i][i] += factor*h
                if k is not None:
                    mid = (B(x.h)+B(x.l))/2
                    A[i][k] += factor*h*mid
                    A[k][i] += factor*h*mid
                    A[k][k] += factor*h*(mid*mid+h*h/12)


def run():
    prepare()
    topology()
    A = rank(B('.007')*norm(b.K[4]),unit(0))
    for n in (0,2,3,5):
        T,blocks = fixed_band(n)
        add(A,T)
        variation(A,n,blocks)
        if n in (3,5):
            add(A,single(n))
    add(A,pair_term('.1','.33','.002',False))
    add(A,pair_term('13.6','20.3','.025',True))
    for charge in contact():
        add(charge,A)
        pivots(charge,B('.0201')+B('1e-12'))
    print("Verified radius .010 and power penalty .010")


if __name__=='__main__':
    run()
