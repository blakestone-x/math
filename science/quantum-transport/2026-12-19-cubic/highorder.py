"""Use weighted alternation to seed the algebraic equations, with an independent exact checker."""
import numpy as np
from math import prod
from mpmath import mp
from system_eq import system
from pathlib import Path
import json
from remez import series


def poly_from_state(n,state):
    # Symmetric root pairs from the alternation variables in x rather than x^2/(1+x^2).
    p=state[:n//2]
    q=state[n//2:-2]
    pv=p/(1-p)
    qv=q/(1-q)
    P=np.poly1d(np.poly(np.r_[-np.sqrt(pv),np.sqrt(pv),[0]*int(n%2)]))
    Q=np.poly1d(np.poly(np.r_[-np.sqrt(qv),np.sqrt(qv)]))
    Q=Q*float(np.exp(state[-2])/Q[0])
    return P,Q

def initial(n,state,indices):
    P,Q=poly_from_state(n,state)
    roots=(P+1j*Q).r
    delta=np.poly1d(np.where(roots.imag<0, roots, roots.conjugate()),r=True)
    D,E=np.poly1d(delta.c.real),np.poly1d(delta.c.imag)
    c=float(np.exp(state[-1]))*(-1)**(n//2-1)
    return [float(f[j]) for f,ix in zip((P,Q,D,E),indices)
            for j,k in ix.items() if k>=0]+[0.]*n+[c]


def refine(n,state):
    mp.dps=130
    eq,indices,c=system(n)
    x=mp.matrix(initial(n,state,indices))
    N=len(eq)
    for iteration in range(30):
        jac=mp.zeros(N)
        val=mp.zeros(N,1)
        for i,poly in enumerate(eq):
            for w,p in poly:
                val[i]+=w*prod(x[k] for k in p)
                for j,k in enumerate(p):
                    jac[i,k]+=w*prod(x[q] for q in p[:j]+p[j+1:])
        if mp.norm(val,mp.inf)<mp.mpf('1e-102'):
            break
        x-=mp.lu_solve(jac,val)
    else:
        raise ValueError(n)
    mat=jac**-1
    scale=10**82
    brackets=[]
    for poly in indices[:4]:
        coeff=[x[poly[j]] if poly.get(j,-1)>=0 else int(j in poly) for j in range(max(poly),-1,-1)]
        roots=np.roots(np.array(coeff,dtype=float))
        roots_hp=[]
        for root in roots:
            z=mp.mpf(root.real)
            for _ in range(12):
                v,d=mp.polyval(coeff,z,derivative=True)
                z-=v/d
                if abs(v)<mp.mpf("1.e-60"):break
            roots_hp.append(z)
        brackets.append([int(mp.nint(y*10**8)) for y in sorted(roots_hp)])
    print(n,'steps',iteration,'R',mp.nstr(mp.pi*x[indices[5][n-1]],26),
          'log10 norm inverse',mp.nstr(mp.log10(mp.norm(mat,mp.inf)),4),flush=True)
    return dict(n=n,x=[int(mp.nint(y*scale)) for y in x],
                A=[[int(mp.nint(y*scale)) for y in r] for r in mat.tolist()],roots=brackets)

if __name__=='__main__':
    from certify import prove
    results=[]
    for n,state in series(7,20):
        if n<=8:continue
        row=refine(n,state)
        results.append(row)
        prove(row)
    Path('boxes9-20.json').write_text(json.dumps(results,indent=1)+'\n')
