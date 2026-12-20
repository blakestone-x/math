"""Controls and a separately integrated family of feasible synthetic currents."""
from pathlib import Path
import json
from math import exp
from meter import read,e,h,k

if not __debug__:
    raise RuntimeError('Enable assertions')
a=json.loads(Path(__file__).with_name('limits.json').read_text())
p=read(a)
assert p['decision']=='EXCLUDED_HEAT'
assert 12170442830<=p['heat_floor_W_units_1e-24']<=12170442840
assert p['reversible_floor_W_units_1e-24']==11599440000
for n in range(1,10):
    r=read(dict(a,channels_max=n))
    assert r['decision']==('EXCLUDED_HEAT' if n<9 else 'INCONCLUSIVE')
assert read(dict(a,heat_max_W="1.3e-14"))['decision']=='INCONCLUSIVE'
assert read(dict(a,current_min_A='2e-10',channels_max=1))['decision']=='EXCLUDED_CURRENT'
for b in [dict(a,model="unspecified"),dict(a,hot_max_K=2.0),dict(a,channels_max=0),
          dict(a,current_min_A="-1"),dict(a,cold_min_K="3"),dict(a,extra=True)]:
    try:
        read(b)
        raise AssertionError('Invalid input accepted')
    except ValueError:
        pass
print('PASS. Nine channel screens, two controls and six invalid inputs.')
# Midpoint quadrature for clamped full-passband windows. Floating diagnostic only.
count=0
for H,C in [(2.,1.),(.35,.30),(1.1,.1)]:
    B=C/(H-C)
    E=float(k)*(H-C)
    for n in [1,4,12]:
        for z in [.7,2,3.3,5.,9.]:
            for r in [.03,.15,.32,.92]:
                total=energy=0.
                for j in range(2048):
                    t=(j+.5)*r/2048
                    m=r/2048*(1/(1+exp(z+t/(1+B)))-1/(1+exp(z+t/B)))
                    total+=m
                    energy+=m*t
                if 2*n*total>=z:
                    continue
                V=(z-2*n*total)*E/float(e)
                J=n*total*E/float(h)
                Q=(float(e)*V*(1+B)+float(h)*J*(1+2*B))*J+n*energy*E**2/float(h)
                case=dict(a,channels_max=n,hot_max_K=str(H),cold_min_K=str(C),
                    voltage_min_V=str(V),current_min_A=str(J*float(e)),heat_max_W=str(Q*1.000001))
                assert read(case)['decision']=='INCONCLUSIVE'
                count+=1
print('PASS.',count,'independent synthetic passbands, with one ppm allowance for numerical quadrature.')
