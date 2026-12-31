"""Non-proof numerical check of quartic coefficient for a finite Gaussian law."""
import mpmath as mp
mp.mp.dps = 60
N = 12
u = [(mp.mpf(i)+mp.mpf('0.5'))/N for i in range(N)]
K = [[mp.exp(-(a-b)**2/4) for b in u] for a in u]
h0 = [sum(row)/N for row in K]
M = sum(h0)/N
W = sum((h-M)**2 for h in h0)/N
target = (W-M*(1-M))/6
tau = mp.mpf(2)
A,B = mp.cosh(tau),mp.sinh(tau)
print("predicted",mp.nstr(target,18))
errors=[]
for r in map(mp.mpf,['0.1','0.05','0.025','0.0125']):
    beta=tau
    c=[mp.mpf(1)/N]*N
    for it in range(1000):
        kc=[sum(K[i][j]*c[j] for j in range(N)) for i in range(N)]
        Z=sum(a*b for a,b in zip(c,kc))
        a=[r*mp.sqrt(max(0,1+Z-2*k)) for k in kc]
        D=[mp.acosh(A*mp.cosh(beta)*mp.cosh(b)-B*mp.sinh(beta)) for b in a]
        q=[d/mp.sinh(d) if d else 1 for d in D]
        beta2=mp.atanh(B*sum(q)/(A*sum(v*mp.cosh(b) for v,b in zip(q,a))))
        raw=[v*mp.sinh(b)/b if b else v for v,b in zip(q,a)]
        c2=[v/sum(raw) for v in raw]
        err=max(abs(beta2-beta),max(abs(x-y) for x,y in zip(c,c2)))
        beta,c=beta2,c2
        if err<mp.mpf('1e-50'):break
    else: raise RuntimeError("failed convergence")
    Z=sum(c[i]*K[i][j]*c[j] for i in range(N) for j in range(N))
    result=(mp.log(mp.tanh(beta)/mp.cosh(r*mp.sqrt(Z)))-mp.log(mp.tanh(tau)/mp.cosh(r)))/r**4
    print(mp.nstr(r,5),mp.nstr(result,18),mp.nstr(abs(result-target),8),it+1)
    errors.append(abs(result-target))
    assert result<0
assert all(a>b for a,b in zip(errors,errors[1:]))
