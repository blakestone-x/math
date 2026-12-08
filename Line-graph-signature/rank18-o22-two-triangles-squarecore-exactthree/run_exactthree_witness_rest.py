import hashlib
from pathlib import Path
import re
import resource
import subprocess
import sys

assert __debug__
assert len(sys.argv) == 7, "usage: runner cores full_hex_manifest block_bounds frozen_four_dir output_dir executable"
cores, manifest, bounds, fourdir, outdir, exe = map(lambda s: Path(s).resolve(), sys.argv[1:])
ROW, BLOCKS = 57448, 32
PREVIOUS = {
    0: "92dd294ce27dcb71acf6c0b664eec0ecf182b039093ba702475fb8eeace99d6c",
    8: "b82e73c60f7a402ec393ad0a2d47c0e0c686de274ce96f38ca666de6a0f5fbcc",
    16: "ee06571cbaa63167a34d026504f2346717d3adc038d166d077e25d0c44a8b66c",
    24: "cf3732a2657f004c51c6c03be5c77bf76114c348a70d2ec82b68eedf3570b7fe",
}
BLOCK_PATTERN = re.compile(r"block (\d+) ordinals (\d+) (\d+) rows (\d+) zero rows (\d+) actual expansions (\d+)")
COUNT_PATTERN = re.compile(r"post-square (\d+) post-pentagon (\d+) literal geometric masks (\d+) old-hex (\d+) pure-hex (\d+) direct (\d+) direct active (\d+)")
RESULT_PATTERN = re.compile(r"witnessed (\d+) DSU (\d+) greedy trials (\d+) greedy steps (\d+) fallback (\d+) exact nodes (\d+) witness digest ([0-9a-f]+)")
FOLD_PATTERN = re.compile(r"literal raw (\d+) DP calls (\d+) row digest ([0-9a-f]+) verdict digest ([0-9a-f]+)")
AUDIT_PATTERN = re.compile(r"literal type (\d+) active index (\d+) raw (\d+)")


def sha(b):
    return hashlib.sha256(b).hexdigest()


assert sha(cores.read_bytes()) == "75a40de735394ec669ea31e7745a42e6ae37d2418072747e85c92b5de3115084"
m = manifest.read_bytes()
assert sha(m) == "5f5f90703a63b6fb7955d53e4c4f6ee5e2cb0cd69e0729dcb56a55f52929c270"
bb = bounds.read_bytes()
assert sha(bb) == "9f7865c227b82a7b3ad06bb495a1e4d10bc46805a30db8c1a22d3fd4ce255cc9"
assert exe.is_file() and fourdir.is_dir() and fourdir != outdir
outdir.mkdir(parents=True, exist_ok=True)
assert not any(outdir.iterdir()), "choose an empty output directory: no overwriting block receipts"

row_bytes = [z for z in m.splitlines(keepends=True) if z.startswith(b"row ")]
assert len(row_bytes) == ROW
rows = []
for idx, text in enumerate(row_bytes):
    a = tuple(int(z) for z in text.split()[1:-1])
    assert len(a) == 10 and a[0] == idx and a[4] == 3
    assert 0 <= a[6] <= a[5] <= 462 and a[6] == sum(a[7:10])
    rows.append(a)

budget = {}
visited = 0
for text in bb.decode().splitlines():
    a = text.split()
    if not a[0].isdigit():
        continue
    j, first, end, size, active, pe, old, pure, direct_active, direct = map(int, a[:-1])
    assert j == len(budget) and j not in budget and 0 <= j < BLOCKS
    assert first == visited == j*ROW//BLOCKS and end == (j+1)*ROW//BLOCKS and size == end-first
    assert sha(b"".join(row_bytes[first:end])) == a[-1]
    selected = rows[first:end]
    symbolic = sum(r[5] for r in selected)
    live = [r[0] for r in selected if r[6]]
    assert (active, pe, old, pure, direct_active, direct) == (
        len(live), sum(r[6] for r in selected), sum(r[7] for r in selected),
        sum(r[8] for r in selected), sum(bool(r[9]) for r in selected), sum(r[9] for r in selected),
    )
    assert 0 < active <= 1480 and pe <= 147534 and direct <= 51473
    budget[j] = (first,end,size,active,pe,old,pure,direct_active,direct,symbolic,live)
    visited = end
