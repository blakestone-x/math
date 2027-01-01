import sympy as s
import numpy as np
a,gamma=s.symbols('a gamma',positive=True)
b=a-1
m1=a*a*(gamma/a)  # mass a and scale a
m2=a*a*a*(gamma/a+(gamma/a)**2)
assert s.simplify(m1-gamma*a)==0
assert s.simplify(m2-(gamma*a*a+gamma*gamma*a))==0
assert s.factor(gamma*a*a+gamma*gamma*a*a-m2)==a*gamma*gamma*(a-1)
for q in range(1,7):
 gs=s.symbols('g0:'+str(q),positive=True)
 G=sum(gs)
 moments=[a*t for t in gs]
 seconds=[a*a*t+a*t*t for t in gs]
 free_second=sum(seconds)+2*sum(moments[i]*moments[j] for i in range(q) for j in range(i+1,q))
 assert s.expand(free_second-(G*a*a+G*G*a*a-a*(a-1)*sum(t*t for t in gs)))==0
print('EFFECTIVE MP MOMENTS AND RADIAL SEPARATION: exact symbolic PASS')
print('FREE BLOCK MOMENT IDENTITIES: 6 symbolic families PASS')
rng=np.random.default_rng(12791)
cases=0
for d in (3,5,9,16):
 for n in (1,d//2,d):
  for K in (1,2,5,12):
   Y=[]
   for t in range(n):
    if t==0:q=np.eye(d)
    else:q=np.linalg.qr(np.stack(Y,axis=1),mode='complete')[0]
    u=q[:,t]
    pool=rng.normal(size=(d,K)); scores=u@pool
    y=pool[:,np.argmax(scores)]
    Y.append(y)
    mx=max(scores)
    rr=np.linalg.qr(np.stack(Y,axis=1),mode='reduced')[1][-1,-1]**2
    if t+1<d: residual=q[:,t+1:].T@y
    else: residual=np.zeros(0)
    assert np.allclose(rr,mx*mx+residual@residual,rtol=1e-10,atol=1e-10)
    cases+=1
print('ACTUAL ADAPTIVE QR RESIDUAL DECOMPOSITION:',cases,'finite numeric cases PASS')
