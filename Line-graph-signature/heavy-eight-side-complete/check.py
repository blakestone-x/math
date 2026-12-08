from pathlib import Path
import re,resource,runpy,subprocess
here=Path(__file__).resolve().parent
old=here.parent/'rank20-heavy-eight-side'
model=runpy.run_path(str(old/'run_heavy8.py'))
roots=model['roots'](old/'seed8.txt')
assert len(roots)==68
def limits():
    resource.setrlimit(resource.RLIMIT_AS,(180*2**20,180*2**20))
    resource.setrlimit(resource.RLIMIT_CPU,(40,40))
    resource.setrlimit(resource.RLIMIT_CORE,(0,0))
binary=here/'verify'
assert binary.is_file()
lines=[]
for j in range(17):
    rows=roots[4*j:4*(j+1)]
    p=subprocess.run([str(binary),str(j)],input=b''.join(r[1] for r in rows),capture_output=True,timeout=42,preexec_fn=limits)
    assert p.returncode==0 and not p.stderr
    replay=p.stdout.decode('ascii').splitlines()
    rr=[r for r in replay if r.startswith('root ')]
    assert len(rr)==8
    for (meta,_),pair in zip(rows,zip(rr[::2],rr[1::2]),strict=True):
        for k,r in enumerate(pair):
            m=re.fullmatch(r'root (\d+) seed (\d+) deletion (\d+) marks (\d+) masks (\d+) pass (\d+) fail 0 min (\d+) full-DSU (\d+) sample-perfect (\d+) fold [0-9a-f]{16}',r)
            assert m
            w=int(m[4])
            assert tuple(map(int,m.groups()[:3]))==meta and w==10+k
            n=11 if k==0 else 1
            assert int(m[5])==int(m[6])==int(m[8])==n and int(m[7])>=1 and int(m[9])==(3 if k==0 else 1)
    r=replay[-1]
    assert re.fullmatch(rf'block {j} roots 4 masks 48 s10 pass 44 fail 0 s11 pass 4 fail 0 full-DSU 48 sample-perfect 16 fold [0-9a-f]{{16}}',r)
    lines.append(r)
assert '\n'.join(lines)+'\n'==(here/'summary.txt').read_text()
print('68 roots; 748 exact-ten and 68 exact-eleven profiles; 816 DSU audits and 272 extra endpoint checks.')
