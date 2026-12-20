"""Analyze independent synthetic schedules, including unfavorable comparisons."""
import csv,math
from collections import defaultdict
from pathlib import Path
s=defaultdict(dict)
for row in csv.reader((Path(__file__).parent/'stone.csv').open()):
    if row[0]=='dimension': continue
    D,n,d,r,h,c=map(int,row)
    assert 1<=h<=n and h not in s[D,n,d,r]
    s[D,n,d,r][h]=c
assert len(s)==77
stats={}; totals=0
for (D,n,d,r),counts in s.items():
    totals+=r;assert sum(counts.values())==r
    mean=sum(c*h for h,c in counts.items())/r
    se=math.sqrt(sum(c*(h-mean)**2 for h,c in counts.items())/r/(r-1))
    tails=[sum(c for h,c in counts.items() if h>=j)/r for j in range(2,n+1)]
    stats[D,n,d]=(mean,se,tails,r)
print('Orders',totals,'settings',len(s))
Ncomp=sum(1 for D,n,d in stats if D!=d)
print('D n competitor_Ldimension nrep mean_L mean_other diff SE_diff reversed_tail_count worst_tail_difference')
reverse=total=passed=means=tailwins=0
for (D,n,d),(m,t,a,r) in sorted(stats.items()):
    if d==D:continue
    ml,tl,b,r2=stats[D,n,D];assert r2==r
    gap=[u-v for u,v in zip(a,b)]
    neg=sum(z<0 for z in gap);reverse+=neg;total+=len(gap);tailwins+=sum(z>0 for z in gap)
    delta=math.sqrt(math.log(2*len(stats)/0.05)/(2*r)) # simultaneous two-sided DKW
    passed+=min(gap)<-2*delta
    means+=m<ml
    print('%d %d %d %d %.6f %.6f %.6f %.6f %d %.6f'%(D,n,d,r,ml,m,m-ml,math.hypot(t,tl),neg,min(gap)))
print('mean reversals',means,'of',Ncomp,'tail comparisons',total,'favorable',tailwins,'reversed',reverse,'ties',total-tailwins-reverse)
print('sample pair comparisons with a tail reversal past simultaneous 95% DKW bound:',passed)
