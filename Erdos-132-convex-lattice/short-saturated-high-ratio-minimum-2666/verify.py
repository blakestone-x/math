from fractions import Fraction as Q
D0=Q(7,6)
assert D0**2>Q(4,3) and D0<Q(5,4)
assert Q(17,10)**2<3
assert Q(1,4)*(Q(17,10)-Q(1,4))>Q(1,3)
assert Q(17,10)-1>Q(1,3)
assert Q(29,20)>D0 and 2*Q(29,20)/(D0+1)>1
assert 1-Q(1,4)/Q(17,10)+Q(1,3)>1
assert 1-Q(1,4)/2>0
assert -3+1+2*Q(1,4)**2<0
print("Exact strict high-ratio small-minimum, shared-support and monotonicity guards.")

states=corner=0
for k in range(3,36):
  for n in range(4*k-1,5*k+2):
   for J in range(n-(4*k-1)+1):
    e=n-4*k+1-J
    for g in (range(1,e+1) if e else (0,)):
     states+=1
     bound=2*n-5*k+1-2*J-g
     if bound>n:
      assert (n,J,g,e)==(5*k+1,0,1,k+2)
      assert e+1-5>=1 and e-2>=1
      assert bound-1==n
      corner+=1
assert corner==33
print(f"Exact population regression: {states} cases, {corner} sole-group borderline rows, each paid by the additional actual slot saving.")
