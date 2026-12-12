#!/usr/bin/env python3
"""Freeze only eight predeclared deletion occurrences from the authenticated seed10 list."""
from pathlib import Path
from hashlib import sha256
import re,sys
SOURCE="a43812ada341c256dab0faa049da23798317ef6285d5c778ed17a754124269cd"
PICKS=(0,38,76,114,153,191,229,267)
def sha(b):return sha256(b).hexdigest()
def main(path,out):
    src=path.read_bytes();assert sha(src)==SOURCE
    ls=src.decode().splitlines()
    assert ls[0]=="catalog 10 size 66" and len(ls)==67
    selected=[];root=0
    for i,s in enumerate(ls[1:]):
        m=re.fullmatch(r"seed (\d+) aut (\d+) forced (\d+) : (.*)",s)
        assert m and int(m[1])==i
        links=[tuple(map(int,e.split('-'))) for e in m[4].split()]
        assert len(links)==15 and all(0<=u<v<10 for u,v in links)
        assert all(sum(x in e for e in links)==3 for x in range(10))
        for j,(a,b) in enumerate(links):
            g=links[:j]+links[j+1:]
            if len(set(g))!=14:continue
            if root in PICKS:
                assert len(g)==14
                # Original internal adjacency list preserves pinned edge occurrences.
                Z=tuple(g)
                selected.append((root,i,j,a,b,Z))
            root+=1
    assert root==306 and tuple(z[0] for z in selected)==PICKS
    out.mkdir(exist_ok=False)
    def line(r):
        i,j,l,a,b,E=r
        return "root "+" ".join(map(str,(i,j,l,a,b)))+" "+" ".join(f"{u}-{v}" for u,v in E)+"\n"
    target="".join(line(r) for r in selected).encode()
    (out/"pilot-roots.txt").write_bytes(target)
    h="constexpr array<Seed,8> pinnedSeeds{{\n"
    for i,j,l,a,b,E in selected:
        h+=f" {{{i},{j},{l},{a},{b},{{{{"+",".join(f"{{{u},{v}}}" for u,v in E)+"}}},\n"
    h+="}};\n"
    (out/"pilot-seeds.hpp").write_text(h)
    print("seed10 source SHA",SOURCE,"all seed rows 66 metadata deletion occurrences 306")
    for r in selected:print(line(r),end="")
    print("root input SHA",sha(target))
    print("generated header SHA",sha(h.encode()))
    print("new authorized exact4 cases 8008 only; no s<=3 or other root profile computations")
if __name__=="__main__":
    assert __debug__ and len(sys.argv)==3
    main(Path(sys.argv[1]),Path(sys.argv[2]))
