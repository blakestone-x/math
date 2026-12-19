"""Direct quadrature diagnostic for contacts.json. Requires mpmath."""
import json
from pathlib import Path
import sys
import mpmath as mp

mp.mp.dps=65
f=lambda z: 1/(1+mp.exp(z))
vstar=mp.findroot(lambda v: mp.log(1+mp.exp(-v))-v*f(v), (1,1.5))
pstar=vstar*mp.log(1+mp.exp(-vstar))
qstar=2*pstar-3*mp.polylog(2,-mp.exp(-vstar))
data=json.loads(Path(sys.argv[1] if len(sys.argv)>1 else 'contacts.json').read_text(),
                parse_float=mp.mpf)
v=data['v']
bands=data['bands']

def check(k):
    nodes,wts=mp.gauss_quadrature(k,'legendre')
    def quad(left,right,fn):
        out=mp.matrix(2,1)
        for xi,w in zip(nodes,wts):
            x=(left+right+xi*(right-left))/2
            wt=w*(right-left)*fn(x)/2
            out[0]+=wt
            out[1]+=x*wt
        return out
    lead=(lambda x:(x+v)/2, lambda x:x)
    ext=[mp.matrix(2,1),mp.matrix(2,1)]
    R=mp.mpf(0)
    ctrl=[]
    sig=[]
    direct=mp.matrix(2,1)
    last=None
    for j,(l,r,*ends) in enumerate(bands):
        assert l<r and (last is None or last<=l)
        if last is not None and l>last:
            # Bound panel widths in this longer lead-to-lead interval.
            for a in range(20):
                left=last+(l-last)*a/20
                right=last+(l-last)*(a+1)/20
                direct+=quad(left,right,lambda x:f(lead[0](x))-f(lead[1](x)))
        last=r
        for i in (0,1):
            e0,e1=ends[2*i:2*i+2]
            slope=(e1-e0)/(r-l)
            intercept=e0-l*slope
            assert slope>0
            sig.append((intercept,slope))
            def z(x):return (e0*(r-x)+e1*(x-l))/(r-l)
            raw=quad(l,r,lambda x:f(lead[i](x))-f(z(x)))
            if i==0 and j in data['control']:
                ctrl.append((raw,intercept,slope))
            else:
                ext[i]+=raw
                R-=intercept*raw[0]+slope*raw[1]
    matrix=mp.matrix([[c[0][q] for c in ctrl] for q in (0,1)])
    tau=mp.lu_solve(matrix,-ext[0]-ext[1])
    for t,(raw,intercept,slope) in zip(tau,ctrl):
        assert 0<t<1
        ext[0]+=t*raw
        R-=t*(intercept*raw[0]+slope*raw[1])
    assert mp.norm(ext[0]+ext[1])<mp.mpf('1e-61')
    I,X=direct+ext[0]
    P=v*I
    Q=X+P
    output=[tau[0],tau[1],P,Q,qstar-Q,R,100*(P/pstar-1)]
    assert P>mp.mpf('0.4316226') and Q<qstar and R>0
    It,Xt=quad(-40,-38,lambda x:f(lead[0](x))-f(lead[1](x)))
    alpha=(qstar-Q)/(Xt+v*It)
    equal=P+alpha*v*It
    assert 0<alpha<1 and equal>mp.mpf('0.4316226')
    output+=[alpha,equal,100*(equal/pstar-1)]
    return output,sig

if __name__=='__main__':
    a,_=check(20)
    b,sig=check(30)
    print('Numerical diagnostics. No interval claims.')
    print('Gauss panel orders 20, 30, maximum difference',
          mp.nstr(max(abs(x-y) for x,y in zip(a,b)),5))
    for label,x in zip(('control 1','control 2','power','heat','slack','reserve','gain (%)','tail control','equal-heat power','equal-heat gain (%)'),b):
        print(label,mp.nstr(x,28))
    print('signatures',len(sig))
    slopes=[s for _,s in sig]
    print('min and max slopes',mp.nstr(min(slopes),14),mp.nstr(max(slopes),14))
