#!/usr/bin/env python3
"""Check exhaustive contiguous shards of the signed-slot interval cover."""
import hashlib
import re
import sys
from pathlib import Path

def fail(msg):
    raise SystemExit(msg)

def digest(rows):
    return hashlib.sha256(b"".join(rows)).hexdigest()

def verify(tag, lower, upper, total, kept, files):
    record = re.compile(rb"tenth-band (\d+) (\d+) range (\d+) (\d+) words (\d+) kept (\d+) roots (\d+) examined (\d+) depth (\d+) open (\d+) splits (\d+) algebra (\d+) population (\d+) path (\d+) prefix (\d+)\n")
    if not files:
        fail("at least one shard is required")
    parsed=[]
    for name in files:
        lines=Path(name).read_bytes().splitlines(keepends=True)
        if not lines or (m:=record.fullmatch(lines[-1])) is None:
            fail(f"{name} did not end with a complete successful summary")
        vals=tuple(map(int,m.groups()))
        lo,hi,a,b,words,nkept,roots,examined,depth,nopen,*nums=vals
        if (lo,hi,words,nkept,roots,nopen)!=(lower,upper,149226,kept,total,0):
            fail(f"{name}: unexpected summary or open boxes")
        if not 0<=a<b<=total or examined!=b-a:
            fail(f"{name}: invalid or incomplete range")
        w=[l for l in lines[:-1] if l.startswith(b"w ")]
        r=[l for l in lines[:-1] if l.startswith(b"r ")]
        if len(w)!=kept or len(r)!=examined or len(lines)-1!=len(w)+len(r):
            fail(f"{name}: unexpected record counts")
        chk=[0]*5
        for i,l in enumerate(r,a):
            f=l.split()
            if len(f)!=10 or int(f[1])!=i or int(f[4])!=0 or not l.endswith(b"\n"):
                fail(f"{name}: noncontiguous or open root")
            for j in range(5):
                chk[j]+=int(f[5+j])
        if chk!=nums:
            fail(f"{name}: root totals disagree with summary")
        parsed.append((a,b,depth,w,r,nums))
    start=0
    ref=parsed[0][3]
    merged=[]
    totals=[0]*5
    max_depth=0
    for a,b,depth,w,r,nums in sorted(parsed):
        if a!=start or w!=ref:
            fail(f"{tag}: shards overlap, leave a gap, or use different word ledgers")
        start=b
        max_depth=max(max_depth,depth)
        merged.extend(r)
        for j in range(5):
            totals[j]+=nums[j]
    if start!=total:
        fail(f"{tag}: incomplete cover ending at {start}")
    print(tag,"words",kept,"roots",total,"max-depth",max_depth,"open",0)
    print("word-sha256",digest(ref))
    print("root-sha256",digest(merged))
    print("splits algebra population path prefix:",*totals)

if __name__=="__main__":
    if len(sys.argv)<7:
        fail("usage: check-join.py TAG LO10 HI10 ROOTS WORDS one-or-more-shards")
    verify(sys.argv[1],*map(int,sys.argv[2:6]),sys.argv[6:])
