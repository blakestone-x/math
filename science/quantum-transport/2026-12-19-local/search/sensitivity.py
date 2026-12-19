from saddle import *
from scipy.optimize._numdiff import approx_derivative
x=np.loadtxt('stationary.txt')
def fun(x):
 y=assess(x)
 v,a,b,d,e,A,B,C,D,L,z,t=x
 y[9]*=-1
 for i,s in enumerate([z,t]): y[10+i]*=(-1)**i*max(abs((v-L*(2*v+s))*(expit(-v-.5*s)-expit(-v-s))),1e-5)
 return y
h=approx_derivative(fun,x)
h=h[:10,:10]-h[:10,10:]@np.linalg.solve(h[10:,10:],h[10:,:10])
if __name__=='__main__':
    for tau in [1.,.3,.1,.03,.01,.003,.001,.0001,.00001]:
     k=-np.linalg.solve(h[5:,5:]+np.eye(5)*tau,h[5:,:5]);T=np.vstack([np.eye(5),k])
     print(tau,np.linalg.eigvalsh(T.T@h@T),np.linalg.norm(k,np.inf))
     if tau==.03:print(k)
