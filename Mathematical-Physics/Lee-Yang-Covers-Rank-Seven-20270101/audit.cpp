// Independent rank seven certificate. C++20, no input or external libraries.
// Build all cubic kernels, close under simple-edge contraction, test all masks.
#include <algorithm>
#include <array>
#include <bit>
#include <cstdint>
#include <functional>
#include <iostream>
#include <map>
#include <set>
#include <stdexcept>
#include <string>
#include <vector>
using namespace std;
using M = unsigned;
constexpr int N = 12;
inline M bit(int i) { return 1u << i; }
int take(M& x) { int i = countr_zero(x); x &= x-1; return i; }
void check(bool b) { if (!b) throw logic_error("certificate invariant"); }

struct Graph {
    M all = 0;
    int a[N][N]{}, deg[N]{};
    M near[N]{};
    explicit Graph(int n=0) : all(bit(n)-1) {}
    void change(int x, int y, int delta) {
        check(x != y && a[x][y] + delta >= 0);
        a[x][y] += delta;
        a[y][x] += delta;
        deg[x] += delta;
        deg[y] += delta;
        if (a[x][y]) { near[x] |= bit(y); near[y] |= bit(x); }
        else { near[x] &= ~bit(y); near[y] &= ~bit(x); }
    }
    vector<int> drop(int v) {
        vector<int> ends;
        for (M s=near[v]; s;) {
            int i=take(s), z=a[v][i];
            ends.insert(ends.end(),z,i);
            change(v,i,-z);
        }
        all ^= bit(v);
        return ends;
    }
    bool connected() const {
        M seen=all & -all, q=seen;
        while (q) {
            M added=near[take(q)] & ~seen;
            seen |= added;
            q |= added;
        }
        return seen==all;
    }
    int rank() const {
        int twice=0;
        for (M s=all; s;) twice+=deg[take(s)];
        return twice/2+1-popcount(all);
    }
};

// Individualize a vertex in a tied cell. Split cells by edge counts into
// all the current cells. A completed code is the full adjacency triangle.
using Parts=vector<M>;
string label(const Graph& g, Parts p) {
    for (;;) {
        Parts q;
        for (M cell:p) {
            if (popcount(cell)==1) {q.push_back(cell); continue;}
            map<array<int,N>,M> sub;
            while (cell) {
                int x=take(cell);
                array<int,N> key{};
                for (size_t j=0; j<p.size(); ++j)
                    for (M t=p[j]; t;) key[j]+=g.a[x][take(t)];
                sub[key] |= bit(x);
            }
            for (auto& [k,s]:sub) q.push_back(s);
        }
        if (q.size()==p.size()) break;
        p.swap(q);
    }
    for (size_t i=0;i<p.size();++i) if (popcount(p[i])>1) {
        string best;
        for (M s=p[i]; s;) {
            M x=bit(take(s));
            Parts q=p;
            q[i]^=x;
            q.insert(q.begin()+i,x);
            auto code=label(g,q);
            if (best.empty() || code<best) best=code;
        }
        return best;
    }
    string r;
    for (size_t i=0;i<p.size();++i) for (size_t j=0;j<i;++j)
        r += char('A'+g.a[countr_zero(p[i])][countr_zero(p[j])]);
    return r;
}
array<map<string,Graph>,N+1> atlas;
void store(const Graph& g) {
    int n=popcount(g.all);
    check(g.rank()==7 && g.connected());
    for (M s=g.all; s;) check(g.deg[take(s)]>=3);
    atlas[n].try_emplace(label(g,{g.all}),g);
}

