import hashlib
from pathlib import Path
import resource
import subprocess
import sys

assert __debug__ and len(sys.argv) == 6, "usage: runner cores exacttwo-count-final.txt exacttwo-block-bounds-final.txt fresh-outdir executable"
cores, manifest, blocks, out, exe = map(lambda p: Path(p).resolve(), sys.argv[1:])
sha = lambda b: hashlib.sha256(b).hexdigest()
assert sha(cores.read_bytes()) == "75a40de735394ec669ea31e7745a42e6ae37d2418072747e85c92b5de3115084"
m = manifest.read_bytes()
assert sha(m) == "12406375345515f6210c99e456839c01a25f9fd44cebd920e6c8c9c7c90676ca"
b = blocks.read_bytes()
assert sha(b) == "35ad683b34bb36a68f70ad6357353b37cad2192ed20265355b6a2e1cbd7bfa4b"
wanted = (0, 32, 64, 96)
expected = {
    0: "e257ce25bdb92307b2d8c71fe7843a2e08b480772acde52edf1ffd75729536a0",
    32: "ae9f338029c95c64c3d7afa2043c22eaf194296f5b496e27cf3f9a6a965ecd57",
    64: "11107f9422b28e6c82bf3e8d520de932b63ef4caf0539f39c8cc1a385ee0e778",
    96: "29aa539831f1440f8c6100e522b53c975321181e42730e5358d6adeababa089f",
}
rows = [line for line in m.splitlines(keepends=True) if line.startswith(b"row ")]
assert len(rows) == 192209
disjoint = []; shared = []
for i, line in enumerate(rows):
    idx, ord, core, centers, q, overlap, square, post = map(int, line.split()[1:])
    assert idx == i and q == 2 and 0 <= post <= square <= 3003
    assert (overlap == 0 and square <= 1716) or (overlap == 2 and square == 3003)
    (disjoint if overlap == 0 else shared).append((line, idx, square, post))
assert len(disjoint) == 151578 and len(shared) == 40631
assert sum(x[3] for x in disjoint) == 50602162 and sum(x[3] for x in shared) == 32094242
budgets = {}
for line in b.decode().splitlines():
    z = line.split()
    if not z or z[0] != "disjoint128":
        continue
    j, a, e, size, active, square, post = map(int, z[1:-1])
    if j not in wanted:
        continue
    assert j not in budgets and (a, e) == (j*len(disjoint)//128, (j+1)*len(disjoint)//128)
    f = disjoint[a:e]
    assert (size, active, square, post) == (len(f), sum(x[3] != 0 for x in f),
                                             sum(x[2] for x in f), sum(x[3] for x in f))
    data = b"".join(x[0] for x in f)
    assert sha(data) == z[-1] and post <= 560606
    budgets[j] = (a, e, size, active, square, post, f, data)
assert sorted(budgets) == list(wanted)
assert all(budgets[a][1] <= budgets[b][0] for a,b in zip(wanted,wanted[1:]))
out.mkdir(parents=True,exist_ok=True)
assert not any(out.iterdir()), "choose an unused empty output directory"

def limits():
    resource.setrlimit(resource.RLIMIT_AS, (153600*1024,153600*1024))
    resource.setrlimit(resource.RLIMIT_CPU, (30,30))

finals = []
print("block first stop rows active post-square post-pentagon old-hex pure-hex direct active-direct max-direct receipt-sha256")
for j in wanted:
    a,e,size,act,sq,post,fixture,prior = budgets[j]
    pre = out/f"disjoint128-{j}-prehex.txt"
    with pre.open("xb") as f:
        f.write(prior)
    result = subprocess.run([str(exe),str(j),str(cores),str(pre)], check=True,
                            stdout=subprocess.PIPE, timeout=40, preexec_fn=limits)
    data = result.stdout
    assert sha(data)==expected[j]
    lines = data.decode().splitlines()
    assert len(lines) == size+3
    row_sums = [0,0,0]; direct_active = 0; max_direct=0
    for old, new in zip(fixture, lines[:size]):
        x = list(map(int,new.split()[1:-1]))
        idx,order,gid,centers,q,overlap,square,pe = map(int,old[0].split()[1:])
        assert x[:6] == [idx,order,gid,centers,square,pe] and sum(x[6:9]) == pe
        for k in range(3):
            row_sums[k] += x[6+k]
        direct_active += x[8] != 0
        max_direct = max(max_direct,x[8])
    assert lines[-3] == f"block {j} disjoint ordinals {a} {e} rows {size} active {act} zero {size-act} geometry expansions 0 witnesses 0"
    old,pure,direct = row_sums
    assert sum(row_sums)==post
    assert lines[-2] == (f"post-square {sq} post-pentagon {post} old-hex {old} pure-hex {pure} direct obligations {direct}"
                          f" active direct {direct_active} max direct {max_direct}")
    with (out/f"disjoint128-{j}-hex-final.txt").open("xb") as f:
        f.write(data)
    given = (size,act,sq,post,old,pure,direct,direct_active)
    print(j,a,e,*given,max_direct,sha(data))
    finals.append(given)
total = tuple(map(sum,zip(*finals)))
assert total == (4736,4020,4511398,1254077,793057,87163,373857,3480)
print("covered",*total)
print("not hex-counted disjoint",len(disjoint)-total[0],50602162-total[3])
print("not hex-counted shared",len(shared),32094242)
print("no witnesses; no expanded graph generated")
