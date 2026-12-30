from fractions import Fraction as F
from math import prod
import sys
Y=int(sys.argv[1]) if len(sys.argv)>1 else 41
P=[p for p in range(3,Y+1,2) if all(p%d for d in range(3,int(p**.5)+1,2))]
Y=P[-1]
U=F(1,4*(Y-1)**2); L=F(1,3*(Y-1)**3)
data=[]
for p in P:
    v=F(p-2,(p*p-3*p+3)**2)
    data.append([(F(1),2*p-1),(1-v/F(p-2),(p-1)*(p-2)),(1+v,p-1)])
n=len(P); smin=[F(1)]*(n+1);smax=[F(1)]*(n+1);sd=[1]*(n+1)
for i in range(n-1,-1,-1):
    smin[i]=smin[i+1]*data[i][1][0];smax[i]=smax[i+1]*data[i][2][0];sd[i]=sd[i+1]*P[i]**2
low=neg=amb=visits=0
def visit(i,val,wt):
    global low,neg,amb,visits
    visits+=1
    if val*smin[i]*(1-L)>1:
        low+=wt*sd[i];return
    if val*smax[i]<1-U:
        neg+=wt*sd[i];return
    if i==n:
        amb+=wt;return
    for v,w in data[i]:
        visit(i+1,val*v,wt*w)
visit(0,F(1),1)
den=sd[0];assert low+neg+amb==den
print('Y',Y,'visits',visits,'weights',low,neg,amb,'den',den)
print('positive bracket',float(F(low,den)),float(F(low+amb,den)))
