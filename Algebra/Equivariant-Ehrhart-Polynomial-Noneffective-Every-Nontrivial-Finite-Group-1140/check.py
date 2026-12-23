from math import comb
cnt=0
for p in [2,3,5,7,11,13,17]:
 for m in range(1,101):
  for f in range(1,m+1):
   if (m-f)%p: continue
   c=(m-f)//p
   D=(p-1)*f
   # B0=(1-t)^f (1+(p-1)t^p)^(f+c)/(1-t^p)^f.
   vals=[]
   for n in range(m+1,m+D+1):
    z=0
    for j in range(min(f,n)+1):
     if (n-j)%p: continue
     d=(n-j)//p
     inner=sum(comb(f+c,k)*(p-1)**k*comb(f+d-k-1,d-k) for k in range(min(f+c,d)+1))
     z+=(-1)**j*comb(f,j)*inner
    vals.append(z)
    if z: break
   assert any(vals),(p,m,f)
   cnt+=1
print('PASS',cnt)
