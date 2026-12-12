#!/usr/bin/env python3
"""Byte-preserving ≤40 KB sections keyed by fixed pack sequence, not by arbitrary line count."""
from pathlib import Path
import sys
from freeze_packs25_63 import pin,sha

SOURCES=(
 ("preflight","packs25-63-preflight-final.txt","ef7be89030223ea7cfbd4d47af5403aba20834f22e7864e8071dedee269e003a",b"pack 44 "),
 ("projected","packs25-63-final.txt","a495ada5ddedd9d18c4e0e171c65fafc8d08a6dc9a0a2b685641c38bd45246e1",b"pack 44 "),
 ("receipts","packs25-63-receipts-SHA.txt","604b7a1feb8182eed742ae8f1382fea4c5878d801e9645def6d87fd179a882ba",b"pack-44-hex-final.txt "),
)
LABELS=("A-packs25-44-excluding32","B-packs45-63")
def split(src,out):
    out.mkdir(exist_ok=False)
    reports=[]
    for name,filename,h,prefix in SOURCES:
        raw=pin(src/filename,h)
        lines=raw.splitlines(keepends=True)
        cut=[i+1 for i,v in enumerate(lines) if v.startswith(prefix)]
        assert len(cut)==1 and 0<cut[0]<len(lines)
        chunks=[b"".join(z) for z in (lines[:cut[0]],lines[cut[0]:])]
        assert b"".join(chunks)==raw and all(len(z)<=40_000 for z in chunks)
        reports.append(f"source {filename} {len(raw)} {h}")
        for label,z in zip(LABELS,chunks,strict=True):
            path=out/f"{name}-{label}.txt"
            path.write_bytes(z)
            reports.append(f"section {path.name} bytes {len(z)} sha256 {sha(z)}")
    reports.append("For exact original bytes, concatenate each A section then its B section; insert nothing.")
    (out/"REVIEW-SECTIONS-SHA.txt").write_text("\n".join(reports)+"\n")
    print(*reports,sep="\n")

if __name__=="__main__":
    assert __debug__ and len(sys.argv)==3, "usage: split_packs25_63_review.py full-projection-dir new-section-dir"
    split(*map(Path,sys.argv[1:]))
