from itertools import product
for t in range(5,24,2):
 for g in range((t-1)//2,0,-1):
  if (2*t*g+(t+g)**2)**2<=2*(t+g)**4: break
  if g**(t//2)>1e7: continue
  count=0
  for a in product(range(g),repeat=t//2):
   s = [0]+[i+t*x for i,x in enumerate(a,1)]
   s+= [-x for x in s[1:]]
   C={(x+y)%(t*g) for x in s for y in s if x!=y and (x+y)%t}
   if len(C)==g*(t-1):
    count+=1;print(t,g,2*t*g/(t+g)**2,s,flush=True);break
  if not count:print('none',t,g,flush=True)
