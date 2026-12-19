"""Supplementary numerical amplitude, phase, pole and cascade identity tests."""
import numpy as np
import replay as r

if not __debug__:
    raise RuntimeError("Enable assertions")


def isolated(n):
    A,B = r.polynomials(n)
    roots = (A+1j*B).r
    lower = np.where(roots.imag>0,roots.conjugate(),roots)
    D = np.poly1d(lower,r=True)
    assert max(lower.imag)<0
    x = np.linspace(-4.,4.,2001)+.000332
    a,b = r.Kpair(x,n)
    f,g = 2/(1+1j*(a+b))-1,2/(1+1j*(a-b))-1
    e = max(abs(f-(A(x)+1j*B(x))/D(x)))
    e = max(e,max(abs(g-(A(x)-1j*B(x))/D(x))))
    assert e < 5e-11
    print("degree",n,"max isolated complex error",e)


def assembled(n):
    centers = np.array([0.,-.1,.05,.011,-.012,.2])
    widths = np.array([.001,.01,.009,.002,.003,.012])
    h,C = [],[]
    for k,(i,j) in enumerate(r.EDGES):
        d = n if k in r.MAIN else 2
        for q in (1,-1):
            real,resid = r.reactance(d,q)
            for a,b in zip(real,resid):
                h.append(centers[k]+widths[k]*a)
                row = np.zeros(4)
                row[[i,j]] = np.sqrt(b*widths[k]/2)*np.array([1.,q])
                C.append(row)
    C = np.array(C)
    H = np.diag(h)
    poles = np.linalg.eigvals(H-1j*C@C.T)
    assert len(h) == 3*n+6 and max(poles.imag)<1e-12
    z = np.linspace(-.3,.3,451)+.000131
    z = np.r_[z,z+.003j]
    xs = (z[:,None]-centers)/widths
    # Reconstruct from Hamiltonian at both real and complex z.
    Sm = np.array([np.eye(4)-2j*C.T@np.linalg.solve(w*np.eye(len(h))-H+1j*C@C.T,C) for w in z])
    Sa = r.additive(xs[:451].real,n)
    err = np.max(abs(Sm[:451]-Sa))
    assert err < 1e-10 and max(np.linalg.norm(Sm[451:],ord=2,axis=(-2,-1)))<1+1e-12
    det = np.prod((z[:,None]-poles.conj())/(z[:,None]-poles),axis=1)
    assert max(abs(np.linalg.det(Sm)-det))<1e-9
    print("degree",n,"Hamiltonian rows",len(h),"max full complex error",err)


def cascade(t):
    z0 = np.array([0.,-.01,.005,.00010101,-.00010204,.02])
    widths = t*np.array([2.,3.,2.5,1.7,1.9,5.])
    z = z0[3]+.4*widths[3]
    x = (z-z0)/widths
    ops,Vs,Us = {},{},{}
    for k in r.ORDER:
        Q = np.zeros((4,4))
        for l in r.ORDER[:r.ORDER.index(k)]:
            if l in r.RETURNS:
                i,j = r.EDGES[l]
                Q[i,j] = widths[l]/(np.sqrt(2)*(z0[k]-z0[l]))
                Q[j,i] = -Q[i,j]
        V = np.linalg.solve(np.eye(4)+Q/2,np.eye(4)-Q/2)
        U = np.eye(4,dtype=complex)
        U[np.ix_(r.EDGES[k],r.EDGES[k])] = r.stage(np.array([x[k]]),k in r.MAIN)[0]
        ops[k], Vs[k], Us[k] = V@U@V.T,V,U
    S = r.reciprocal(x[None,:],z0,widths)[0]
    A = ops[0]
    V,U = Vs[3],Us[3]
    B = ops[4]@ops[1]@ops[2]@ops[5]
    T = V.T@B@B.T@V
    term = (A@V)@(U@T@U.T-T)@(A@V).T
    old = np.max(abs(S-A@A.T-term))
    fixed = np.max(abs(S-A@B@B.T@A.T-term))
    assert fixed < 1e-13
    print("width",t,"old error",old,"corrected error",fixed)


if __name__=='__main__':
    for n in range(2,9):
        isolated(n)
        assembled(n)
    for t in [1e-7,1e-8,1e-9]:
        cascade(t)
