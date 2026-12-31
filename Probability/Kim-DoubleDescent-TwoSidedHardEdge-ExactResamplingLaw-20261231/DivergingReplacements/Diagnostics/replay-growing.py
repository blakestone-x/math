"""Growing-replacement checks: actual fits and exact private-residual decomposition."""
import numpy as np
from scipy.linalg import lstsq,solve
rng=np.random.default_rng(241232)

def trial(d,D,r,side,kind):
    n=d+side*D;k=n-r
    Xc=rng.normal(size=(k,d));Xa=rng.normal(size=(r,d));Xb=rng.normal(size=(r,d))
    noise=lambda z: rng.normal(size=z) if kind=='gaussian' else rng.choice([-1.,1.],size=z)
    ec,ea,eb=noise(k),noise(r),noise(r)
    fit=lambda X,y:lstsq(X,y,lapack_driver='gelsy')[0]
    w1,w2=fit(np.r_[Xc,Xa],np.r_[ec,ea]),fit(np.r_[Xc,Xb],np.r_[ec,eb])
    Q,R=np.linalg.qr(Xc.T,mode='complete')
    s,u=Q[:,:k],Q[:,k:]
    common=solve(R[:k,:].T,ec) if k else np.empty(0)
    C=R[:k,:].T
    correction=[]
    for X,e,w in [(Xa,ea,w1),(Xb,eb,w2)]:
        A=X@s;B=X@u
        if side<0:
            ws=common
            delta=e-A@ws
            wn=fit(B,delta)
        else:
            q,Rp=np.linalg.qr(B,mode='complete');t=B.shape[1]
            ap=q[:,t:].T@A;ep=q[:,t:].T@e
            ws=fit(np.r_[C,ap],np.r_[ec,ep]) if k else np.empty(0)
            delta=q[:,:t].T@(e-A@ws)
            wn=solve(Rp[:t,:],delta)
        wrec=s@ws+u@wn
        assert np.allclose(wrec,w,rtol=3e-7,atol=2e-7)
        correction.append(r*np.sum((ws-common)**2)/d)
    return np.array([np.dot(w1,w1)/d,np.dot(w2,w2)/d,np.dot(w1,w2)/d,np.dot(w1-w2,w1-w2)/(2*d),max(correction)])
D=3
ref=0.5*(1/rng.chisquare(D+1,100000)+1/rng.chisquare(D+1,100000))
print('Reference separation quartiles',np.round(np.quantile(ref,[.25,.5,.75]),5),flush=True)
for d in (80,240):
    for r in (int(d**.6),d//2):
        for kind in ('gaussian','rademacher'):
            for side in (-1,1):
                vals=np.array([trial(d,D,r,side,kind) for _ in range(250)])
                q=np.quantile(vals[:,3],[.25,.5,.75])
                print(f'd={d} r={r} side={side:+} {kind}: quartiles {np.round(q,4)} norm corr {np.corrcoef(vals[:,:2].T)[0,1]:+.3f} median |inner| {np.median(abs(vals[:,2])):.4f} median scaled correction {np.median(vals[:,4]):.5g}',flush=True)
print('All 4000 paired direct least-squares reconstructions agree with exact decomposition.')
