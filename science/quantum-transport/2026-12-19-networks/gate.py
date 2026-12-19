"""Independent calculations using actual analytic denominators of the six-probe design.

This is a floating diagnostic. To use in any folder, pass the directory
containing banks.json. Requires NumPy, SciPy and SymPy.
"""
from pathlib import Path
import json
import sys
import sympy as sp
import numpy as np
from scipy.special import expit

source=Path(sys.argv[1]) if len(sys.argv)>1 else Path.cwd()
row=json.loads((source/'banks.json').read_text(),parse_float=str)[4]
m=row['m']
assert m==3
v,a,b,d,e=map(float,row['state'])
z=sp.Symbol('z')
denom=sp.Poly(1,z,domain=sp.QQ)
filters=[]
poles=[]
for name in 'swu':
    P,Z,g=row[name]
    num=sp.Rational(g)*sp.prod(z-sp.Rational(t) for t in Z)
    alt=sp.prod(z-sp.Rational(t) for t in P)
    sq=sp.Poly(num**2+alt**2,z,domain=sp.QQ)
    denom*=sq
    rr=[complex(w) for w in sq.nroots(n=42,maxsteps=200)]
    assert len(rr)==2*len(P)
    lower=[w for w in rr if w.imag<0]
    assert len(lower)==len(P)
    poles.extend(lower)
    filters.append((np.array(P,dtype=float),np.array(Z,dtype=float),float(g),
                    float(sp.sqrt(sq.LC())),np.array(lower)))
assert denom.gcd(denom.diff()).degree()==0 and len(poles)==11
print('row 5, distinct lower poles',len(poles),'minimum damping',
      min(-w.imag for w in poles))
for i,k in enumerate('swu'):print(k, np.round(filters[i][-1],8))

# Transform the canonical coordinates explicitly. A and B use different
# choices of orthonormal complements to the uniform vector.
h=np.ones(m)/np.sqrt(m)
u=np.array([1.,0.,-1.])/np.sqrt(2.)
w=np.array([1.,-2.,1.])/np.sqrt(6.)
U=np.eye(8)
U[1:4,1:4]=np.column_stack((h,u,w))
U[4:7,4:7]=np.column_stack((h,w,-u))

def tmp(t):
    return np.broadcast_to(np.eye(8,dtype=np.complex128),(len(t),8,8)).copy()

def blocks(t):
    R=tmp(t)
    J=tmp(t)
    J[:,0,0]=J[:,7,7]=0
    J[:,0,7]=J[:,7,0]=1
    for j,(P,Z,g,lead,roots) in enumerate(filters):
        A=g*np.prod(t[:,None]-Z[None,:],axis=1)
        B=np.prod(t[:,None]-P[None,:],axis=1)
        d=lead*np.prod(t[:,None]-roots[None,:],axis=1)
        if j==0:
            R[:,4,4]=R[:,7,7]=B/d
            R[:,4,7]=A/d
            R[:,7,4]=-A/d
        else:
            for p in ([1] if j==1 else [2,3]):
                J[:,p,p]=B/d
                J[:,p+3,p+3]=-B/d
                J[:,p,p+3]=J[:,p+3,p]=A/d
    return U@R@J@R.transpose(0,2,1)@U.T

def calc(n):
    xg,wg=np.polynomial.legendre.leggauss(n)
    edges=np.arange(-120,121,.5)
    x=(edges[:-1,None]+.25*(xg+1)[None,:]).ravel()
    wgt=np.tile(wg*.25,len(edges)-1)
    S=blocks(x)
    err=np.max(abs(S@S.conj().transpose(0,2,1)-np.eye(8)))
    assert err<3e-12
    assert np.max(abs(S-S.transpose(0,2,1)))<2e-14
    slopes=[.5,b,b,b,e,e,e,1.]
    shift=[v,a,a,a,d,d,d,v]
    arg=x[:,None]*slopes+shift
    # For negative-to-negative differences avoid subtracting two numbers near one.
    diff=expit(-arg)[:,:,None]-expit(-arg)[:,None,:]
    holes=expit(arg)[:,None,:]-expit(arg)[:,:,None]
    diff=np.where((arg[:,:,None]<0)&(arg[:,None,:]<0),holes,diff)
    outgoing=np.sum(abs(S)**2 * diff,axis=2)
    moments=np.array([wgt@outgoing,(x*wgt)@outgoing])
    return moments,err

fast,_=calc(32)
slow,err=calc(64)
P=v*slow[0,0]
Q=2*P+slow[1,0]
print('P',P,'Q',Q,'gain (%)',100*(P/.31634671137020605-1))
print('max absolute probe moment',np.max(abs(slow[:,1:7])))
print('quadrature discrepancy',np.max(abs(slow-fast)))
print('max unitary residual',err)
upper=blocks(np.linspace(-10,10,1201)+.03j)
norm=np.max(np.linalg.svd(upper,compute_uv=False))
print('max upper-half-plane sampled norm',norm)
assert norm<1+1e-12
assert abs(Q-1.520925068455)<1e-11 and P>.380038501
assert np.max(abs(slow[:,1:7]))<1e-11
assert np.max(abs(slow-fast))<1e-11
