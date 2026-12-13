"""Modular stress tests of both interpolation matrices.
A full rank modulo a prime certifies rational full rank on the tested
inputs. These samples supplement the uniform proof, not vice versa.
"""
from itertools import product
import numpy as np
import sympy as S
from check import X,Y,R,T,x,y,t,f,mons,coords,times_basis,subst,special

P = 1009


def pivots(mat):
    # Greedy independent columns, in the supplied order.
    A = mat.copy() % P
    r, kept = 0,[]
    for j in range(A.shape[1]):
        inds = np.flatnonzero(A[r:,j])
        if not len(inds):
            continue
        i = r+inds[0]
        A[[i,r]] = A[[r,i]]
        A[r,j:] = A[r,j:] * pow(int(A[r,j]),-1,P) % P
        band = A[r+1:,j:]
        band[:] = (band - band[:,:1]*A[r,j:]) % P
        kept.append(j)
        r += 1
        if r == len(A):
            break
    return kept


def val(g,Q):
    K,J,N = Q
    return S.expand(g.subs({x:S.Rational(J,K),y:S.Rational(N,K),t:S.Rational(1,3*K)}))


def on_chart(expr):
    return coords(expr.subs({x:R+X,y:T+Y}))


def sextic(triple,Q,g):
    F = f.xreplace(subst(triple))
    assert val(F,Q)==val(g,Q)==0
    keys = [(i,j,a,m) for i,j,a in mons(6) for m in range(4)]
    row = {key:i for i,key in enumerate(keys)}

    def block(columns):
        M = np.zeros((337,len(columns)),dtype='int64')
        for col,(D,shift,eval0) in enumerate(columns):
            u,v,b = shift
            for (i,j,a,m),z in D.items():
                if i+j+a+u+v+b<=6:
                    M[row[i+u,j+v,a+b,m],col] = int(z)%P
            assert S.sympify(eval0).is_Integer
            M[-1,col] = int(eval0)%P
        return M

    def locals0(expr,which):
        pol = on_chart(expr)
        return block([(times_basis(pol,m),shift,0) for shift in which for m in range(4)])

    def globals0(mult,which):
        return block([(on_chart(mult*x**i*y**j*t**a),(0,0,0),
                       val(mult*x**i*y**j*t**a,Q)*(3*Q[0])**6) for i,j,a in which])

    F0 = locals0(F,mons(5))
    gmon = sorted(mons(5,0),key=lambda m:-m[2])
    G0 = locals0(g,gmon)
    red = globals0(g,mons(4,2))
    idx = pivots(np.column_stack([F0,red,G0]))
    assert idx[:255] == list(range(255))
    keep = [i-255 for i in idx[255:]]
    assert len(keep)==53 and sum(gmon[i//4][2] for i in keep)==106
    glob = globals0(S.Integer(1),mons(6,2))
    M = np.column_stack([F0,G0[:,keep],glob])
    sel = pivots(M)
    assert sel[:277]==list(range(277)) and len(sel)==337
    print("Sextic",triple,Q,": rank",len(sel),"selected g count/weight",len(keep),106)


def multiply(A,B):
    return np.convolve(A,B)[:9]%P


def pmul(A,n):
    out = np.zeros(9,dtype='int64')
    out[0] = 1
    for _ in range(n):
        out = multiply(out,A)
    return out


def expansion(g,U,V):
    ans = np.zeros(9,dtype='int64')
    for (i,j,a),z in g.terms():
        ans[a:] += int(z)*multiply(pmul(U,i),pmul(V,j))[:9-a]
    return ans%P


def octic(triple,Q):
    F = f.xreplace(subst(triple))
    b0,c0 = [int(2*s) for s in special[triple]]
    # The line is K+J=b0, N-J=c0. Choose the free coefficient
    # of K+J-b0 so that the rational test point lies on the section.
    g0 = -2*x*x+y*y+1
    g1 = g0 + 6*t*(b0-c0)*x - 9*t*t*(b0*b0+c0*c0)
    assert g1.subs({x:3*t*b0-1,y:3*t*(b0+c0)-1}).expand()==0
    ell = 3*t*(1+x-3*b0*t)
    rat = -val(g1,Q)/val(ell,Q)
    g = S.expand(rat.q*g1+rat.p*ell)
    assert val(F,Q)==val(g,Q)==0
    assert g.subs({x:3*t*b0-1,y:3*t*(b0+c0)-1}).expand()==0
    basis = [t**j*v for v,m in ((1,9),(x,8),(y,8),(x*y,7),(x*x-2,7))
             for j in range(m)]
    rows = []
    roots = [[i for i in range(P) if i*i%P==z] for z in (2,3)]
    assert all(len(pair)==2 for pair in roots)
    for r,s in product(*roots):
        U,V = [np.zeros(9,dtype='int64') for _ in range(2)]
        U[0],V[0] = r,s
        A,B,C,D = 8,-6,-4*r*int(rat.q),2*s*int(rat.q)
        inv = pow(A*D-B*C,-1,P)
        FF,GG = [S.Poly(z,x,y,t) for z in (F,g)]
        for i in range(1,9):
            a,b = int(expansion(FF,U,V)[i]),int(expansion(GG,U,V)[i])
            U[i] = inv*(B*b-D*a)%P
            V[i] = inv*(C*a-A*b)%P
        assert not expansion(FF,U,V).any() and not expansion(GG,U,V).any()
        rows.extend(np.column_stack([expansion(S.Poly(z,x,y,t),U,V) for z in basis]))
    values = [val(z,Q)*(3*Q[0])**8 for z in basis]
    assert all(v.is_Integer for v in values)
    rows.append([int(v)%P for v in values])
    sel = pivots(np.array(rows,dtype='int64'))
    assert len(sel)==37 and sel[:32]==list(range(32))
    print("Octic",triple,Q,": rank",len(sel),"extra powers",[j-32 for j in sel[32:]])


if __name__=='__main__':
    assert __debug__ and S.isprime(P)
    print("Exact modular rank tests modulo",P)
    triple,Q = (1,0,-7),(14,18,23)  # actual tie at order 86
    K,J,N = Q
    for A,B in [(1,0),(0,1),(3,-2),(1,1)]:
        # (3,-2) is the double residual direction. First two split
        # geometrically. All examples are singular at Q.
        g = S.expand(A*((x-3*t*J)**2-2*(1-3*t*K)**2)
                     + B*((y-3*t*N)**2-3*(1-3*t*K)**2))
        assert all(val(g.diff(v),Q)==0 for v in (x,y,t))
        print("Singular input A,B =",A,B)
        sextic(triple,Q,g)
    for triple,Q in zip(special,[(2,8,10),(1,4,4),(2,8,1)]):
        octic(triple,Q)
