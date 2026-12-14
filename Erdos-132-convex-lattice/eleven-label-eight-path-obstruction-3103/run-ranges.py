"""Run C++20 P8 search in checkpointed root ranges. Use a clean directory to replay."""
import concurrent.futures, hashlib, json, os, pathlib, subprocess, tempfile
path=pathlib.Path(__file__).resolve().parent
src=path/"opt.cpp"
sha="6d9842e3ef9591763aa5fec495a572cd1261ed9ac9018c5b74faeff240266423"
assert hashlib.sha256(src.read_bytes()).hexdigest()==sha
exe=path/"pilot"
subprocess.run(["g++","-std=c++20","-O3","-Wall","-Wextra","-fsanitize=signed-integer-overflow","-fno-sanitize-recover=all",str(src),"-o",str(exe)],check=True)
def check(line,lo,hi):
    z=line.split()
    assert z[0]=="range" and int(z[1])==lo and int(z[2])==hi
    assert z[3::2]==["step","words","kept","roots","examined","depth","open","splits","algebra","population","path","prefix"]
    step,words,kept,roots,n,d,o,b,a,p,c,f=map(int,z[4::2])
    assert (step,words,kept,roots,n,o)==(1,41990,11873,292600,hi-lo,0)
    assert min(b,d,a,p,c,f)>=0 and d<=100 and a+p+c+f==n+b
    return (n,d,o,b,a,p,c,f)
def shard(pair):
    lo,hi=pair
    target=path/f'part-{lo:06d}-{hi:06d}.txt'
    if target.exists():return check(target.read_text(),lo,hi)
    proc=subprocess.run([str(exe),str(lo),str(hi)],capture_output=True,text=True)
    if proc.returncode:
        (path/f"error-{lo:06d}.txt").write_text(proc.stdout+proc.stderr)
        raise RuntimeError(f"Range {lo}-{hi} exited {proc.returncode}")
    r=check(proc.stdout,lo,hi)
    with tempfile.NamedTemporaryFile("w",dir=path,delete=False) as out:
        out.write(proc.stdout)
        out.flush(); os.fsync(out.fileno())
        tmp=out.name
    os.replace(tmp,target)
    print(f"{lo} to {hi}: {r[3]} splits; depth {r[1]}",flush=True)
    return r
ranges=[(i,min(292600,i+3000)) for i in range(0,292600,3000)]
assert ranges[0][0]==0 and ranges[-1][1]==292600
assert all(b==c for (_,b),(c,_) in zip(ranges,ranges[1:]))
with concurrent.futures.ThreadPoolExecutor(max_workers=3) as ex:
    data=list(ex.map(shard,ranges))
n,d,o,b,a,p,c,f=[(max if i==1 else sum)(r[i] for r in data) for i in range(8)]
assert n==292600 and o==0 and n+b==a+p+c+f
out=f"range 0 292600 step 1 words 41990 kept 11873 roots 292600 examined {n} depth {d} open {o} splits {b} algebra {a} population {p} path {c} prefix {f}\n"
(path/"combined.txt").write_text(out)
print(out,end="")
