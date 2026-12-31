from fractions import Fraction as F
from collections import Counter
ZC=[(F(2,5),F(21,10)),(F(1,2),F(1)),(F(3,5),F(1,2)),(F(7,10),F(1,5)),(F(4,5),F(1,12)),(F(9,10),F(1,60))]
# strict rational comparisons only; 333/106<pi is classical
PI=F(333,106);CAP=F(23,2)
def prune(lo,hi):
 xl,yl=lo;xh,yh=hi
 if xl>yh:return 1
 xh=min(xh,yh);yl=max(yl,xl)
 b=CAP-(xl+yl-2)
 if b<=0:return 2
 W=2-1/xh-1/yh
 if W<=0:return 2
 L=PI;U=b*W/2
 if L>U:return 3
 for z,C in ZC:
  c=C/xl
  a=2-b*c
  rhs=b*(z*W-c*PI)
  if a>0:U=min(U,rhs/a)
  elif a<0:L=max(L,rhs/a)
  elif rhs<0:return 4
  if L>U:return 4
 return 0
def run(cap=1000000):
 lo=(F(1),F(1));hi=(F(27,2),F(27,2));st=[(lo,hi,0)];n=0;cnt=Counter();depth=0
 while st:
  l,h,d=st.pop();n+=1;depth=max(depth,d)
  v=prune(l,h)
  if v:cnt[v]+=1;continue
  if n>=cap or d>=80:raise RuntimeError(("UNRESOLVED",n,l,h,d,cnt))
  j=max(range(2),key=lambda i:(h[i]-l[i])/(1+l[i]));mid=(l[j]+h[j])/2
  l2=list(l);h1=list(h);l2[j]=h1[j]=mid
  st.append((tuple(l2),h,d+1));st.append((l,tuple(h1),d+1))
 leaves=sum(cnt.values());assert n==2*leaves-1
 print({'nodes':n,'leaves':leaves,'depth':depth,'counts':dict(cnt),'status':'PASS'})
if __name__=="__main__":run()

