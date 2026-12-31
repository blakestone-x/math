from fractions import Fraction as F
from math import factorial
from collections import Counter
ZC=[(F(2,5),F(21,10)),(F(1,2),F(1)),(F(3,5),F(1,2)),(F(7,10),F(1,5)),(F(4,5),F(1,12)),(F(9,10),F(1,60))]
def sinup(t):return sum((-1)**k*t**(2*k+1)/factorial(2*k+1) for k in range(5))
def elo(t):return t**3/24+t**5/240+17*t**7/40320+31*t**9/725760
def check(z,C):
 def good(u,e):
  c=C*e
  if u<=z+c:return True
  return (u-z-c)**2<=4*z*c
 assert good(F(1),F(1,3))
 st=[(z,F(2),0)];n=leaves=depth=0
 while st:
  lo,hi,d=st.pop();n+=1;depth=max(d,depth)
  mid=(lo+hi)/2
  u=min(F(1),sinup(mid)+(hi-lo)/2);e=elo(lo)
  if good(u,e):leaves+=1;continue
  if d>=25:raise RuntimeError((z,C,lo,hi,u,e))
  st.extend([(lo,mid,d+1),(mid,hi,d+1)])
 assert n==2*leaves-1
 return {'z':str(z),'C':str(C),'nodes':n,'leaves':leaves,'depth':depth,'status':'PASS'}
if __name__=='__main__':
 import json
 out=[check(*q) for q in ZC]
 print(json.dumps(out,separators=(',',':')))

