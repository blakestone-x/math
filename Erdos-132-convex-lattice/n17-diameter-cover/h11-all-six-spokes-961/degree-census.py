from input import *
import sys
for m in range(4,11):
 hist=Counter()
 for u in solve(m):
  a={x for e in u for x in e}
  k=len(a)-m
  if k>0:
   maxdeg=max(sum(a in e for e in u) for a in a)
   assert maxdeg<=8
   c=profilecaps(u);hist[k,c//6,maxdeg]+=1
 print(m,sorted(hist.items()),flush=True)