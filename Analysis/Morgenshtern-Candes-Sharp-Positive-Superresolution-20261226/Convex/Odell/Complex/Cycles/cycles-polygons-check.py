"""Independent numerical audit of the polygon formulas. No numerical step is needed in the proof."""
import mpmath as mp

mp.mp.dps=55
for r,n,N in [(mp.mpf('0.1'),7,8192),(mp.mpf('0.21'),1,1024),(mp.mpf('0.013'),41,4096)]:
    m=lambda t: mp.mpf('1e-9')*min(1,t**4)
    u=r**2
    tau=u/(100*n)
    h=2*mp.pi/N
    w=(1-tau)*u*(1-u)*mp.tan(h/2)
    c=u-1j*w
    assert w**2<= tau*u*(1-u)/2
    assert m(200*r)<mp.mpf('1e-5')
    worst=mp.inf
    reserve=mp.inf
    largest_reverse=0
    err=0
    for j in range(1,N):
        z=mp.exp(1j*h*j)
        K=1+c*(z-1)
        l=r*abs(z-1)
        deficit=1-abs(K)**2
        predicted=abs(z-1)**2*(u*(1-u)-w**2-w*mp.cot(j*h/2))
        err=max(err,abs(deficit-predicted))
        worst=min(worst,deficit/(l*l*(tau if j==1 else 1)))
        reserve=min(reserve,(1-abs(K))-5000*l*l*m(100*l))
        if j==1:
            K1=K
            assert m(100*l)<mp.mpf('1e-5')*tau
            assert deficit<=tau*l*l
    rhs=mp.sqrt(n)*N*mp.sqrt(1-abs(K1)**2)
    lhs=abs(1-K1**N)
    assert worst>=mp.mpf('0.25')
    assert reserve>0
    assert err<mp.mpf('1e-49')
    assert lhs>rhs
    print('r, n, N:',r,n,N)
    for name,val in [('minimum normalized quadratic deficit',worst),
                     ('minimum reserve over interpolation upper bound',reserve),
                     ('maximum deficit formula discrepancy',err),
                     ('cycle LHS / u',lhs/u),('cycle RHS / u',rhs/u)]:
        print(name,mp.nstr(val,12))
