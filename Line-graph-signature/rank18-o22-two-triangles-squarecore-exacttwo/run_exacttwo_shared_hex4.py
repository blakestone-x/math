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
wanted = (0, 16, 32, 48)
expected = {
    0: "da03ad245eb9c887166a28296bde850f6b4e51b7fd7a0be7fa31c7cdbaf5fd30",
    16: "9f474aefe915a50385fa0cef9ce923601c77d85450825a94c214b2456a7da165",
    32: "82eb46aa06169573107fd716fedade1ed5f05b0ef223c12a7beb8ec900de5bc7",
    48: "63c5b761cf8d3569e570b5b349b9eb09c67793fa9aa7af828d14245b8e574691",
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
    if not z or z[0] != "shared64":
        continue
    j, a, e, size, active, square, post = map(int, z[1:-1])
    if j not in wanted:
        continue
    assert j not in budgets and (a, e) == (j*len(shared)//64, (j+1)*len(shared)//64)
    f = shared[a:e]
    assert (size, active, square, post) == (len(f), sum(x[3] != 0 for x in f),
                                             sum(x[2] for x in f), sum(x[3] for x in f))
    data = b"".join(x[0] for x in f)
    assert sha(data) == z[-1] and post <= 702169
    budgets[j] = (a, e, size, active, square, post, f, data)
assert sorted(budgets) == list(wanted)
assert all(budgets[a][1] <= budgets[b][0] for a,b in zip(wanted,wanted[1:]))
out.mkdir(parents=True,exist_ok=True)
assert not any(out.iterdir()), "choose an unused empty output directory"

def limits():
    resource.setrlimit(resource.RLIMIT_AS, (153600*1024,153600*1024))
    resource.setrlimit(resource.RLIMIT_CPU, (30,30))

finals = []
all_eligible=[0]*5
all_marked=[[0]*3 for _ in range(5)]
print("block first stop rows active post-square post-pentagon old-hex pure-hex direct active-direct max-direct receipt-sha256")
for j in wanted:
    a,e,size,act,sq,post,fixture,prior = budgets[j]
    pre = out/f"shared64-{j}-prehex.txt"
    with pre.open("xb") as f:
        f.write(prior)
    result = subprocess.run([str(exe),str(j),str(cores),str(pre)], check=True,
                            stdout=subprocess.PIPE, timeout=40, preexec_fn=limits)
    data = result.stdout
    assert sha(data)==expected[j]
    lines = data.decode().splitlines()
    assert len(lines) == size+11
    row_sums = [0,0,0]; direct_active = 0; max_direct=0
    for old, new in zip(fixture, lines[:size]):
        x = list(map(int,new.split()[1:-1]))
        idx,order,gid,centers,q,overlap,square,pe = map(int,old[0].split()[1:])
        assert x[:6] == [idx,order,gid,centers,square,pe] and sum(x[6:9]) == pe
        for k in range(3):
            row_sums[k] += x[6+k]
        direct_active += x[8] != 0
        max_direct = max(max_direct,x[8])
    assert lines[-3] == f"block {j} shared ordinals {a} {e} rows {size} active {act} zero {size-act} geometry expansions 0 witnesses 0"
    old,pure,direct = row_sums
    assert sum(row_sums)==post
    assert lines[-2] == (f"post-square {sq} post-pentagon {post} old-hex {old} pure-hex {pure} direct obligations {direct}"
                          f" active direct {direct_active} max direct {max_direct}")
    can=[0]*5; marks=[[0]*3 for _ in range(5)]
    for k,line in enumerate(lines[size:size+3],2):
        p=line.split()
        assert p[:3]==["eligible","theta","spokes"] and int(p[3])==k and p[4]=="types"
        can[k]=int(p[5])
        all_eligible[k]+=can[k]
    assert sum(can)==size
    for k,line in enumerate(lines[size+3:size+8]):
        p=line.split()
        assert p[:3]==["marked","theta","spokes"] and int(p[3])==k
        assert p[4::2]==["direct","old","pure"]
        marks[k]=list(map(int,p[5::2]))
        for t,v in enumerate(marks[k]):
            all_marked[k][t]+=v
    assert tuple(map(sum,zip(*marks)))==(direct,old,pure)
    with (out/f"shared64-{j}-hex-final.txt").open("xb") as f:
        f.write(data)
    given = (size,act,sq,post,old,pure,direct,direct_active)
    print(j,a,e,*given,max_direct,sha(data))
    finals.append(given)
total = tuple(map(sum,zip(*finals)))
assert total == (2539,2242,7624617,1849609,1499842,93555,256212,1910)
assert all_eligible == [0,0,166,1141,1232]
assert all_marked == [[18064,150990,20359],[82289,582458,39645],[106125,579618,26685],
                      [45373,174538,6584],[4361,12238,282]]
print("covered",*total)
print("outside these shards, disjoint already counted separately",len(disjoint),50602162)
print("not hex-counted shared",len(shared)-total[0],32094242-total[3])
for k in range(2,5):
    print("total eligible theta spokes",k,"types",all_eligible[k])
for k in range(5):
    print("total marked theta spokes",k,"direct old pure",*all_marked[k])
print("no witnesses; no expanded graph generated")
