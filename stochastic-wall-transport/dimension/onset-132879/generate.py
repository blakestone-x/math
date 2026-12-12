"""Optional floating-point discovery generator for the integer witnesses.

The output of this program is not trusted by verify.py: the JSON files are
the self-contained witnesses and are checked using exact arithmetic.
"""
import argparse
from hashlib import sha256
from pathlib import Path
import platform
import numpy as np
import scipy
from scipy.optimize import minimize
from scipy.linalg import cholesky,solve_triangular,eigh
def setup(B):
 global z,W,A,E,b
 b=B*B//2
 z=np.rint(np.linspace(.5/120,.5,120)*10**12).astype(np.int64)
 z=np.r_[0,z]
 dx=np.diff(z)*1e-12
 n=len(dx)
 x,y=np.polynomial.legendre.leggauss(8)
 x=x/2+.5
 W=np.outer(dx,y).ravel()
 p=np.array([[1,0,-3,2],[0,1,-2,1],[0,0,3,-2],[0,0,-1,1]]).T
 mats=[]
 for i in range(3):
  a=np.zeros((n,len(x),2*n+2))
  for j,d in enumerate(dx):
   a[j,:,2*j:2*j+4]=np.polynomial.polynomial.polyval(x,p).T*[1,d,1,d]/d**i
  mats.append(a.reshape(len(W),-1)[:,2:-1])
  p=np.arange(1,len(p))[:,None]*p[1:]
 A=mats[0]
 E=[a.T@(W[:,None]*a) for a in mats]
def L(k):return solve_triangular(cholesky(E[0]*k*k+2*E[1]+E[2]/k**2),np.eye(len(E[0])))
def solve(B):
 global b
 setup(10)
 b=B*B/2
 for t in [25,26]:
  u=L(np.sqrt(t)); c=A@u
  v=eigh(c.T@(W[:,None]*c),subset_by_index=[len(u)-1]*2)[1][:,-1]
  def obj(v):
   p=c@v
   h=1/(1+b*p*p/(v@v))
   g=c.T@(W*h*h*p)
   return ((W@h)-1)/b,-2*(g-(g@v)*v/(v@v))/(v@v)
  v=minimize(obj,v,jac=True,method='L-BFGS-B',options=dict(gtol=1e-13,ftol=1e-15)).x
  print(B,t,-obj(v)[0],flush=True)
  if t in [25,26]:np.savez('v'+str(t),w=u@v/np.linalg.norm(v),z=z)
def gen(B, label):
 import json
 solve(B)
 rows=[np.load('v'+str(t)+'.npz')['w'] for t in [25,26]]
 u=L(np.sqrt(26)); c=A@u; h=1/(1+b*(A@rows[0])**2)
 rows[1]=u@eigh(c.T@((W*h*h)[:,None]*c),subset_by_index=[len(u)-1]*2)[1][:,-1]
 def nu(x):
  return 1/(W@(1/(1+b*((1-x)*(A@rows[0])**2+x*(A@rows[1])**2))))
 from scipy.optimize import minimize_scalar
 x=minimize_scalar(lambda x:-nu(x),bounds=(0,1),method='bounded').x
 print(B,x,nu(x),nu(0),nu(x)-nu(0))
 for dim in [2,3]:
  if dim==2:
   w=[rows[0]]
   ks=[5]
  else:
   w=[rows[0]*np.sqrt(1-x),rows[1]*np.sqrt(x)]
   ks=[[5,0],[5,1]]
  h=1/(1/b+((A@np.array(w).T)**2).sum(axis=1))
  scale=b/np.sqrt(W@(h-h*h/b))
  with open(('dim3-' if dim==3 else '')+label+'.json','w') as out:
   json.dump([z.tolist(),ks,round(scale*10**8),[[round(float(a)*10**20) for a in np.r_[0,0,row,0]] for row in w]],out)

if __name__=='__main__':
 parser=argparse.ArgumentParser()
 parser.add_argument('--budget',type=float,default=13.2879)
 parser.add_argument('--label',default='132879')
 args=parser.parse_args()
 print('python',platform.python_version())
 print('numpy',np.__version__)
 print('scipy',scipy.__version__)
 print('invocation budget',repr(args.budget),'label',args.label)
 gen(args.budget,args.label)
 for name in (args.label+'.json','dim3-'+args.label+'.json'):
  print('sha256',name,sha256(Path(name).read_bytes()).hexdigest())

