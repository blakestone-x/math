"""Small exact examples at the order-86 tie. Rank tests are supplementary."""
import numpy as np
import sympy as sy
from itertools import product
from check import x,y,t,f,g,A,B,a,b,c,z,d,e,h,K,J,N,F0,G0,aff,dim

P=1009
point=(14,18,23)
K0,J0,N0=point
shift={d:1,e:0,h:-7}
Q={x:sy.Rational(J0,K0),y:sy.Rational(N0,K0),t:sy.Rational(1,3*K0)}
coords={K:K0,J:J0,N:N0}
F=f.subs(shift)
assert F.subs(Q)==0
m,l,q=16,21,5


def mul(u,v):
    return np.convolve(u,v)[:len(u)]%P


def powers(u,n):
    out=[np.zeros(len(u),dtype=np.int64)]
    out[0][0]=1
    for _ in range(n):
        out.append(mul(out[-1],u))
    return out


def evaluate(pts,poly):
    U,V,W=[powers(col,3) for col in pts]
    out=np.zeros(len(pts[0]),dtype=np.int64)
    for (i,j,k),v in poly.terms():
        out+=int(v)%P*mul(mul(U[i],V[j]),W[k])
    return out%P


def reduce_mod(x0):
    a0,b0=sy.sympify(x0).as_numer_denom()
    return int(a0)*pow(int(b0),-1,P)%P


def local(roots,length,G):
    X,Y,T=[np.zeros(length,dtype=np.int64) for _ in range(3)]
    X[0],Y[0],T[0]=[reduce_mod(v) for v in roots]
    T[1]=1
    fp,gp=[sy.Poly(F1,x,y,t) for F1 in (F,G)]
    pts=X,Y,T
    dx,dy,ex,ey=[int(evaluate(pts,pol.diff(var))[0]) for pol in (fp,gp) for var in (x,y)]
    inv=pow(dx*ey-ex*dy,-1,P)
    for i in range(1,length):
        c0,d0=int(evaluate(pts,fp)[i]),int(evaluate(pts,gp)[i])
        X[i]=inv*(dy*d0-ey*c0)%P
        Y[i]=inv*(ex*c0-dx*d0)%P
    assert not evaluate(pts,fp).any() and not evaluate(pts,gp).any()
    U,V,W=[powers(v,m) for v in pts]
    M=np.column_stack([mul(mul(U[i],V[j]),W[k]) for i in range(m+1)
                       for j in range(min(2,m-i)+1) for k in range(m+1-i-j)])
    assert M.shape==(length,dim(m))
    return M


def rank(M):
    a0=M.copy()
    r0=0
    for j in range(a0.shape[1]):
        ids=np.flatnonzero(a0[r0:,j])
        if not len(ids):continue
        row=r0+ids[0]
        a0[[row,r0]]=a0[[r0,row]]
        a0[r0,j:]=a0[r0,j:]*pow(int(a0[r0,j]),-1,P)%P
        tail=a0[r0+1:,j:]
        tail[:]=(tail-tail[:,:1]*a0[r0,j:])%P
        r0+=1
        if r0==len(a0):break
    return r0


def jac(G):
    assert G.subs(Q)==0
    mat=sy.Matrix([F,G]).jacobian([x,y,t]).subs(Q)
    return mat.rank(),mat[:,:2].det()


def tests():
    roots=[[j for j in range(P) if j*j%P==v] for v in (2,3)]
    assert sy.isprime(P) and len(roots[0])*len(roots[1])==4
    print("Order-86 tie, chart point",tuple(Q.values()))
    for a0,b0 in [(1,0),(0,1),(3,-2),(1,1)]:
        # First two are geometrically split, third has the double residual direction.
        sing=sy.expand(a0*((x-3*t*J0)**2-2*(1-3*t*K0)**2)+
                       b0*((y-3*t*N0)**2-3*(1-3*t*K0)**2))
        assert jac(sing)==(1,0)
        print("Singular section at Q, A B",a0,b0,"rank and determinant",jac(sing))
        if a0==1 and b0==0:
            vertical=sing+3*t*(1-3*t*K0)
            assert jac(vertical)==(2,0)
            print("Smooth at Q with ramified parameter, rank and determinant",jac(vertical))
        z0=-a0*(J0*J0-2*K0*K0)-b0*(N0*N0-3*K0*K0)
        sub={A:a0,B:b0,a:0,b:0,c:0,z:z0}
        G=g.subs(sub)
        assert jac(G)[0]==2 and jac(G)[1]!=0
        jet=np.vstack([local((i,j,0),l,G) for i,j in product(*roots)])
        tie=local(tuple(Q.values()),q,G)
        assert rank(jet)==4*l and rank(np.vstack([jet,tie]))==4*l+q
        print("Regular at Q, A B",a0,b0,"jet ranks",4*l,4*l+q,"mod",P)
    # At this regular section check the integral derivation on a test polynomial.
    F1,G1=F0.subs(shift),G0.subs(sub)
    xyz=sy.Matrix([K,J,N])
    tangent=sy.Matrix([F1]).jacobian(xyz).T.cross(sy.Matrix([G1]).jacobian(xyz).T)
    def delta(W):
        return sy.expand(sy.Matrix([W]).jacobian(xyz).dot(tangent))
    assert delta(F1)==delta(G1)==0 and delta(K).subs(coords)!=0
    W=J*N+K*K-1
    values=[]
    for _ in range(q):
        values.append(int(W.subs(coords)))
        W=delta(W)
    print("First five tangent evaluations of JN+K^2-1:",values)


if __name__=="__main__":
    assert __debug__
    tests()
