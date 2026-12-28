"""Independent numerical diagnostics for the information–disturbance and search arguments.

Use Python with NumPy and CVXPY/SCS. These checks do not prove the inequalities.
Choi ordering is output then input. The decoder SDP minimizes diamond error directly.
"""
import math
import numpy as np
import cvxpy as cp

rng = np.random.default_rng(438902)
eye = np.eye
adj = lambda a: a.conj().T


def random_complex(*shape):
    return rng.standard_normal(shape) + 1j * rng.standard_normal(shape)


def gram(a):
    return adj(a) @ a


def choi(kraus):
    return sum(np.outer(a.ravel(), a.ravel().conj()) for a in kraus)


def psd(k):
    return cp.Variable((k, k), hermitian=True)


def half_diamond_min(delta, output_size, n, constraints):
    z = psd(output_size * n)
    t = cp.Variable()
    constraints += [z >> 0, z >> delta, t * eye(n) >>
                    sum(z[i*n:(i+1)*n, i*n:(i+1)*n] for i in range(output_size))]
    program = cp.Problem(cp.Minimize(t), constraints)
    answer = program.solve(solver="SCS", eps=1e-7, max_iters=15000)
    if program.status != 'optimal':
        raise ValueError(program.status)
    return answer


def errors(v):
    p, r, n = v.shape
    assert np.linalg.norm(gram(v.reshape(p*r, n)) - eye(n)) < 1e-10
    center = psd(r)
    t = half_diamond_min(choi(v)-cp.kron(center, eye(n)), r, n,
                         [center >> 0, cp.trace(center) == 1])
    decoder = psd(n*p)
    affine = [np.kron(eye(n), k.T) for k in v.transpose(1, 0, 2)]
    delta = sum(left @ decoder @ adj(left) for left in affine) - choi([eye(n)])
    s = half_diamond_min(delta, n, n,
                         [decoder >> 0, sum(decoder[j*p:(j+1)*p, j*p:(j+1)*p]
                                            for j in range(n)) == eye(p)])
    return t, s


def largest_t(n, s):
    s = min(1-1/n**2, max(0, s))
    m = n*n
    if s <= (1-2/m)**2:
        return s**.5
    return ((m-2)*s + 2*((m-1)*s*(1-s))**.5) / m


def bound_s(n, t):
    return 2*t - t*t - t/n**2


def weyl(n):
    return [np.roll(np.diag(np.exp(2j*np.pi*np.arange(n)*b/n)), a, axis=0)
            for a in range(n) for b in range(n)]


def public_projector(n, d):
    # Symmetric tensors in Sym^(d-1)(C^2) tensor Sym^(n-1)(C^2).
    v = np.zeros((d*n, d+n-1))
    for a in range(d):
        for b in range(n):
            v[a*n+b, a+b] = (math.comb(d-1,a) * math.comb(n-1,b) /
                               math.comb(d+n-2,a+b))**.5
    assert np.linalg.norm(gram(v) - eye(d+n-1)) < 1e-10
    z = (v @ adj(v)).reshape(d,n,d,n)
    assert np.linalg.norm(np.trace(z, axis1=0, axis2=2)-(d+n-1)*eye(n)/n)<1e-10
    assert np.linalg.norm(np.trace(z, axis1=1, axis2=3)-(d+n-1)*eye(d)/d)<1e-10
    return v


def projection_example(n, d, column_basis):
    t = 1-column_basis.shape[1]/(n*d)
    public = [np.vstack((k.reshape(d,n)/d**.5, np.zeros((n,n))))
              for k in column_basis.T]
    private = np.vstack((np.zeros((d,n)), t**.5*eye(n)))
    return np.stack(public+[private]), t, bound_s(n,t)


def sdp_checks():
    deviations = []
    trials = []
    for n, candidates in [(2,[0,.10,.25,.375,.65,.75]),(3,[.2,.8,8/9])]:
        w = weyl(n)
        for s in candidates:
            v = np.stack([(1-s)**.5 * w[0]]+[(s/(n*n-1))**.5 * k for k in w[1:]], axis=1)
            trials.append((v,largest_t(n,s),s))
        if n==2:
            for j in range(4):
                trials.append(projection_example(n,n,np.stack([u.ravel()/n**.5 for u in w[j:]],axis=1)))
        for d in ([3,4] if n==2 else [4]):
            trials.append(projection_example(n,d,public_projector(n,d)))
    for v, ideal_t, ideal_s in trials:
        t,s = errors(v)
        print('SDP boundary n=%d  t=%.8f  s=%.8f  target=(%.8f,%.8f)'%
              (v.shape[-1],t,s,ideal_t,ideal_s))
        deviations.append(max(abs(t-ideal_t),abs(s-ideal_s)))
    assert max(deviations) < 1e-5
    slacks = []
    for n,p,r in [(2,2,2),(2,3,4),(2,5,2),(3,3,3),(3,2,5)]*3:
        v=np.linalg.qr(random_complex(p*r,n))[0].reshape(p,r,n)
        t,s=errors(v)
        slacks.append(min(largest_t(n,s)-t,bound_s(n,t)-s))
    print('Boundary tests',len(trials),'max absolute deviation',max(deviations))
    print('Random channel pairs',len(slacks),'minimum slack',min(slacks))
    assert min(slacks)>-1e-5


