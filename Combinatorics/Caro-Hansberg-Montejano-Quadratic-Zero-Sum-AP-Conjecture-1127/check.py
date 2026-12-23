from math import gcd
cases=tests=0
for r in range(1,9):
 for s in range(1,9):
  for j in range(1,41):
   k=(r+s)*j
   a=k+1
   l=s*j
   t=max(r,s)
   A=l-t
   S=s+(r+s)*t
   if A<S: continue
   assert a*s-(r+s)*A==S
   H=A//S
   n=(r*a+S)*H
   assert H>0 and S*H<=A
   assert (n//a)*S-r*(n%a)==0
   # Count negatives via the full residue orbit minus the final omitted point.
   for step in range(a):
    g=gcd(a,step)
    for start in range(a):
     coset=start%g
     count=max(0,(A-1-coset)//g+1)*g
     omitted=(start+k*step)%a
     count-=omitted<A
     assert count!=l,(r,s,k,start,step)
     tests+=1
   cases+=1
print(f"PASS: {cases} parameter triples; {tests} exact AP residue tests.")
