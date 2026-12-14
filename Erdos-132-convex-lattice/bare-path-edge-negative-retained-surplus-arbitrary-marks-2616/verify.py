"""Auxiliary exact arithmetic and finite incidence ledger for batch 2616.

The verifier does not assert geometric realizability of a profile and is
not a finite search over sites. It checks the case and debit totals used
by the analytic comparison, including the largest allowed omissions.
"""
from fractions import Fraction as F
from itertools import combinations, product

if not __debug__:
    raise RuntimeError("Enable assertions.")

assert F(7,4)**2 > 3
assert F(449,256)**2 > 3
assert (2+F(449,256))/4 == F(31,32)**2
assert F(1,4) < F(5,8)
assert F(1,10) == 1/(16*F(5,8))
assert F(633,1000)**2>F(2,5)
assert F(237,250)**2<F(9,10)
top=F(231,200)
assert top**2>F(4,3)
assert (top**2-F(367,1000))/(F(237,250)*top*(top+1))<F(21,50)
assert F(29,50)**2>F(1,3)
print("full-switch flank guard: exact rational margins")

A,B,P1,P2="A","B","P1","P2"
arm_labels=(A,B,P1,P2)
leg_labels=("WB","RA")
first={A,B};last={P1,P2}
paired=(first,last)
count=0;numeric=set();cases=0;two=0
for j in range(3):
 for i in range(1,j+2):
  for ell,b,k,sbreak in product(range(3),repeat=4):
   if i+ell+b+k+sbreak!=j+1:continue
   numeric.add((j,i,ell,b,k,sbreak))
   g=sbreak+1
   assert i<=3 and g<=3
   if g>1:assert i*(i-1)//2<=g-1
   for c in range(2*g,2*g+7):
    for a,s in ((7,0),(12,4)):
     assert (c-1+k)+(a+s+ell+b)+2*i+g-1 == a+c+s+j+i
    if k==2:
     assert g==1 and i==1 and j==2 and ell==0 and b==0
     if c==2:assert k==c-2+k
     else:assert (c-3)+1+k==c-2+k
   for drop_a,drop_l in product(combinations(arm_labels,k),combinations(leg_labels,ell)):
    da,dl=set(drop_a),set(drop_l)
    same=da in paired
    pin=(0,1) if same else (0,)
    count+=1
    if j==0:
     assert not da and not dl and i==1
     continue
    for actual in ("J","K") if j==1 else ("JK",):
     opts=[];debit={};incompatible=[]
     mark=lambda p: p not in dl
     def offer(t,*columns):
      opts.append(t);debit[t]=set(columns)
     def old_j():
      offer("BJ",*([B] if mark("RA") else []))
      offer("RJ",*(["R"] if mark("WB") else []))
      offer("WR",*(["W"] if mark("RA") else []),*(["R"] if mark("WB") else []))
      incompatible.append({"RJ","WR"})
     def old_k():
      offer("WK",*(["W"] if mark("RA") else []))
      offer("AK",*([A] if mark("WB") else []))
     if actual=="J":old_j()
     if actual=="K":old_k()
     if actual=="JK":
      offer("JK")
      if A in da:offer("AK",*([A] if mark("WB") else []))
      if B in da:offer("BJ",*([B] if mark("RA") else []))
     if P2 in da:offer("12",*([P2] if P1 not in da else []))
     if (actual=="J" and A in da or actual=="K" and B in da
            or actual=="JK" and da==first):
      offer("AB",A,B)
      incompatible.extend(({"AB","AK"},{"AB","BJ"}))
     for bits in product((0,1),repeat=len(opts)):
      chosen={t for t,f in zip(opts,bits) if f}
      if any(x<=chosen for x in incompatible):continue
      paid=set().union(*(debit[t] for t in chosen))
      for e in pin:
       upper=len(chosen)+e-int(same)-len(paid)
       if j==1:
        assert upper<=(1 if ell else 0)
        if upper==1:assert paid<=set(("W","R",A,B))
       else:
        special=((da,dl)==({A},{"WB"}) or (da,dl)==({B},{"RA"}))
        assert upper<=(2 if da==last or special else 1)
        if upper==2:
         assert "JK" in chosen and not paid
         assert (special and e==0) or (da==last and "12" in chosen and e==1)
         two+=1
       cases+=1
assert len(numeric)==21
print("incidence allocations:",len(numeric),"with explicit arm/leg labels:",count)
print("supported-tie/target debit cases:",cases,"two-overrun allocations:",two)

for t in range(5,51):
 b=1 if t%2 else 2
 a=3-b
 order=[*range(b,t+1,2),"A","G1","Ge",*range(a,t,2),"B","L1","Le"]
 Ce,Qe=("Ge","Le") if t%2 else ("Le","Ge")
 assert order[order.index(1)-1]==Qe and order[order.index(2)-1]==Ce
 for u in range(3,t-1):
  for d in (-1,1):
   if 1<=u+3*d<=t:assert 3<=u+d<=t-2
print("parity arm and interior-flank words:",46)
