"""Finite high-precision checks of matching exclusion and radius scaling; not a proof."""
import mpmath as m
m.mp.dps=55

# Uniform comparable-angle Wronskian obstruction at momenta in a high-frequency
# thin strip, and large-order recurrence signs.  A/K=.1*log(K).
for K in [30,60,120]:
    K=m.mpf(K); A=K*m.log(K)/10
    max_ratio=m.mpf(0); min_margin=m.inf
    for v in [m.mpf('.5'),m.mpf('.8'),m.mpf('.95'),m.mpf('1'),m.mpf('1.05'),m.mpf('1.5'),m.mpf('2')]:
        for frac in [.05,.25,.49]:
            nu=int(K*v)+m.mpf('.5')
            s=K-1j*A/K*frac
            k=m.sqrt(s*s+1j*A)
            def H(z,n=nu):return m.hankel1(n,z)
            def R(z):return nu-z*H(z,nu+1)/H(z)
            val=abs(R(k)-R(s))*abs(m.besselj(nu,s)*H(s))*m.pi/2
            max_ratio=max(max_ratio,val)
            assert val<1,(K,nu,frac,val)
    nu=int(2*K)+m.mpf('.5'); s=K-1j*A/K*m.mpf('.25');k=m.sqrt(s*s+1j*A)
    W=k*m.hankel1(nu+1,k)/m.hankel1(nu,k)
    for n in range(200):
        order=nu+n
        J=m.besselj(order,s);RJ=order-s*m.besselj(order+1,s)/J
        assert W.real > m.mpf('1.5')*order
        assert RJ.real > m.mpf('.75')*order
        min_margin=min(min_margin,W.real/order,RJ.real/order)
        W=2*(order+1)-k*k/W
    print('K=%d comparable max Wronskian ratio %.6g, large-order minimum normalized impedance margin %.6g'%(K,max_ratio,min_margin))
# A fixed angular order and exact Hankel determinant for t<1 at A/log A.
nu=m.mpf('1.5')
for A in [10**4,10**6,10**8]:
    A=m.mpf(A); target=m.mpf('.8')*A/m.log(A)
    b=m.sqrt(nu*nu-m.mpf('.25'))
    def phi(s):return m.sqrt(s*s-b*b)+b*m.asin(b/s)-m.pi*nu/2-m.pi/4
    j=m.nint((phi(target)-m.pi/4)/m.pi)
    t=m.findroot(lambda t:phi(t)-m.pi*j-m.pi/4,target)
    p=m.sqrt(t*t-b*b); c=t-1j*m.log(4*p*p/A)/(2*p/t)
    # Exact half-integer Hankels with common nonzero factors canceled.
    def pack(z,sgn):
        prev=m.sqrt(2/(m.pi*z));curr=-sgn*1j*prev
        j0=m.mpf('.5')
        while j0<nu:prev,curr=curr,2*j0/z*curr-prev;j0+=1
        return curr,nu-z*(2*nu/z*curr-prev)/curr
    def F(s):
        k=m.sqrt(s*s+1j*A)
        H1,R1=pack(s,1);H2,R2=pack(s,-1);_,Rk=pack(k,1)
        return H1/H2*m.exp(2j*s)*(R1-Rk)/(-(R2-Rk))-1
    s=m.findroot(F,(c,c+m.mpf('.001')))
    E=s*s/A+1j
    assert E.imag>0 and abs(F(s))<m.mpf('1e-28')
    print('A=%g t=.8 normalized radius %.7f target=.64, ImE %.7f target=.2, center err %.3g'%(A, abs(E)/(A/m.log(A)**2), E.imag,abs(s-c)))
