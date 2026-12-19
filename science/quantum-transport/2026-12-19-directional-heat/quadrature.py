"""Independent numerical check of the permutation table and direct physical currents."""
import mpmath as m
from pathlib import Path
from itertools import combinations
m.mp.dps=45
y=list(map(m.mpf,Path(__file__).with_name('stationary.txt').read_text().split()))
v,a,b,d,e,A,B,C,D,L=y
logits=[v,a,d,v]
slopes=[m.mpf('.5'),b,e,1]
r=[v*(1-2*L),A,C,0]
s=[-L,B,D,0]
cuts=[-m.inf,m.inf]
for p,q in [(logits,slopes),(r,s)]:
    for i,j in combinations(range(4),2):
        cuts.append((p[j]-p[i])/(q[i]-q[j]))
cuts.sort()
bands='BCHA HCBA BCHA BAHC BCHA BHCA CHBA CABH CBAH CABH ACBH ACHB BCHA'.split()
F=lambda z:1/(1+m.exp(z))
target=m.findroot(lambda u:m.log1p(m.exp(-u))-u*F(u),1)
Qstar=2*target*m.log1p(m.exp(-target))-3*m.polylog(2,-m.exp(-target))
current=[[0,0] for _ in range(4)]
for pattern,x0,x1 in zip(bands,cuts,cuts[1:]):
    x=x0+1 if x1==m.inf else x1-1 if x0==-m.inf else (x0+x1)/2
    cols=sorted(range(4),key=lambda i:logits[i]+x*slopes[i])
    rows=sorted(range(4),key=lambda i:r[i]+x*s[i])
    for i,letter in enumerate(pattern):
        j='HABC'.index(letter)
        assert j==cols[rows.index(i)]
        if j!=i:
            for h in [0,1]:
                f=lambda x:x**h*(F(logits[i]+slopes[i]*x)-F(logits[j]+slopes[j]*x))
                current[i][h]+=m.quad(f,[x0,x1])
P=v*current[0][0]
Q=2*P+current[0][1]
print('Power',m.nstr(P,27))
print('Heat',m.nstr(Q,27))
print('Heat error',m.nstr(Q-Qstar,6))
print('Probe moment errors',*[m.nstr(x,6)for pair in current[1:3]for x in pair])
assert abs(Q-Qstar)<m.mpf('1e-30')
assert max(abs(x)for pair in current[1:3]for x in pair)<m.mpf('1e-30')