def quaternion_checks():
    # Pairs (x,y) represent x+y*j. All complex Hermitian inputs tested.
    def norm2(z):
        return np.linalg.norm(z)**2

    def form(z,h):
        x,y=z.T
        return np.array([1j*(x.conj()@h@x-y.conj()@h@y),2j*x.conj()@h@y])

    def loss(z,hs):
        return sum(norm2(form(z,h)) for h in hs) / norm2(z)**2

    def orthogonal_trial(z,hs):
        x,y=z.T
        # Components of z^*(iH)(b+cj), ignoring left multiplication by i.
        def expand(w):
            b,c=w.T
            quats=[(x.conj()@h@b-y@h.conj()@c.conj(),
                    x.conj()@h@c+y@h.conj()@b.conj()) for h in hs]
            return np.array(quats).view(float).ravel()
        m=z.size
        system=np.stack([expand(np.ascontiguousarray(v).view(complex).reshape(z.shape))
                         for v in eye(2*m)],axis=1)
        w=np.ascontiguousarray(np.linalg.svd(system)[2][-1]).view(complex).reshape(z.shape)
        assert np.linalg.norm(expand(w))<1e-9
        return w

    errors=[]
    for n in range(2,10):
        for _ in range(10):
            hs=[eye(n)]
            for j in range(n-2):
                a=random_complex(n,n)
                hs.append((a+adj(a))/(2*n))
            z=random_complex(n,2)
            f=loss(z,hs)
            b=sum(np.linalg.norm(h,2)**2 for h in hs)
            assert f<=b+1e-10
            w=orthogonal_trial(z,hs)
            t=(norm2(z)*f/(norm2(w)*b))**.5
            x,y=w.T
            trials=[]
            for a in [w, np.stack((1j*x,-1j*y),axis=1),
                      np.stack((-y,x),axis=1), np.stack((1j*y,1j*x),axis=1)]:
                trials.append(z+t*a*(1 if np.vdot(z,a).real>=0 else -1))
                for h in hs:
                    errors.append(np.linalg.norm(form(trials[-1],h)-form(z,h)-t*t*form(a,h)))
            assert min(loss(col,hs) for col in trials)<=f/(1+f/b)+1e-10
    print('Quaternion trial identities',len(errors),'maximum residual',max(errors))
    assert max(errors)<1e-9


def decoder_checks():
    def psqrt(k):
        eig, u = np.linalg.eigh(k)
        return (u*np.sqrt(np.where(eig>1e-12,eig,0))) @ adj(u)
    def trace_norm(a):
        return np.linalg.svd(a,compute_uv=False).sum()
    residuals=[]
    slacks=[]
    for p,r in [(2,4),(2,2),(3,3),(5,3),(6,3),(7,3),(3,5),(5,8)]:
        n=2
        v = np.linalg.qr(random_complex(p*r,n))[0].reshape(p,r,n)
        w = v.reshape(p,r*n)
        k = gram(w)
        lam = np.trace(k.reshape(r,n,r,n),axis1=1,axis2=3)/n
        ell = np.kron(lam,eye(n))
        s = psqrt(k)
        t = s-psqrt(ell)
        u = np.linalg.pinv(s, rcond=1e-10)
        polar = w @ u
        recovered_kraus = [(adj(polar) @ a)[i*n:(i+1)*n] for a in
                            v.transpose(1,0,2) for i in range(r)]
        recovered_choi = choi(recovered_kraus)
        residuals.append(np.linalg.norm(sum(gram(e) for e in recovered_kraus)-eye(n)))
        delta = recovered_choi-choi([eye(n)])
        h = np.trace((t@t).reshape(r,n,r,n),axis1=0,axis2=2)
        maxent = eye(n).ravel()
        centered = (choi(t.reshape(r,n,r,n).transpose(0,2,1,3).reshape(r*r,n,n))
                    - (np.outer(h.ravel(),maxent)+np.outer(maxent,h.ravel().conj()))/2)
        residuals.append(np.linalg.norm(delta-centered))
        err=2*half_diamond_min(delta,n,n,[])
        slacks.extend([2*trace_norm(k-ell)-2*norm_t2(t),2*norm_t2(t)-err])
    assert max(residuals)<1e-9 and min(slacks)>-1e-5
    print('Polar channel tests',len(residuals)//2,'max residual',max(residuals),'minimum slack',min(slacks))


def norm_t2(t):
    return np.linalg.norm(t)**2


def projection_checks():
    # Exhaustive integer checks on an explicit finite grid, including both tails.
    from fractions import Fraction
    checked=0
    for n in range(2,12):
        a=Fraction()
        tail=set()
        while a.denominator <= n*24:
            tail.update([a,1-a])
            a = 1/(n*n*(1-a))
        for d in range(1,25):
            for k in range(n*d+1):
                x=Fraction(k,d)
                y=min(x,n-x)
                while 0<y<1:
                    y=n-1/y
                t=1-x/n
                expected=(n*n*t*(1-t)>=1 or t in tail)
                assert (y>=0) == expected
                if 1<=x<=n-1:
                    # Row and column entries below are lengths multiplied by d.
                    totals=[0]*k
                    last=[-1]*k
                    used=set()
                    for i in range(d):
                        total=0
                        for j in range((i*k)//d, ((i+1)*k+d-1)//d):
                            length=min((i+1)*k,(j+1)*d)-max(i*k,j*d)
                            assert length>0
                            color=(i+j)%n
                            assert last[j]!=color and (i,color) not in used
                            used.add((i,color))
                            last[j]=color
                            total+=length
                            totals[j]+=length
                        assert total==k
                    assert totals==[d]*k
                checked+=1
    print('Exact projection-ratio checks',checked)


if __name__ == '__main__':
    projection_checks()
    quaternion_checks()
    decoder_checks()
    sdp_checks()
