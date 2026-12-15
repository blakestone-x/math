"""Optional recovery after the original q-tenth driver is no longer live. Run under the same run.lock, never concurrently."""
from concurrent.futures import ThreadPoolExecutor
from pathlib import Path
import hashlib,os,subprocess,tempfile
p=Path(__file__).resolve().parent
src=p/'verify.cpp'
assert hashlib.sha256(src.read_bytes()).hexdigest()=='d52b3a683be9687dede0b56abd6d0a1a58f027f68b7dd71eb22abead16e152e4'
N=42510; cuts=[(a,min(a+500,N)) for a in range(0,N,500)]
exe=p/'pilot-mixed-single'
subprocess.run(['g++','-std=c++20','-O3','-Wall','-Wextra','-fsanitize=signed-integer-overflow','-fno-sanitize-recover=all',str(src),'-o',str(exe)],check=True)
def read(s,a,b):
    z=s.split()
    assert z[0]=='range' and z[1:3]==[str(a),str(b)]
    assert z[3::2]==['step','words','kept','roots','examined','depth','open','splits','algebra','population','unused','prefix']
    step,words,kept,roots,n,d,o,spl,alg,pop,z0,pre=map(int,z[4::2])
    assert (step,words,kept,roots,n,o,z0)==(1,41990,2156,N,b-a,0,0)
    assert min(d,spl,alg,pop,pre)>=0 and d<=100 and alg+pop+z0+pre==n+spl
    return (n,d,o,spl,alg,pop,z0,pre)
def pack(a,b,e):
    n,d,o,spl,alg,pop,z0,pre=e
    s=f'range {a} {b} step 1 words 41990 kept 2156 roots {N} examined {n} depth {d} open {o} splits {spl} algebra {alg} population {pop} unused {z0} prefix {pre}\n'
    assert read(s,a,b)==e
    return s
def combine(es):
    return tuple((max if j==1 else sum)(e[j] for e in es) for j in range(8))
def write(dest,s):
    fd,tmp=tempfile.mkstemp(dir=p)
    with os.fdopen(fd,'w') as h:
        h.write(s);h.flush();os.fsync(h.fileno())
    os.replace(tmp,dest)
def part(k,a,b): return p/f'{k}-{a:06d}-{b:06d}.txt'
def micro(q):
    a,b=q; f=part('micro',a,b)
    if f.exists():return read(f.read_text(),a,b)
    rr=subprocess.run([str(exe),str(a),str(b)],capture_output=True,text=True)
    if rr.returncode:
        write(part('FAIL-micro',a,b),rr.stdout+rr.stderr)
        raise RuntimeError(q)
    e=read(rr.stdout,a,b)
    write(f,rr.stdout)
    print(f'micro [{a},{b}) {e[3]} splits, d{e[1]}',flush=True)
    return e
missing=[(a,b) for a,b in cuts if not part('part',a,b).exists()]
print(f'{len(cuts)-len(missing)}/{len(cuts)} parent atomic ranges already complete',flush=True)
# Launch later shards first to avoid blocking all short ranges behind a hot early shard.
def subs(a,b):
    out=[]
    for x in range(a,b,25):
        y=min(x+25,b)
        if part('micro',x,y).exists():out.append((x,y))
        else:out.extend((z,z+1) for z in range(x,y))
    return out
subranges=[ab for a,b in reversed(missing) for ab in subs(a,b)]
with ThreadPoolExecutor(max_workers=3) as ex:
    for _ in ex.map(micro,subranges):pass
for a,b in missing:
    e=combine([read(part('micro',x,y).read_text(),x,y) for x,y in subs(a,b)])
    write(part('part',a,b),pack(a,b,e))
es=[read(part('part',a,b).read_text(),a,b) for a,b in cuts]
out=pack(0,N,combine(es))
write(p/'combined.txt',out)
print(out,end='')
