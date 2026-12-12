"""Re-evaluate the exact connection in verify.py at a distinct radial point."""
from pathlib import Path
p=Path(__file__).with_name("verify.py")
s=p.read_text()
changes=[
 ("z=F(2,3)","z=F(3,5)"),("z=F(1,3)","z=F(2,5)"),
 ("cbrt3=I('1.44224957030740838232163831','1.44224957030740838232163832')",
  "cbrt3=I('1.35720880829745328575904473','1.35720880829745328575904474')"),
 ("cbrt3.l**3<3<cbrt3.h**3","cbrt3.l**3<F(5,2)<cbrt3.h**3"),
 ("A=(a*q+b*p/2)/den","A=(a*q+b*p*2/3)/den"),
 ("B=((-u*b/2-a*v)/den)*cbrt3","B=((-u*b*2/3-a*v)/den)*cbrt3"),
]
for a,b in changes:
    assert s.count(a)==1,a
    s=s.replace(a,b)
exec(compile(s,str(p),"exec"),{"__name__":"__main__"})
