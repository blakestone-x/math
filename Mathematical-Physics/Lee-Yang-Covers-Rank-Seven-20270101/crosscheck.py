"""Check the agreement of the two graph lists, order by order.
Usage: python crosscheck.py [path-to-c++-compiler]
"""
import os
from pathlib import Path
import subprocess
import sys
import tempfile
import check


def run():
    here = Path(__file__).resolve().parent
    src = (here/"audit.cpp").read_text()
    # Only run the two generators here. The individual programs run the
    # marked-set tests as well.
    src = src[:src.index("int main()")] + r"""
int main() {
    Graph g(N);
    cubic(g,1,0,1);
    for (int n=N;n>=7;--n) {
        if (n>7) for (const auto& entry:atlas[n]) contract(entry.second);
        set<string> found;
        int count;
        check(bool(cin>>count));
        for (int k=0; k<count; ++k) {
            Graph s(n);
            for (int x=0;x<n;++x) for(int y=x+1;y<n;++y) {
                int m=-1;
                check(bool(cin>>m));
                s.change(x,y,m);
            }
            string key=label(s,{s.all});
            check(atlas[n].count(key)==1);
            found.insert(key);
        }
        check(found.size()==atlas[n].size());
        cout<<"Cross-list OK "<<n<<" "<<found.size()<<" "<<count<<endl;
    }
}
"""
    with tempfile.TemporaryDirectory() as tmp:
        p = Path(tmp)
        exe = p/("compare.exe" if os.name=="nt" else "compare")
        (p/"compare.cpp").write_text(src)
        cc = sys.argv[1] if len(sys.argv)>1 else "c++"
        subprocess.run([cc,"-O2","-std=c++20",str(p/"compare.cpp"),"-o",str(exe)],check=True)
        with (p/"triangles").open("w+") as f:
            for n in range(12,6,-1):
                graphs = [g for d in check.degrees(n,12-n,12-n) for g in check.graphs(d)]
                print(len(graphs),file=f)
                for g in graphs:
                    print(*(g[i].count(j)for i in range(n)for j in range(i+1,n)),file=f)
            f.seek(0)
            subprocess.run([str(exe)],stdin=f,check=True)


if __name__ == "__main__":
    run()
