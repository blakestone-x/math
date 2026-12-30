"""Independent direct CTMC vs quadratic-sector multi-time Pfaffian diagnostics."""
import numpy as np
from scipy.linalg import expm
from functools import lru_cache

def fock(n):
    d=1<<n
    c=[]
    for i in range(n):
        a=np.zeros((d,d))
        for s in range(d):
            if s>>i&1:
                a[s^(1<<i),s]=(-1)**((s&((1<<i)-1)).bit_count())
        c.append(a)
    return c,[a.T for a in c],[a.T@a for a in c]

def direct(n,r,l):
    d=1<<n
    Q=np.zeros((d,d))
    for s in range(d):
        for i in range(n):
            j=(i+1)%n
            for a,b,z in [(i,j,r[i]),(j,i,l[i])]:
                if s>>a&1:
                    # source occupied: hop if target empty, annihilate if occupied.
                    u=s^(1<<a)^(1<<b)
                    Q[u,s]+=z
                    Q[s,s]-=z
    return Q

def quad(n,r,l,sigma,c,h,num):
    Q=np.zeros_like(c[0])
    for i in range(n):
        j=(i+1)%n; tau=1 if i<n-1 else -sigma
        Q+=tau*(r[i]*(h[j]@c[i])+l[i]*(h[i]@c[j])+(r[i]+l[i])*(c[j]@c[i]))-r[i]*num[i]-l[i]*num[j]
    return Q

def pf(A):
    @lru_cache(None)
    def p(ids):
        if not ids:return 1.
        return sum(((-1)**(j+1))*A[ids[0],ids[j]]*p(ids[1:j]+ids[j+1:]) for j in range(1,len(ids)))
    return p(tuple(range(len(A))))

def prod(n,p):
    return np.array([np.prod([p[i] if s>>i&1 else 1-p[i] for i in range(n)]) for s in range(1<<n)])

def check():
    rng=np.random.default_rng(21186)
    max_gen=max_corr=max_mode=0.; corr_count=0; nfix=0
    for n in range(2,7):
      c,h,num=fock(n); d=1<<n
      v=[f for i in range(n) for f in (h[i],c[i])]
      # CAR coefficient extraction: anticommutator with partner yields scalar.
      J=np.kron(np.eye(n),np.array([[0.,1.],[1.,0.]]))
      for trial in range(4):
        p=rng.uniform(size=n)
        if trial==1:p[0]=1;p[-1]=0
        if trial==2:p=rng.integers(0,2,size=n).astype(float)
        if trial==3:p=np.zeros(n);p[0]=1
        R=prod(n,p)
        parity=np.array([(-1)**s.bit_count() for s in range(d)])
        rates=[(rng.uniform(0,2,n),rng.uniform(0,2,n)) for _ in range(3)]
        # zero-rate and strongly asymmetric fixture
        if trial==3:rates=[(r,np.zeros(n)) for r,l in rates]
        durations=[0.13,0.39,0.11]
        G=[direct(n,r,l) for r,l in rates]
        E=[expm(dt*g) for dt,g in zip(durations,G)]
        for sig in (1,-1):
          mask=parity==sig
          L=mask.astype(float); R0=R*mask; w=R0.sum()
          if w==0:continue
          H=[quad(n,r,l,sig,c,h,num) for r,l in rates]
          for g,q in zip(G,H):
            max_gen=max(max_gen,np.max(np.abs(g[:,mask]-q[:,mask])))
            assert np.max(np.abs(g[:,mask]-q[:,mask]))<1e-12
          Ms=[np.eye(2*n)]; Us=[np.eye(d)]
          for q,dt in zip(H,durations):
            # determine D from trace anticommutator rather than symbolic formulas
            D=np.empty((2*n,2*n))
            for i,a in enumerate(v):
              z=a@q-q@a
              for j,b in enumerate(v):
                # partner to extract coefficient j
                k=j^1; X=z@v[k]+v[k]@z
                D[i,j]=np.trace(X)/d
            Ms.append(expm(dt*D)@Ms[-1]); Us.append(expm(dt*q)@Us[-1])
          Fs=[]
          for t in range(4):
            f=[sum(Ms[t][i,j]*v[j] for j in range(2*n)) for i in range(2*n)]
            for i in range(2*n):
              z=np.linalg.solve(Us[t],v[i]@Us[t])
              max_mode=max(max_mode,np.max(np.abs(z-f[i])))
              assert np.max(np.abs(z-f[i]))<2e-9
            Fs.append(f)
          for rep in range(15):
            # distinct points and both same-time and unequal-time tests
            m=min(int(rng.integers(1,7)),4*n)
            pts=sorted([(int(k)//n,int(k)%n) for k in rng.choice(4*n,m,replace=False)],key=lambda x:(-x[0],x[1]))
            # actual independent direct CTMC, forward time
            y=R0.copy(); prev=0
            for t,i in reversed(pts):
              for k in range(prev,t):y=E[k]@y
              y=num[i]@y;prev=t
            target=y.sum()/w
            op=[Fs[t][2*i+e] for t,i in pts for e in (0,1)]
            A=np.zeros((2*m,2*m))
            for i in range(2*m):
              for j in range(i+1,2*m):
                A[i,j]=L@(op[i]@op[j])@R0/w;A[j,i]=-A[i,j]
            actual=pf(A)
            max_corr=max(max_corr,abs(actual-target));corr_count+=1
            assert abs(actual-target)<1e-8,(n,trial,sig,pts,actual,target)
          nfix+=1
    print('Sector fixtures:',nfix,'multi-time Pfaffian cases:',corr_count)
    print('max generator error',max_gen,'max mode error',max_mode,'max probability error',max_corr)
if __name__=='__main__':check()
