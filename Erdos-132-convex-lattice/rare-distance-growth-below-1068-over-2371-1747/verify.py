"""Exact affine endpoint checks for the Gram-family exponent transfer."""
from fractions import Fraction as F

a0,s,g,z,h = (F(x,2371) for x in (1068,360,F(2329,2),109,510))
assert h == 5*(a0+s)/14
assert z == 6*g-2-2*a0
assert (29*a0-12)/7 == s
assert 11*a0+7*s+2*g == 7
assert 0<z<s<F(21,100)<F(1,4)
assert F(49,100)<g<F(57,100) and (2*(1+s)+g)/3<F(49,50)
assert a0-F(4501,10000)==F(8129,23710000)  # margin to predecessor


def ledger(delta):
    a,eps = a0-delta,delta/40
    k = 1-a+s
    assert F(1,4)<a<F(1,2) and k<F(49,50)
    assert a<g and (a-s)/2<h and 2*a-s-1<0
    assert 1+2*s<2
    values = {}
    for name,u,L,H in [('lower',z,g,F(57,100)),
                       ('upper',F(21,100),F(57,100),F(3,4))]:
        assert 0<u<L
        values[name+' extraction']=[2*a-u-1,a+(a-u)/2-1,H+a-1-u]
        values[name+' radial']=[
            3*(a-u)-1-L,33*eps+17*(a-u)/2-7*L,
            H+2*(a-u)-2,(a-u)/2-L]
        values[name+' nonradial']=[
            (a-L)/3,(2+2*a+u-6*L)/8+2*eps,H-1+(a-u)/2,-L]
    def motion(C,e):
        A=C-e/2
        return [e/2+x for x in
                (a-A,(a-1)/2,3*(a-A)/4,-A/4,2*g-2*A,F(1,6)+g/2-A)]
    values['motion']=motion(k,h)
    for t in [0,1+s-g]:
        tau=F(t)
        v=motion(g+2*tau/3,tau/3)
        assert v[4]==-5*tau/6
        values['tau '+str(tau)]=v[:4]+v[5:]
    M=1+2*s
    target=2*(M+1)-(1+a+s)
    costs=[]
    for rho in (F(0),g,1+s):
        nu=min(rho,(2*rho+g)/3)
        b=M-rho
        assert M+nu+1-target==nu-k
        costs.append([M+nu+x-target for x in
                      (b,2*(1+b)/3,F(6,11)+9*b/11+2*eps)])
    values['collisions']=[max(z0) for z0 in zip(*costs)]
    assert values['collisions']==[a+s-1,
        a+s/3-F(2,3)+g/3,a+(7*s-7+2*g)/11+2*eps]
    assert values['lower radial'][1]==-307*delta/40
    assert values['lower nonradial'][1]==-delta/5
    assert values['motion'][2]==-3*delta/2
    assert values['collisions'][2]==-19*delta/20
    return values


if __name__=='__main__':
    assert __debug__
    left=ledger(F(0))
    right=ledger(F(1,10000))
    count=zeros=0
    for key,v in left.items():
        w=right[key]
        assert max(v)<=0 and max(w)<0 and len(v)==len(w)
        count+=len(v)
        zeros+=v.count(0)
        print(key,'maxima at endpoints:',max(v),max(w))
    assert zeros==4
    print('affine checks',count,'critical at delta=0',zeros)
