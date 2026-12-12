"""Independent exact derivation from certified dual data and primal endpoints.
Run python -B interval_audit.py. Reads the signed arithmetic witnesses only.
"""
from fractions import Fraction as F
from pathlib import Path
from json import loads
if not __debug__: raise RuntimeError('Enable assertions')
base=Path(__file__).resolve().parent
ds=[
('main','11.0501864080701','11.0501864080704','5e-7','5e-14','11.050186401',[('2e-5','0.125')]),
('D3','11.05628760266521301','11.05628760266521302','2e-9','1e-19','11.056287533',[('1e-7','0.125'),('1.5e-8','0.01')]),
('D4','11.05637611378641977','11.05637611378641978','6.4e-10','6e-20','11.056376113',[('2e-8','0.125'),('1e-8','0.02'),('4.5e-9','0.01')])]
s=F('1e-11')
rows=[]
for name,lower,upper,tau,inflate,omit,bands in ds:
 L,U,tau,inflate,omit=map(F,(lower,upper,tau,inflate,omit))
 d=loads((base/(name+'.json')).read_text())
 mesh=d['mesh']
 weights=[F(v-u,mesh[-1]) for u,v in zip(mesh,mesh[1:])]
 H=d['h']
 assert len(H)==len(weights)
 # Exact integrals by shifted Legendre orthogonality, reflected to the entire interval.
 I=sum(w*h[0] for w,h in zip(weights,H))/d['scale']
 J=sum(w*sum(F(a*a,2*i+1) for i,a in enumerate(h)) for w,h in zip(weights,H))/d['scale']**2
 N=J/I**2
 lam=(1+inflate)*F(d['l'],d['scale'])/I**2
 assert L<N+5000*lam<U and N<F('4.48')
 # tau comes from certified gap, which includes a sharper primal than the published decimal lower.
 assert N-1<(2-tau-2*s)**2
 assert (1-s)*L>(1+s)*omit
 print(name, 'N x 1e12 rounded down', N*10**12//1, 'deletion gap x 1e12 lower', ((1-s)*L-(1+s)*omit)*10**12//1)
 eta=tau+2*s
 left=((1-s)*L-N-4*eta)/(5000*(1+s))
 for delta,C in bands:
  delta,C=F(delta),F(C)
  right=(1+delta/2)*(1-delta)*lam+(1+2/delta)*C*eta**2
  print('  inactive gap x 1e16 lower', (left-right)*10**16//1)
  assert left>right
 rows.append((L,U,N,tau))
for i,(rad,margin) in enumerate([('0.04','0.00036'),('0.005','0.00000082')]):
 r=F(rad)
 _,U,N,t=rows[i]
 L,_,M,u=rows[i+1]
 diff=L-U
 gap=diff-r*(abs(diff-M+N)+4*t+4*u)-r*r*(M+4*u-1)
 print('dimension gap x 1e12 lower',gap*10**12//1)
 assert gap>F(margin)