assert len(budget) == BLOCKS and visited == ROW


def receipt(j, data):
    f, e, size, active, pe, old, pure, da, direct, symbolic, live = budget[j]
    a = data.decode().splitlines()
    assert len(a) == 6
    for jlocal in range(2):
        ints = tuple(map(int, AUDIT_PATTERN.fullmatch(a[jlocal]).groups()))
        i = jlocal * active // 2
        assert ints == (live[i], i, 54264)
    block, first, end, n, z, expanded = map(int, BLOCK_PATTERN.fullmatch(a[2]).groups())
    assert (block, first, end, n, z, expanded) == (j, f, e, size, size-active, active)
    assert tuple(map(int, COUNT_PATTERN.fullmatch(a[3]).groups())) == (symbolic, pe, pe, old, pure, direct, da)
    res = RESULT_PATTERN.fullmatch(a[4]).groups()
    checked, dsu, tries, steps, fallback, nodes = map(int, res[:6])
    assert checked == direct and dsu >= da and tries >= checked and steps >= 8*checked
    assert nodes <= 2_000_000 and (bool(fallback)==bool(nodes))
    rr = FOLD_PATTERN.fullmatch(a[5]).groups()
    raw, dp = map(int, rr[:2])
    assert raw == 108528 and dp <= 4_000_000
    return (n, expanded, symbolic, pe, old, pure, direct, dsu, tries, steps, fallback, nodes, raw), res[-1], rr[-1], sha(data)


receipts = {}
for j, digest in PREVIOUS.items():
    path = fourdir / f"exactthree-witness-block-{j}-final.txt"
    source = path.read_bytes()
    assert sha(source) == digest
    assert j not in receipts
    receipts[j] = receipt(j, source)


def limits():
    resource.setrlimit(resource.RLIMIT_AS, (130000 * 1024, 130000 * 1024))
    resource.setrlimit(resource.RLIMIT_CPU, (45, 45))


remaining = [j for j in range(BLOCKS) if j not in PREVIOUS]
assert len(remaining) == 28 and set(remaining).isdisjoint(PREVIOUS)
for j in remaining:
    assert j not in receipts
    dest = outdir/f"exactthree-witness-block-{j}-final.txt"
    assert not dest.exists()
    try:
        result = subprocess.run([str(exe), str(j), str(cores), str(manifest)],
                                stdout=subprocess.PIPE, check=True, timeout=55, preexec_fn=limits)
    except (subprocess.TimeoutExpired, subprocess.CalledProcessError):
        print(f"Stopped at block {j}; no completion claim", file=sys.stderr)
        raise
    checked = receipt(j, result.stdout)
    with dest.open("xb") as f:
        f.write(result.stdout)
    receipts[j] = checked
    print(f"verified block {j}", file=sys.stderr)

assert sorted(receipts) == list(range(32))
assert sum(budget[j][2] for j in remaining) == 50268
assert sum(budget[j][4] for j in remaining) == 2614751
assert sum(budget[j][8] for j in remaining) == 977148
assert all(budget[j][1] == budget[j+1][0] for j in range(BLOCKS-1))
tot = tuple(sum(x[0][i] for x in receipts.values()) for i in range(13))
assert tot == (57448,44096,6460054,3018216,1608724,307970,1101522,33028,1101654,31482302,0,0,3472896)
assert tot[-1] == 64*54264 and sum(budget[j][7] for j in budget) == 32779
print("block start stop rows expansions post-square post-pentagon old-hex pure-hex witnessed DSU greedy-trials greedy-steps fallback exact-nodes raw-audit witness-fold verdict-fold receipt-sha256")
for j in sorted(receipts):
    values, witness, verdict, digest = receipts[j]
    print(j, *budget[j][:2], *values, witness, verdict, digest)
print("total", *tot)
print("partition 32 blocks; four frozen receipts plus 28 sequential executions; outside exact-three scope not tested")