// Label by order of first encounter. Finish the earliest nonfull vertex.
// A new endpoint must either be an existing vertex or the next unused one.
void cubic(Graph& g,int used,int i,int least) {
    if (i==used) {
        if (used==N) store(g);
        return;
    }
    if (g.deg[i]==3) {cubic(g,used,i+1,i+2);return;}
    for (int j=least; j<=used && j<N; ++j) if (g.deg[j]<3) {
        g.change(i,j,1);
        cubic(g,max(used,j+1),i,j);
        g.change(i,j,-1);
    }
}
void contract(const Graph& g) {
    for (M s=g.all; s;) {
        int i=take(s);
        for (M t=g.near[i]&s; t;) {
            int j=take(t);
            if (g.a[i][j]!=1) continue;
            Graph f=g;
            for (int k:f.drop(j)) if (i!=k) f.change(i,k,1);
            store(f);
        }
    }
}

bool open_case(const Graph&,M);
bool contact(const Graph& g, M A, int u) {
    for (M q=g.near[u]; q;) {
        int v=take(q);
        if (g.deg[v]!=3) continue;
        Graph t=g;
        auto r=t.drop(v);
        for (int i=0;i<3;++i) for (int j=0;j<i;++j)
            if (r[i]!=r[j]) t.change(r[i],r[j],1);
        if (popcount(g.near[v])<3) {
            if (!open_case(t,A)) return false;
        } else {
            for (M p=A&g.near[v]; p;) {
                int w=take(p);
                Graph f=t;
                f.change(u,w,-1);
                if (!open_case(f,A)) return false;
            }
        }
    }
    return true;
}
// Test every prospective active support, including every proper subset.
// No cache or assumed monotonicity of the output of the program.
bool open_case(const Graph& g, M S) {
    check((S & ~g.all)==0 && g.connected() && g.rank()<=6);
    if (popcount(g.all)<=6 || g.rank()<=5 || popcount(S)<3) return false;
    for (M s=g.all; s;) check(g.deg[take(s)]>=3);
    for (M A=S; A; A=(A-1)&S) {
        if (popcount(A)<3) continue;
        M forbidden=A;
        for (M q=A; q;) forbidden|=g.near[take(q)];
        for (M z=g.all & ~forbidden; z;) {
            int u=take(z);
            if (popcount(g.near[u])>=3 && contact(g,A,u)) return true;
        }
    }
    return false;
}
bool edge_still_open(Graph f,M S,int i,int j) {
    f.change(i,j,-1);
    if (!f.connected()) return false;
    M T=S^bit(i);
    for (int x:{i,j}) if (f.deg[x]==2) {
        check((T&bit(x))==0);
        auto r=f.drop(x);
        if (r[0]==r[1]) return false;
        f.change(r[0],r[1],1);
    }
    return open_case(f,T);
}
bool survives(const Graph& g,M S) {
    for (M z=S; z;) {
        int i=take(z);
        for (M p=g.near[i]; p;) if (!edge_still_open(g,S,i,take(p))) return false;
    }
    return true;
}
uint64_t examine(const Graph& g) {
    uint64_t count=0;
    M cubic_sites=0;
    for (M q=g.all; q;) {
        int x=take(q);
        if (g.deg[x]==3) cubic_sites|=bit(x);
    }
    for (M S=g.all; S; S=(S-1)&g.all) {
        if (popcount(S)<4) continue;
        bool pass=true;
        for (M q=cubic_sites&S; q;) if (g.near[take(q)]&S) {pass=false;break;}
        if (!pass) continue;
        ++count;
        if (survives(g,S)) throw runtime_error("unresolved support");
    }
    return count;
}
int main() {
    Graph g(N);
    cubic(g,1,0,1);
    uint64_t ng=0, ns=0;
    cout<<"vertices isomorphism_classes supports survivors"<<endl;
    for (int n=N;n>=7;--n) {
        uint64_t count=0;
        for (const auto& entry:atlas[n]) {
            const Graph& a=entry.second;
            if (n>7) contract(a);
            count+=examine(a);
        }
        ng+=atlas[n].size(); ns+=count;
        cout<<n<<" "<<atlas[n].size()<<" "<<count<<" 0"<<endl;
    }
    cout<<"total "<<ng<<" "<<ns<<" 0"<<endl;
}
