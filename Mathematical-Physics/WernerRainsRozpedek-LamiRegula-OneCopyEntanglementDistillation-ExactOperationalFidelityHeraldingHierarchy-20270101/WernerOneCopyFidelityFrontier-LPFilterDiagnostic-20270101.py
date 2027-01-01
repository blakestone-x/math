import numpy as np
from scipy.optimize import linprog
rng=np.random.default_rng(1)
N=0; E=0; e2=0
for d in [2,3,4,5,8,20]:
 for m in [2,3,4,6,11,40]:
  for a in [0,.1,1/d,.51,.7,.95,1.]:
   pi_s=(d+1)*(1-a)/(2*(d-a)); pi_a=(d-1)*(1+a)/(2*(d-a)); delta=pi_a-pi_s
   for p in [.0001,.03,.1,.25,.56,.9,1.]:
    # variables p_s,p_a,y_s,y_a
    A=np.array([[-1,0,-1,0],[0,-1,0,-1],[-(m-1),0,1,0],[0,-(m-1),0,1],[0,0,1,1],[0,0,d+1,-(d-1)],[-2*(d+1),2*(d-1),-(d+1),d-1],[d+1,-(d-1),0,0],[-(d+1),d-1,0,0]],dtype=float)
    b=np.array([0,0,0,0,0,0,0,2,0],dtype=float)
    fit=linprog([0,0,-pi_s,-pi_a],A_ub=A,b_ub=b,A_eq=[[pi_s,pi_a,0,0]],b_eq=[p],bounds=[(0,1),(0,1),(None,None),(None,None)],method='highs')
    bb=min(2/d,((d-a)*p+1+a)/(d+1),2*(d-a)*p/(d*(1-a)+2*(d-1)/(m-1)),2*(d-a)*p/((1-a)*(d+1)+(1+a)*(d-1)/(m-1)))
    exp=max(delta,0)*bb
    E=max(E,abs(-fit.fun-exp));N+=1
print("LP points",N,"max discrepancy",E)
# arbitrary filter identity and inequality
N=0; viol=0; err=0
for d in (2,3,5,8):
 for m in (2,3,9):
  F=np.eye(d*d).reshape(d,d,d,d).transpose(1,0,2,3).reshape(d*d,d*d)
  phi=np.eye(m).ravel()/np.sqrt(m)
  for a in (0,.3,.5,.61,.9,1.):
   for _ in range(30):
    A=rng.normal(size=(m,d))+1j*rng.normal(size=(m,d)); B=rng.normal(size=(m,d))+1j*rng.normal(size=(m,d))
    P=np.linalg.norm(A)**2*np.linalg.norm(B)**2; X=A@B.conj().T; S=np.linalg.norm(X)**2
    R=-np.trace(X@X.conj()).real
    D0=P-np.trace((A@A.conj().T)@(B@B.conj().T).T).real
    delta=a*(R+S)-D0; H=np.kron(A,B); Q=H@(np.eye(d*d)-a*F)@H.conj().T
    pn=np.trace(Q).real; fn=(phi.conj()@Q@phi).real
    err=max(err,abs((m*fn-pn)-delta)/max(1,P),abs(pn-(P-a*S))/max(1,P))
    if a>.5:
      c=(2*a-1)/(2-a); viol=max(viol,(delta-c*pn)/max(1,P),(delta-(2*a-1)*S)/max(1,P))
    else: viol=max(viol,delta/max(1,P))
    N+=1
print("complex filter sample",N,"relative identity error",err,"worst violations",viol)
