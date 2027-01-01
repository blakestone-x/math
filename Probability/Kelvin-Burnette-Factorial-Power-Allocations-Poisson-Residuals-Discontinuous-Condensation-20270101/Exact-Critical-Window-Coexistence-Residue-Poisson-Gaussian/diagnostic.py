"""Exact coefficient diagnostics, floating asymptotic comparison only."""
import math
for r in [1,2,3]:
    L=r/(r+1); R=1-1e-14
    for _ in range(100):
        t=(L+R)/2
        if -math.log1p(-t)>(r+1)*t: R=t
        else: L=t
    tc=(L+R)/2; kc=tc**r*(1-tc)/r
    print('r',r,'tc',tc,'kc',kc)
    for m in [200,400,800]:
        a=1;b=3;c=1
        km=kc*math.exp(r*(r+2)*math.log(m)/(tc*m))
        k=round(km*m**(r+1));km=k/m**(r+1)
        l=r/(r+1); rr=1
        if l**r*(1-l)<=r*km: continue
        for _ in range(100):
            t=(l+rr)/2
            if t**r*(1-t)>r*km:l=t
            else:rr=t
        t=(l+rr)/2;u=1-t;D=1/(r*u)-1/t
        f=lambda x:x*math.log(x)-x+(1-x)/r*(1+math.log(r*km/(1-x))) if x else (1+math.log(r*km))/r
        lam=lambda u:b*km**(-1/r)*(u/r)**((r+1)/r)
        S=lambda x,l:sum(x**h/math.factorial(h) for h in range(l,100,r))
        R=lambda u:-u*u/(2*km) if r==1 else 0
        logG=m*math.log(m)+m*f(0)-.5*math.log(2*math.pi*m/r)+math.log(S(lam(1),m%r))+R(1)
        logC=math.log(k)+m*math.log(m)+m*f(t)+.5*math.log(r*t/u)+.5*math.log(2*math.pi*m/D)+lam(u)-math.log(r)+R(u)
        w=[1]+[0]*(r-1)+[a,b]+[math.factorial(j) for j in range(r+2,m+1)]
        def coeff(K,Q):
            z=[1]
            for i in range(1,m+1):
                val=sum(((K+1)*j-i)*w[j]*z[i-j] for j in range(r,min(i,Q)+1))
                assert val%i==0;z.append(val//i)
            return z
        Q=max(r+1,int(.015*m))
        Zg=coeff(k,Q)[m];zr=coeff(k-1,Q)
        Zc=k*sum(w[j]*zr[m-j] for j in range(Q+1,m+1));Z=coeff(k,m)[m]
        assert Z>=Zg+Zc>0
        print(m,'gas logerror',round(math.log(Zg)-logG,4),'cond logerror',round(math.log(Zc)-logC,4),'omission',round((Z-Zc-Zg)/Z,6))
