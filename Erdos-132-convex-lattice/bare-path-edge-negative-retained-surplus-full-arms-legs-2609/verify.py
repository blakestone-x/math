"""Exact arithmetic and finite word diagnostics only; proof in theorem.md."""
from fractions import Fraction as F

if not __debug__:
    raise RuntimeError("Enable assertions.")

assert F(193,1000)**2 > F(1,27)
assert F(193,1100) < F(22,125)
assert 1+2*F(22,125)==2*F(169,250)
assert F(169,250)**2 < F(1,2)
assert F(5,8) > F(25,32)**2
assert F(1,2)/F(25,32)==F(16,25)
assert F(8,25)+F(22,125)==F(62,125) < F(1,2)
assert F(433,500)**2 < F(3,4)
assert F(47,50)**2 < 1-F(8,25)**2
assert F(433,500)*F(47,50)-F(4,25)==F(16351,25000) > F(79,121)
assert (1+F(79,121))/2 == F(10,11)**2
assert F(1,2)/F(10,11)==F(11,20)
assert F(19,20)**2 < 1-F(11,40)**2
assert (2*F(11,20)**2+F(193,1000))/F(19,10)==F(21,50)
assert F(29,50)**2 > F(1,3)
assert F(8,27) < F(1,2)
print("rational reciprocal and cross-leg guards passed")

profiles=[]
for j in range(3):
    for i in range(1, j+2):
        for b in range(j+2-i):
            g=1+j+1-i-b
            assert g>=1
            if g>1:
                assert i<=2
                assert i*(i-1)//2 <= g-1
            for c in range(2*g,2*g+8):
                s1=c-2*g
                strip=2*(g-1)+(s1+1 if s1 else 0)
                assert strip<=c-1
                a,s=9,3
                n_ret=a+c+s+j+i
                assert (c-1)+(a+s+b)+2*i+(g-1)==n_ret
            profiles.append((j,i,b,g))
assert len(profiles)==10 and max(g for j,i,b,g in profiles)==3
print("negative surplus decision profiles:",len(profiles),"maximum staircase components:",3)

for t in range(5,101):
    b=1 if t%2 else 2
    a=3-b
    ordered=([*range(b,t+1,2),"A","G1","Ge"]
           + [*range(a,t,2),"B","L1","Le"])
    Ce,Qe=("Ge","Le") if b==1 else ("Le","Ge")
    assert ordered[ordered.index(1)-1]==Qe
    assert ordered[ordered.index(2)-1]==Ce
    assert [ordered[(ordered.index(3)+d)%len(ordered)] for d in (-1,1)]==[1,5]
    sources=[a,b,t,t-1,"A","B"]
    assert len(set(sources))==6 and not(set(sources)&set(range(3,t-1)))
    for u in range(3,t-1):
        for d in (-1,1):
            if 1 <= u+3*d <= t:
                assert 3 <= u+d <= t-2
print("parity words, distinct columns and interior flank indices:",96)
