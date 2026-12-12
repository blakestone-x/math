// Independent verifier for the rank-21 obstruction. C++17, standard library.
// Read text events on stdin. No search code or precomputed type lists used.
#include <algorithm>
#include <array>
#include <cstdlib>
#include <iostream>
#include <map>
#include <set>
#include <string>
#include <unordered_set>
#include <vector>
using namespace std;

using A = array<int,16>;          // membership masks of a labeled quartet
using Row = array<int,64>;        // joint intersections for up to six labels
using Triangle = array<int,4>;    // sorted pair sizes, then triple size
using Label = vector<int>;        // powers of two
using Table = vector<vector<int>>;
constexpr int r=21;
int events=0, four=0;
long long checked=0;
set<string> live;
unordered_set<string> dead;
set<Triangle> faces;

void require(bool b) {
    if (!b) {
        cerr << "Rejected after " << events << " verified events.\n";
        exit(1);
    }
}
int pop(int s) { return s ? 1+pop(s&(s-1)) : 0; }

// Zeta transform of the cells, with the sign reversed for inversion.
A transform(A a,int sign=1) {
    for (int b:{1,2,4,8})
        for (int i=0;i<16;i++) if (!(i&b)) a[i]+=sign*a[i+b];
    return a;
}

// Read all nontrivial proper intersections in mask order.
vector<int> indices(const Label& p) {
    vector<int> z;
    for (int i=1;i+1<(1<<p.size());i++) if (pop(i)>=2) {
        int h=0;
        for (size_t j=0;j<p.size();j++) if ((1<<j)&i) h+=p[j];
        z.push_back(h);
    }
    return z;
}
Table permutations(Label p) {
    Table ans;
    do { ans.push_back(indices(p)); } while(next_permutation(p.begin(),p.end()));
    return ans;
}
template<class Array> string code(const Array& s,const vector<int>& pos) {
    string z;
    z.reserve(pos.size());
    for (int j:pos) z.push_back(char(s[j]));
    return z;
}
const auto perm4=permutations({1,2,4,8}),perm5=permutations({1,2,4,8,16});
vector<int> project[64];

Triangle face(int a,int b,int c,int t) {
    Triangle f{a,b,c,t};
    sort(f.begin(),f.begin()+3);
    return f;
}
bool basic(Triangle f) {
    return f[0]>=5 && f[3]>=1 && (f[3]>4 ||
        (f[1]+f[2]<=9+f[3] && f[0]+f[1]+f[2]<=15+f[3]));
}
void refresh() {
    // Every face of a live quartet occurs as its first three labels
    // under some permutation. Use masks 3,5,6,7.
    faces.clear();
    for (const string& s:live) faces.insert(face(s[0],s[1],s[2],s[3]));
}
bool small(int a,int b,int c,int t) {
    if (t>=5) return true; // pair sizes >=5 checked separately
    return faces.count(face(a,b,c,t));
}

// Enumerate the intersection sizes themselves, in descending mask order.
// At a pair its two incident triple intersections are already fixed.
void bases(A& x,int i,int repeat) {
    if (repeat>23) return;
    if (!i) {
        for (int u:{1,2,4,8}) {
            int j=15-u;
            int a=j&-j, b=(j-a)&(a-j), c=j-a-b;
            if (!basic(face(x[a+b],x[a+c],x[b+c],x[j]))) return;
        }
        A cells=transform(x,-1);
        if (*min_element(cells.begin()+1,cells.end())>=0)
            live.insert(code(x,perm4.front()));
    } else if (pop(i)==1) {
        x[i]=r;
        bases(x,i-1,repeat);
    } else if (pop(i)==3) {
        for (x[i]=1;x[i]<=4;x[i]++) bases(x,i-1,repeat+2*x[i]);
    } else {
        int a=(15-i)&(i-15);
        int start=x[i+a]+x[15-a];
        for (x[i]=max(start,5);x[i]<=r && repeat+x[i]-start<=23;x[i]++)
            bases(x,i-1,repeat+x[i]-start);
    }
}

