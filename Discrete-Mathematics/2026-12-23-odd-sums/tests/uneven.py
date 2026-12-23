"""Feasibility before placing points. X concentrated in a single class.
Classes indexed in the full cyclic group of order 2*t*w.
"""
def schedules(t,d):
 # even support on 2*i, odd on order-two class t, so t odd
 def fill(n,cap):
  if n==0:yield ();return
  for i in range(cap+1):
   for rest in fill(n-1,cap-i):yield (i,)+rest
 for v in fill(t//2,d//2):
  a=(d-2*sum(v),)+v+v[::-1]
  if min(a)>0 and min(a)<max(a):yield a

def scan(t,h):
 count=0; screened=0;best=(0,None)
 for D in range(1,h+1):
  for x in range(1,D):
   # all mixed require w<=x*b. restrict (D,x) first.
   den=D*D
   def good(w):return (den+2*t*w)**2>2*den**2
   if not good(x*((D-x-1)//t)):continue
   for a in schedules(t,D-x):
    count+=1
    w=x*min(a)
    if not good(w):continue
    # At nonzero even target class need distinct sum orbits.
    for z in range(1,t//2+1):
     cap=sum(a[i]*a[(z-i)%t] for i in range(t))-a[(z*pow(2,-1,t))%t]
     w=min(w,cap//2)
    # At class zero at most x(x-1)/2 and sum_i a_i²/2
    w=min(w,(x*(x-1)+sum(v*v for v in a))//2)
    if not good(w):continue
    # If w is even the reflection on X has no fixed label.
    if w%2==0 and x%2: w-=1
    if not good(w):continue
    screened+=1
    ratio=2*t*w/den
    if ratio>best[0]:best=ratio,(D,x,a,w)
    if screened<=1:print('first',t,D,x,a,w,'%.7f'%ratio,flush=True)
 print(t,h,count,screened,best,flush=True)
for t,d in ((3,80),(5,80),(7,65),(9,53),(11,35)):scan(t,d)
