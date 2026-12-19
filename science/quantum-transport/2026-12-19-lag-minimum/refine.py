"""Optional high-precision refinement of coarse nominal parameters.

Requires mpmath. This diagnostic recomputes the input file's state and pole
centers without writing files. The proof checker does not call this script.
"""
from mpmath import mp
from pathlib import Path
import json

mp.dps=95
mpI=mp.mpc(0,1)
coarse=[
    99744197817904,
    99197723978581,
    98039314726909,
    95814116018044,
    91882552472997,
    85449167021563,
    75687319638069,
    61979328137026,
    23083710384479,
    44224491949255,
    100260244320826,
    100828362688489,
    102081676420613,
    104665195751889,
    109802792723343,
    119991397910364,
    141064632203451,
    190427635342942,
    354692465720472,
    231996500963,
    130599969414795]
centers=[
    (100000028609796, 136424102386),
    (99993977656762, 591406230767),
    (99962233792895, 1592332030109),
    (99834881807555, 3613420526795),
    (99398847808336, 7401629038888),
    (98075044048045, 14042964227939),
    (94479211672542, 24834219523627),
    (85855132862565, 40558444914794),
    (68190008583513, 59736449812387),
    (38654695472988, 76819792506553),
    (0, 83849947798902)]
m=[mp.mpf(x)/10**14 for x in coarse]
roots=[mp.mpc(x,y)/10**14 for x,y in centers]


def fg(m):
 p=[*m[:10],mp.zero]+[-x for x in reversed(m[:10])]
 q=m[10:19]+[-x for x in reversed(m[10:19])]
 c=m[19]
 mu=1_000_000_000*m[20]
 r=p+q
 s=[1]*21+[-1]*18
 Z=[]
 for j,t in enumerate(roots):
  for it in range(15):
   nums=[t-u for u in r]
   ratio=mp.fprod(nums[:21])/(-c*mp.fprod(nums[21:]))
   g=mp.fsum(sj/d for sj,d in zip(s,nums))
   move=(1-mpI*(-1)**j/ratio)/g
   t-=move
   if abs(move)<mp.mpf('1.e-88'):break
  assert abs(move)<mp.mpf('1.e-85')
  roots[j]=t
  Z.append(t)
 Z+=list(map(lambda t:-mp.conj(t),Z[:-1]))
 m0=m2=d=mp.zero
 N=20
 g0=[mp.zero]*N;g2=g0.copy();gd=g0.copy()
 for j,t in enumerate(Z):
  j0=j if j<11 else j-11
  w=[1/(t-u) for u in r]
  g=mp.fsum(sj*d0 for sj,d0 in zip(s,w))
  gp=-mp.fsum(sj*d0*d0 for sj,d0 in zip(s,w))
  f=1/g
  h=t*t/g
  m0+=mp.im(f)
  m2+=mp.im(h)
  if j0%2==0:d+=mp.im(1/(1-t)-1/(1+t))
  for k in range(N):
   if k<19:
    i=k if k<10 else k+11
    l=20-i if k<10 else 59-i
    L=-s[i]*(w[i]-w[l])
    D=s[i]*(w[i]**2-w[l]**2)
   else:L,D=-1/c,0
   dz=-L/g
   dg=D+gp*dz
   g0[k]-=mp.im(f*f*dg)
   g2[k]+=mp.im(2*t*dz*f-h*dg*f)
   if j0%2==0:gd[k]+=mp.im(dz*((1-t)**-2+(1+t)**-2))
 A=mp.sqrt(3*m2/m0)
 R=mp.pi*m0/(2*A)
 v=[(y/m2-x/m0)/2 for x,y in zip(g0,g2)]
 F=[A*(b+d*x)-mu*R*(t/m0-x) for b,x,t in zip(gd,v,g0)]
 F.append(1_000_000_000*(mp.mpf('.999999')-R))
 return mp.matrix(F),d*A,R


if __name__=='__main__':
    # A single high-precision finite-difference preconditioner suffices.
    h=mp.mpf('1e-32')
    F,D,R=fg(m)
    H=mp.matrix(len(m))
    for j in range(len(m)):
        trial=m.copy()
        trial[j]+=h
        column=(fg(trial)[0]-F)/h
        for i in range(len(m)):
            H[i,j]=column[i]
    inv=H**-1
    for it in range(24):
        F,D,R=fg(m)
        mag=max(abs(x) for x in F)
        print(it,mp.nstr(mag,6),mp.nstr(D,30),mp.nstr((1-R)*1e6,20))
        if mag<mp.mpf('1.e-79'):
            break
        m=list(mp.matrix(m)-inv*F)
    assert mag<mp.mpf('1.e-76')
    fix=lambda y:int(mp.nint(y*10**70))
    data={'digits':70,'state':[fix(u) for u in m],
          'poles':[[fix(t.real),fix(t.imag)] for t in roots]}
    expected=json.loads(Path(__file__).with_name('seed.json').read_text())
    if data!=expected:
        print('Input differs from the recomputed numerical center.')
        print(json.dumps(data,indent=2))
    else:
        print('All 70-place seed entries reproduced.')
