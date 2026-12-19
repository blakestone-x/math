"""Optional independent finite-band check, T_H=2 and T_C=1. Requires mpmath."""
import mpmath as m
m.mp.dps=65
F=lambda x:1/(1+m.exp(x))
w=lambda x:F(x)*F(-x)
v=m.findroot(lambda x:x*m.tanh(x/2)-3,3)
a,B,c=4,2,3
D=m.mpf(B)/c
L0=3*v/2
G0=L0**2*w(v)/2
U0=3*L0/(2*a*B)
C=U0**2/2+sum(m.sqrt(k*w(v)/w(v+h))*abs(m.mpf(q)/3)**m.mpf('1.5')/3
              for k,h,q in [(a,0,9),(c,-4*D,-2),(c,2*D,4),(2*c,-D,8)])
def table(n):
    x,y=m.gauss_quadrature(n,'legendre')
    return [(1+u)/2 for u in x],[u/2 for u in y]
xx,ww=table(6)
aa,bb=table(13)
def device(t):
    # 0,1 are H0,H1; 2,3,4 are C0,C1,C2.
    L=L0*(1+t)
    base=[v,v+L*t**9,v,v+B*t**4,v-B*t**4]
    slope=[1,1+a*t**4,2,2-c*t**4,2-2*c*t**4]
    pairs=[(i,j)for i in [0,1]for j in [2,3,4]]+[(0,1),(4,3),(3,2),(4,2)]
    center=[(base[i]-base[j])/(slope[j]-slope[i])for i,j in pairs]
    def edge(k,q,G):
        i,j=pairs[k]
        Z=center[k]
        h=t**(9 if k<6 else 7)
        x0=base[i]+slope[i]*Z
        d=slope[j]-slope[i]
        l=m.sqrt(2*G*abs(q)/((d if k<6 else d/t**4)*w(x0)))
        sig=m.sign(q)
        def val(r):
            z=Z+sig*h*r
            return (F(base[i]+slope[i]*z)-F(base[j]+slope[j]*z))*h/(G*t**18)
        for _ in range(4):
            J=l*sum(wj*val(xj*l)for wj,xj in zip(ww,xx))
            l+=(q-J)/val(l)
        err=sig*h*l*l*sum(wj*xj*val(xj*l)for wj,xj in zip(ww,xx))
        return Z*q+err,d*err,sorted([Z,Z+sig*l*h])
    def equations(U,W,Y,G,out=False):
        qs=[1,1+t*W,1-t*W,1,1+t*U,1-t*U,3,Y,2+t*(U+W)+Y,2-t*(U+W)-Y]
        r,S,bands=zip(*(edge(k,q,G) for k,q in enumerate(qs)))
        H=sum(r[3:6])-r[6]
        A=r[1]+r[4]+r[7]-r[8]
        Z=r[2]+r[5]-r[7]-r[9]
        if out:return bands
        return H/t**5,(A+2*Z)/t,A,(1-t**9)*sum(S)/t**9-6*v
    r=m.findroot(equations,(U0,-U0,-m.mpf(2)/3,G0),tol=m.mpf('1e-30'))
    bands=equations(*r,out=True)
    # Recompute every outgoing particle and z-moment directly with a different rule.
    J=[m.mpf(0)]*5
    W=[m.mpf(0)]*5
    for (i,j),(lo,hi) in zip(pairs,bands):
        for xj,wj in zip(aa,bb):
            z=lo+(hi-lo)*xj
            q=(F(base[i]+slope[i]*z)-F(base[j]+slope[j]*z))*(hi-lo)*wj/t**18
            J[i]+=q; J[j]-=q
            W[i]+=z*q; W[j]-=z*q
    err=max(abs(X[i])for X in (J,W)for i in (1,3,4))
    ratio=W[0]/(W[0]+v*J[0])/t**9
    coeff=(1-J[0]/(6*G0))/t**2
    ss=sorted(bands)
    gap=min(right[0]-left[1]for left,right in zip(ss,ss[1:]))
    assert gap>0 and abs(ratio-1)<m.mpf('1e-19') and err<m.mpf('1e-30')
    print(*(m.nstr(x,10) for x in (t, coeff, gap/t**10, abs(ratio-1),err)))
if __name__=='__main__':
    print("limiting loss coefficient",m.nstr(C,13))
    print("t, loss/t^2, min gap/t^10, relative efficiency-gap error, scaled balance error")
    for x in ('.04','.02','.01','.005','.0025','.00125'):
        device(m.mpf(x))
