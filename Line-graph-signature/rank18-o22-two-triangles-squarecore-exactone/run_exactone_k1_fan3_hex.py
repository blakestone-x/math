from hashlib import sha256
from pathlib import Path
import resource
import subprocess
import sys
assert __debug__ and len(sys.argv)==5,"usage: runner cores fan3-discovery-final.txt fresh-outdir executable"
core,source,out,exe=map(lambda p:Path(p).resolve(),sys.argv[1:])
def digest(b):return sha256(b).hexdigest()
assert digest(core.read_bytes())=="75a40de735394ec669ea31e7745a42e6ae37d2418072747e85c92b5de3115084"
raw=source.read_bytes()
assert digest(raw)=="d76e94bb41f4a3c577f2865321b37e76d0b4c47c12014837593e76bd16eccd62"
rows=[l for l in raw.splitlines(keepends=True) if l.startswith(b"row ")]
data=b"".join(rows)
assert len(rows)==55 and digest(data)=="c0860331e7b2bffc0eeea15b472e4009089f3b9ae0fd3722c76fdae6ee1c20dd"
r=[tuple(map(int,l.split()[1:])) for l in rows]
assert all(a[4]==1 and a[5]==1 and a[6]==11011 and 0<a[7]<=435 for a in r)
assert sum(a[7] for a in r)==6731
out.mkdir(parents=True,exist_ok=True);assert not any(out.iterdir()) and exe.is_file()
pre=out/"fan3-prehex.txt"
with pre.open("xb") as f:f.write(data)

def limits():
    resource.setrlimit(resource.RLIMIT_AS,(184320*1024,184320*1024))
    resource.setrlimit(resource.RLIMIT_CPU,(40,40))
p=subprocess.run([str(exe),"0",str(core),str(pre)],stdout=subprocess.PIPE,timeout=50,check=True,preexec_fn=limits)
lines=p.stdout.decode().splitlines()
assert len(lines)==60
old=pure=direct=active=maxdirect=0
for a,l in zip(r,lines[:55]):
    y=l.split()
    assert y[0]=="row" and len(y)==11
    x=tuple(map(int,y[1:-1]))
    assert x[:6]==(a[0],a[1],a[2],a[3],a[6],a[7]) and min(x[6:])>=0 and sum(x[6:])==a[7]
    old+=x[6];pure+=x[7];direct+=x[8];active+=x[8]>0;maxdirect=max(maxdirect,x[8])
assert (old,pure,direct,active,maxdirect)==(5328,76,1327,52,42) and old+pure+direct==6731
assert digest(p.stdout)=="3da7a8dd05264fac64122a4f1a30689f833a82b83ef93a2cdc0404d86f4a82da"
assert lines[55]==f"geometry 1 centers 55 post-pentagon 6731 old {old} pure {pure} direct {direct}"
assert lines[56]=="geometry 2 centers 0 post-pentagon 0 old 0 pure 0 direct 0"
assert lines[57]=="block 0 fan3 ordinals 0 55 rows 55 active 55 zero 0 geometry expansions 0 witnesses 0"
assert lines[58]==f"post-square 605605 post-pentagon 6731 old-hex {old} pure-hex {pure} direct obligations {direct} active direct {active} max direct {maxdirect}"
with (out/"fan3-hex-receipt-final.txt").open("xb") as f:f.write(p.stdout)
print("types 55 actual expansions 0 post-square 605605 post-pentagon 6731")
print("old-hex",old,"pure-hex",pure,"direct obligations",direct,"direct active",active,"maximum-direct/type",maxdirect)
print("receipt sha256",digest(p.stdout))
print(lines[59])
print("outside scope other one-center types 116161, no witnesses or literal expansions")
