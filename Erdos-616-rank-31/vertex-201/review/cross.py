"""Generate cross-checks from the rank 31 vertex-201 sources, without editing them."""
from pathlib import Path
import argparse

p=argparse.ArgumentParser()
p.add_argument("directory",type=Path)
d=p.parse_args().directory.resolve()


def change(src, before, after):
    assert src.count(before)==1
    return src.replace(before, after)

def load(name):
    f=(d/name).read_text()
    if name=='overlaps.cpp':
        return change(f, '"../check.cpp"', '"'+str(d.parent/'check.cpp')+'"')
    return change(f, '"profiles.hpp"', '"'+str(d/'profiles.hpp')+'"')

bad=change(load("overlaps.cpp"), "if (!f[13] && !f[11]) continue;", "/* Deliberately omit the prior pivot exclusion. */")
Path("omit-pivot.cpp").write_text(bad)
x=change(load("stars.cpp"),
 "for (int k=0;k<2784;k++) if (alive[k]) alive[k]=local_test(k);",
 """bool next[2784]={};
        for (int k=0;k<2784;k++) if (alive[k]) next[k]=local_test(k);
        copy(begin(next),end(next),begin(alive));""")
x=change(x,"        pair_test();",
 """        pair_test();
        for (int k=0;k<2784;k++) if (alive[k]) cerr<<k<<" ";
        cerr<<endl;""")
Path("simultaneous.cpp").write_text(x)
y=change(load("audit.cpp"), "        active.swap(next);",
 """        active.swap(next);
        for (int k:active) cerr<<k<<" ";
        cerr<<endl;""")
Path("reference.cpp").write_text(y)
