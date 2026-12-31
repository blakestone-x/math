from buch import parts,prod
def slices(l,m,nu):
 l=l+(0,)*(3-len(l)); m=m+(0,)*(3-len(m)); nu=nu+(0,)*(3-len(nu))
 sh=l[2]+m[2]
 a,b=l[0]-l[2],l[1]-l[2];c,d=m[0]-m[2],m[1]-m[2]
 p,q,r=(u-sh for u in nu);t=b+d;e=p+q+r-a-b-c-d
 def I(e2,L,R):
  if L and not R and q-t-e2+r<1:return 0
  lo=max(e2-b,r-t,r-a,c+e2+L-p,e2+r-q,d+e2+R-q)
  hi=min(r-b-R,0,c+e2-q)
  return max(0,hi-lo+1)
 def II(z):
  if z and q-t+r<2:return 0
  lo=max(-2*b,2*(r-t)-1,2*(r-a)-1,2*(c+z-p),2*(r-q),2*(d-q)+1)
  hi=min(2*(r-b)-1,0,2*(c-q)+1)
  return max(0,hi-lo+1)
 if min(p,q,r)<0 or e not in range(4):return (0,0)
 return ((I(0,0,0),0) if e==0 else (I(0,1,0),II(0)) if e==1 else (I(1,0,1),II(1)) if e==2 else (I(1,1,1),0))
if __name__=='__main__':
 nmax=17;checks=0;positive=0
 for n in range(nmax+1):
  for i in range(n+1):
   for l in parts(i):
    if len(l)>3:continue
    for m in parts(n-i):
     if len(m)>3:continue
     C=prod(l,m)
     # all possible <=3 output shapes of excess 0..3, including zeros
     for e in range(4):
      for nu in parts(n+e):
       if len(nu)>3:continue
       A=slices(l,m,nu);B=slices(m,l,nu)
       assert sum(A)==C[nu],(l,m,nu,A,C[nu])
       assert A==B,(l,m,nu,A,B)
       checks+=1;positive+=bool(C[nu])
  print(n,checks,positive,flush=True)
