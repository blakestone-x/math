from math import comb
from pathlib import Path
import sys
if not __debug__:
    raise RuntimeError("Enable assertions")
def load(path):
    rows=[None]
    for k,line in enumerate(Path(path).read_text().splitlines(),1):
        col=line.split()
        assert int(col[0])==k
        row=[int(v,16) for v in col[1:]]
        assert row[0]==0 and min(row[1:])>0
        rows.append(row)
    return rows
def extend(vals,degree,length):
    a=vals[:degree+1]
    assert len(a)==degree+1
    last=[]
    while a:
        last.append(a[-1])
        a=[v-u for u,v in zip(a,a[1:])]
    ret=vals[:degree+1]
    while len(ret)<length:
        for i in range(degree-1,-1,-1):
            last[i]+=last[i+1]
        ret.append(last[0])
    assert ret[:len(vals)]==vals[:len(ret)]
    return ret
def positive(vals):
    while vals:
        assert vals[0]>0, vals[0]
        vals=[v-u for u,v in zip(vals,vals[1:])]

full=load('full.txt')
top=load('top.txt')
limit=len(full)-1
assert limit==285 and len(top)==587 and len(top[-1])==103
for k in range(1,limit+1):
    a=full[k]
    assert len(a)==3*k//2+1 and a[-1]==1
    assert a[:len(top[k])]==top[k]
    for j in range(2,len(a)-1):
        assert a[j]**2>a[j-1]*a[j+1]
print('Complete rows and overlap checked through',limit)
c=100
lower=[[0]+extend([row[-1-j] if len(row)>j+1 else 0 for row in full[1:]],2*j+1,limit+4*c+5) for j in range(c+2)]
for j in range(1,c+1):
    positive([lower[j][k]**2-lower[j-1][k]*lower[j+1][k] for k in range(limit+1,limit+4*j+4)])
print('Positive Newton coefficients for lower indices 1..',c)
rmax=min((len(top)-5)//3,192)
upper=[]
for r in range(rmax+3):
    start=r+4
    vals=[top[k][r//2+1] for k in range(start,len(top),2)]
    if r>=rmax+1 and len(vals)<r+1:break
    upper.append(extend(vals,r,max(len(vals),limit+2*rmax+20)))
for r in range(2,len(upper)-2):
    start=(limit+1-(r+4)+1)//2
    positive([upper[r][i]**2-upper[r-2][i+1]*upper[r+2][i-1] for i in range(start,start+2*r+1)])
assert len(upper)==195
print('Positive Newton coefficients for upper offsets 2..',len(upper)-3)

# Certify w/(1+exp(w)) <= .28 and w^2/(1+exp(w)) <= .49.
# On each small interval evaluate a positive Taylor sum at the left
# endpoint and the numerator at the right. For w>=4 both ratios decrease.
from fractions import Fraction as F
from math import factorial
for i in range(4000):
    w=F(i,1000)
    lower=1+sum(w**j/factorial(j) for j in range(13))
    assert (w+F(1,1000))*100 <= 28*lower
    assert (w+F(1,1000))**2*100 <= 49*lower
assert F(75**3,81)*F(8,9)**148 < F(12,1000)**2
assert 97*(430-97)>75*430
print('Exponential ratios, surplus constant and coverage pass.')
