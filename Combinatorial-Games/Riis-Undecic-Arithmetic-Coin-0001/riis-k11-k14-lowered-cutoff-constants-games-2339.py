from fractions import Fraction as F
cases=[(11,180,"1.184275","1.167",".8444","6.427",600,F("1.184275")-1),(12,160,"1.172949","1.16",".852552","6.783",650,F("1.172949")-1),(13,180,"1.163118","1.152",".859758","7.131",700,F("1.163118")+1-F("2.12")),(14,200,"1.154492","1.146",".866182","7.474",800,F(1))]
for k,s0,bb,cc,qq,EE,T,gap in cases:
 b,c,q,E=map(F,(bb,cc,qq,EE));Dr=E-1
 for s in (s0,s0+1):
  assert (1-c/b)*b**((s+k)//2)>s
  assert T*s*s/b**s<gap
  assert F(k-1,k)*s-k-Dr-E+b+F(1,k)>1
  assert 4*s*q**(s//2)+20*s*s*q**s<1
 print("PASS lower cutoff",k,s0)

