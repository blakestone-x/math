"""Produce candidate boxes only. The integer checker does not need this file."""
from pathlib import Path
import json
from math import prod
import numpy as np
from scipy.integrate import quad_vec
from mpmath import mp
from system_eq import system

def start(row,indices):
    n = row['degree']
    A,B = np.poly1d(row['A'][::-1]),np.poly1d(row['B'][::-1])
    moment = quad_vec(lambda y: np.array([1.,y*y])*B(y)**2/(A(y)**2+B(y)**2),0.,np.inf)[0]
    scale = (3*moment[1]/moment[0])**.5
    P,Q = [np.poly1d([f[k]*scale**(k-n)/A[n] for k in range(f.order,-1,-1)]) for f in (A,B)]
    roots = (P+1j*Q).r
    delta = np.poly1d(np.where(roots.imag<0,roots,roots.conjugate()),r=True)
    D,E = np.poly1d(delta.c.real),np.poly1d(delta.c.imag)
    top = Q[n-2] if n%2==0 else Q[n-3]/(2*E[n-1])
    return [float(f[j]) for f,ix in zip((P,Q,D,E,{},{}),indices)
            for j,k in ix.items() if k>=0 and isinstance(f,np.poly1d)]+[0.]*n+[float(top)]

def solve(row):
    n=row['degree']
    eq,indices,c=system(n)
    x=mp.matrix(start(row,indices))
    N=len(eq)
    mp.dps=104
    for iteration in range(30):
        jac=mp.zeros(N)
        val=mp.zeros(N,1)
        for i,poly in enumerate(eq):
            for w,p in poly:
                val[i]+=w*prod(x[k] for k in p)
                for j,k in enumerate(p):
                    jac[i,k]+=w*prod(x[q] for q in p[:j]+p[j+1:])
        if mp.norm(val,mp.inf)<mp.mpf('1e-90'):
            break
        x-=mp.lu_solve(jac,val)
    else:
        raise ValueError(n)
    mat=jac**-1
    scale=10**82
    brackets=[]
    for poly in indices[:4]:
        roots=np.roots([float(x[poly[j]]) if poly.get(j,-1)>=0 else int(j in poly)
                        for j in range(max(poly),-1,-1)])
        brackets.append([round(y.real*10**8) for y in sorted(roots)])
    print(n,'steps',iteration,'R',mp.nstr(mp.pi*x[indices[5][n-1]],26),flush=True)
    return dict(n=n,x=[int(mp.nint(y*scale)) for y in x],
                A=[[int(mp.nint(y*scale)) for y in r] for r in mat.tolist()],roots=brackets)

if __name__=='__main__':
    path=Path(__file__).resolve().parent
    data=json.loads((path.parent/'2026-12-19-resonances'/'filters.json').read_text())
    results=[solve(row) for row in data]
    (path/'boxes.json').write_text(json.dumps(results,indent=1)+'\n')