struct Candidate {
    A take;       // cell 0 stores the number outside the quartet
    A meet;
    bool active=true;
};
struct Case {
    A cells,base;
    vector<Candidate> list;
    explicit Case(A t):cells(t),base(transform(t)) {
        A h{};
        extensions(h,14,r);
    }
    // Enumerate the next edge by prescribing its intersection sizes
    // in descending mask order and recovering the underlying cells.
    void extensions(A& h,int i,int remaining) {
        if (!i) {
            if (h[7] && h[11] && h[13] && h[14]) return;
            h[0]=r;
            A d=transform(h,-1);
            require(d[0]==remaining);
            Candidate c{d,h,true};
            if (present(c)) list.push_back(c);
            return;
        }
        int forced=0;
        for (int j=i+1;j<=14;j++) if ((i&j)==i)
            forced+=(pop(j)-pop(i)==1 ? 1:-1)*h[j];
        const int lower=(pop(i)==1 ? 5:pop(i)==2 ? 1:0);
        for (int n=max(0,lower-forced);n<=min(cells[i],remaining);n++) {
            h[i]=forced+n;
            if (pop(i)==1) {
                bool ok=true;
                for (int j=2*i;j<=8;j*=2)
                    if (!small(base[i+j],h[i],h[j],h[i+j])) ok=false;
                if (!ok) continue;
            }
            extensions(h,i-1,remaining-n);
        }
    }
    Row joined(const Candidate& x) const {
        Row z{};
        copy(base.begin(),base.end(),z.begin());
        copy(x.meet.begin(),x.meet.end(),z.begin()+16);
        return z;
    }
    bool present(const Candidate& x) const {
        Row z=joined(x);
        if (dead.count(code(z,perm5.front()))) return false;
        for (int i:{1,2,4,8}) {
            int mask=31-i;
            if (!z[mask] && !live.count(code(z,project[mask]))) return false;
            for (int j=1;j<i;j*=2)
                if (!small(base[i+j],x.meet[i],x.meet[j],x.meet[i+j])) return false;
        }
        return true;
    }
    // Enumerate a possible sixth edge F by actual overlap cells with E,
    // then test its projections. All restrictions are necessary only.
    bool overlap(Row& z,const A& low,const A& high,A& joint,int i) const {
        if (i>=0) {
            for (joint[i]=low[i];joint[i]<=high[i];joint[i]++)
                if (overlap(z,low,high,joint,i-1)) return true;
            return false;
        }
        ++checked;
        A v=transform(joint);
        if (v[0]<5) return false;
        copy(v.begin(),v.end(),z.begin()+48);
        for (int a:{1,2,4,8}) {
            if (!small(z[16+a],z[32+a],v[0],v[a])) return false;
            for (int b=1;b<a;b*=2) {
                int mask=48+a+b;
                if (!z[mask] && !live.count(code(z,project[mask]))) return false;
            }
        }
        for (int omit:{1,2,4,8}) {
            int mask=63-omit;
            if (z[mask]==0 && dead.count(code(z,project[mask]))) return false;
        }
        return true;
    }
    void exclude(const A& x,const A& in,const A& out) {
        Candidate e{x,transform(x)};
        require(e.meet[0]==r && present(e));
        require(any_of(list.begin(),list.end(),[&](const Candidate& old){
            return old.active && old.take==x;
        }));
        bool forces=false;
        for (int j:{7,11,13,14}) if (in[j]+out[j]==cells[j]) forces=true;
        require(forces);
        for (int j=0;j<16;j++) {
            require(in[j]<=x[j]);
            if (j) require(out[j]+x[j]<=cells[j]);
        }
        Row z=joined(e);
        for (auto& f:list) if (f.active) {
            A low{},high{},joint{};
            high[0]=min(x[0],f.take[0]);
            bool ok=true;
            for (int j=1;j<15;j++) {
                int freeOutside=cells[j]-x[j]-out[j];
                low[j]=max(0,f.take[j]-freeOutside);
                high[j]=min(x[j]-in[j],f.take[j]);
                if (low[j]>high[j]) {ok=false;break;}
            }
            if (!ok) continue;
            if (!present(f)) {f.active=false;continue;}
            copy(f.meet.begin(),f.meet.end(),z.begin()+32);
            require(!overlap(z,low,high,joint,14));
        }
        for (const auto& p:perm5) dead.insert(code(z,p));
    }
    void eliminate() {
        for (const auto& f:list) require(!f.active || !present(f));
        for (const auto& p:perm4) live.erase(code(base,p));
        refresh();
        cout<<"After event "<<events+1<<", live labeled quartets = "<<live.size()<<'\n';
    }
};

int readInt(int upper) {
    int t;
    require(bool(cin>>t) && t>=0 && t<=upper);
    return t;
}
A readCells() {
    A x{};
    for (int i=1;i<15;i++) x[i]=readInt(r);
    return x;
}
// Census before any exclusions. Use the least intersection string of
// each orbit. The generator uses cell counts instead.
void audit() {
    set<string> unused=live;
    long long shapes=0,traces=0;
    while (!unused.empty()) {
        string key=*unused.begin();
        A a{};
        for (int i:{1,2,4,8}) a[i]=r;
        for (size_t j=0;j<key.size();j++) a[perm4.front()[j]]=key[j];
        for (const auto& p:perm4) unused.erase(code(a,p));
        A u=transform(a,-1);
        u[0]=0;
        Case c(u);
        traces+=c.list.size();
        ++shapes;
    }
    cout<<"Unlabeled quartets = "<<shapes<<", initial traces = "<<traces<<endl;
}

int main() {
    for (int i=1;i<64;i++) {
        Label p;
        for (int j=1;j<=32;j*=2) if (i&j) p.push_back(j);
        project[i]=indices(p);
    }
    A x{};
    bases(x,14,0);
    refresh();
    cout<<"Initial labeled quartets = "<<live.size()<<endl;
    audit();
    map<A,Case> cases;
    char type;
    while (cin>>type) {
        A t=readCells(),base=transform(t);
        require(live.count(code(base,perm4.front())));
        for (int i:{1,2,4,8}) require(base[i]==21);
        Case& c=cases.try_emplace(t,t).first->second;
        if (type=='E') {
            A e=readCells(),in{},out{};
            e[0]=21-transform(e)[0];
            for (int k=0;k<4;k++) {
                int a=readInt(30);
                require((a&15)!=15 && pop(a&15)>=2);
                if (a&16) in[a&15]++; else out[a]++;
            }
            c.exclude(e,in,out);
        } else {
            require(type=='Q');
            c.eliminate();
            ++four;
        }
        ++events;
    }
    require(cin.eof() && live.empty());
    cout<<events-four<<" five-edge exclusions, "<<four<<" quartet eliminations.\n"
        <<checked<<" overlap assignments tested. All quartets eliminated.\n";
}
