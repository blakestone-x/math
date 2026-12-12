// Alternative checker for the rank 21 and 26 certificates. ISO C++17.
// A string is an array of exact Venn cell sizes. Entry 0 is zero
// for a family, and is an unrestricted exterior count for a trace.
#include <algorithm>
#include <array>
#include <cstdlib>
#include <iostream>
#include <map>
#include <set>
#include <sstream>
#include <string>
#include <unordered_set>
#include <utility>
#include <vector>
using namespace std;
using Cells = string;
using List = vector<Cells>;

int x, rank_size, line_no = 0;
long long tried = 0, refined = 0, overlaps = 0;
unordered_set<Cells> live, forbidden;
bool triangles[27][27][27][6];
void check(bool ok) {
    if (!ok) {
        cerr << "Verification failed near line " << line_no << ".\n";
        exit(1);
    }
}
int card(int i) { int k=0; for (;i;i/=2) k+=i%2; return k; }
int count_on(const Cells& s,int mask) {
    int k=0;
    for (int j=mask;j<(int)s.size();j++) if ((j&mask)==mask) k+=s[j];
    return k;
}
// Attach the given trace as a new highest label.
Cells attach(const Cells& base,const Cells& take) {
    Cells child=base+take;
    for (size_t j=1;j<base.size();j++) child[j]-=take[j];
    return child;
}
template<class Func> void orbit(const Cells& s,Func visit) {
    vector<int> labels;
    for (int b=1;b<(int)s.size();b*=2) labels.push_back(b);
    Cells t=s;
    do {
        for (int i=0;i<(int)s.size();i++) {
            int j=0;
            for (size_t l=0;l<labels.size();l++) if (i&labels[l]) j|=1<<l;
            t[j]=s[i];
        }
        visit(t);
    } while (next_permutation(labels.begin(),labels.end()));
}
// Project a family to the selected sublist by merging cells.
Cells project(const Cells& s,int mask) {
    Cells t(1<<card(mask),0);
    for (int i=1;i<(int)s.size();i++) if (s[i] && (i&mask)) {
        int j=0, pos=1;
        for (int b=1;b<=mask;b*=2) if (b&mask) {
            if (b&i) j+=pos;
            pos*=2;
        }
        t[j]+=s[i];
    }
    return t;
}
void faces() {
    for (auto& c:triangles) for (auto& d:c) for (auto& e:d) for (bool& f:e) f=false;
    // The live set is closed under permutations, so all orders occur.
    for (const auto& q:live)
        triangles[count_on(q,3)][count_on(q,5)][count_on(q,6)][int(q[7])]=true;
}
bool face(int a,int b,int c,int t) { return t>x || triangles[a][b][c][t]; }

// Enumerate four triple-only cells and six pair-only cells directly.
constexpr int order[]={7,11,13,14,3,5,6,9,10,12};
void enumerate(Cells& q,int i,int budget) {
    if (i<10) {
        int j=order[i], weight=card(j)-1, start=1;
        if (weight==1) start=max(0,x+1-count_on(q,j));
        for (int v=start;v*weight<=budget && (weight==1 || v<=x);v++) {
            q[j]=v;
            enumerate(q,i+1,budget-v*weight);
        }
        q[j]=0;
        return;
    }
    for (int b:{1,2,4,8}) {
        int remaining=rank_size-count_on(q,b);
        if (remaining<0) { for (int h:{1,2,4,8}) q[h]=0; return; }
        q[b]=remaining;
    }
    bool ok=true;
    for (int k=0;k<4;k++) {
        int t=order[k], sum=0, smallest=rank_size;
        for (int bit:{1,2,4,8}) if (bit&t) {
            int n=count_on(q,t-bit);
            sum+=n;
            smallest=min(smallest,n);
        }
        if (sum-smallest>2*x+1+q[t] ||
            sum+(3*(x+1)+1)/2>rank_size+2+q[t]) ok=false;
    }
    if (ok) live.insert(q);
    for (int b:{1,2,4,8}) q[b]=0;
}
// All sublists of size four or five containing the mandatory labels.
bool permitted(const Cells& s,int mandatory) {
    int others=(int)s.size()-1-mandatory;
    for (int sub=others;sub;sub=(sub-1)&others) {
        int mask=sub|mandatory;
        int d=card(mask);
        if (d==4 || d==5) {
            Cells t=project(s,mask);
            if (!t.back() && (d==4 ? !live.count(t) : forbidden.count(t))) return false;
        }
    }
    return true;
}
bool still_valid(const Cells& q,const Cells& f) {
    for (int a:{1,2,4,8}) for (int b=1;b<a;b*=2)
        if (!face(count_on(q,a+b),count_on(f,a),count_on(f,b),count_on(f,a+b)))
            return false;
    return permitted(attach(q,f),16);
}
// Assign the shared cells of a fifth edge first. For each singleton,
// using the already assigned pair cells gives a short interval.
void fifth(const Cells& q,Cells& f,List& out,int i=0,int total=0) {
    if (i==4 && f[7] && f[11] && f[13] && f[14]) return;
    if (i==14) {
        f[0]=rank_size-total;
        if (permitted(attach(q,f),16)) out.push_back(f);
        return;
    }
    int j=i<10 ? order[i] : 1<<(i-10);
    int taken=count_on(f,j), lo=0, hi=min(rank_size-total,(int)q[j]);
    if (i>=4 && i<10) lo=max(0,1-taken);
    if (i>=10) {
        lo=max(0,x+1-taken);
        for (int b:{1,2,4,8}) if (b!=j) {
            int t=count_on(f,b+j);
            if (t<=x) hi=min(hi,x+t-taken);
        }
    }
    for (int v=lo;v<=hi;v++) {
        f[j]=v;
        bool ok=true;
        if (i>=10) for (int b=1;b<j;b*=2)
            if (!face(count_on(q,b+j),taken+v,count_on(f,b),count_on(f,b+j))) {
                ok=false;
                break;
            }
        if (ok) fifth(q,f,out,i+1,total+v);
    }
    f[j]=0;
}

bool full_triple(const Cells& q,const Cells& u) {
    for (int k:{7,11,13,14}) if (u[k]==q[k]) return true;
    return false;
}
bool fits(const Cells& q,const Cells& ban,const Cells& take) {
    for (int i=1;i<16;i++) if (take[i]+ban[i]>q[i]) return false;
    return true;
}

// Refine f by membership in the last fixed edge. The bottom half of
// the refined vector lies outside this edge, the top half inside it.
// Check new triples before constructing the full projected diagrams.
struct Refinements {
    const Cells& base;
    const Cells& ban;
    int half;
    vector<int> sizes;
    Cells g;
    List& answers;
    size_t cap;
    Refinements(const Cells& c,const Cells& b,List& a,size_t limit):
        base(c),ban(b),half(c.size()/2),g(c.size(),0),answers(a),cap(limit) {
        for (int j=1;j<half;j*=2) sizes.push_back(count_on(base,half+j));
    }
    void finish(const Cells& f,int inside) {
        int lo=max(0,x+1-inside);
        int hi=min((int)f[0],(int)base[half]);
        long long n=max(0,hi-lo+1);
        if (cap==0) { tried+=n; overlaps+=hi+1; }
        else refined+=n;
        if (!n) return;
        // The marginal counts below do not depend on the exterior split.
        for (int b=1,i=0;b<half;b*=2,i++) {
            int t=count_on(g,half+b);
            if (t>x) continue;
            int a=count_on(f,b);
            while (lo<=hi && !face(a,sizes[i],inside+lo,t)) ++lo;
            while (lo<=hi && !face(a,sizes[i],inside+hi,t)) --hi;
            if (lo>hi) return;
        }
        for (int v=lo;v<=hi;v++) {
            bool ok=true;
            for (int b=1,i=0;b<half;b*=2,i++) {
                if (!face(count_on(f,b),sizes[i],inside+v,count_on(g,half+b))) {
                    ok=false;
                    break;
                }
            }
            if (ok) {
                g[half]=v;
                g[0]=f[0]-v;
                if (permitted(attach(base,g),half*3)) {
                    answers.push_back(g);
                    if (answers.size()>cap) return;
                }
            }
        }
    }
    void visit(const Cells& f,int j=1,int inside=0) {
        while (j<half && !f[j]) { g[j]=g[half+j]=0; ++j; }
        if (j==half) { finish(f,inside); return; }
        // Enumerate points OUTSIDE the last edge. The balance goes inside.
        int low=max(0,f[j]-base[half+j]+ban[half+j]);
        int high=min((int)f[j],base[j]-ban[j]);
        for (int v=low;v<=high;v++) {
            g[j]=v;
            g[half+j]=f[j]-v;
            visit(f,j+1,inside+g[half+j]);
            if (answers.size()>cap) return;
        }
    }
};

struct Event {
    int line;
    Cells q,e,ban;
    bool deletion;
    explicit Event(const string& s):line(++line_no),q(16,0),e(16,0) {
        istringstream stream(s);
        char type;
        check(bool(stream>>type) && (type=='E' || type=='Q'));
        auto read=[&](int maxval) {
            int n;
            check(bool(stream>>n) && 0<=n && n<=maxval);
            return n;
        };
        for (int i=1;i<15;i++) q[i]=read(rank_size);
        check(live.count(q));
        deletion=type=='Q';
        if (!deletion) {
            for (int i=1;i<15;i++) e[i]=read(q[i]);
            int n=rank_size-count_on(e,0);
            check(n>=0);
            e[0]=n;
        }
        Cells info=deletion ? q : attach(q,e);
        ban.assign(info.size(),0);
        if (!deletion || x==5) {
            Cells flat(16,0);
            for (int i=0;i<x;i++) {
                int j=read(info.size()-1), k=j%16;
                check(card(k)>=2 && card(k)<=3 && ++ban[j]<=info[j]);
                flat[k]++;
            }
            check(full_triple(q,flat));
        }
        stream>>ws;
        check(stream.eof());
    }
    void apply(List& catalog) const {
        line_no=line;
        check(live.count(q));
        if (deletion) {
            for (const auto& f:catalog)
                if (!f.empty() && fits(q,ban,f)) check(!still_valid(q,f));
            orbit(q,[](const Cells& t){live.erase(t);});
            faces();
        } else {
            check(find(catalog.begin(),catalog.end(),e)!=catalog.end() && still_valid(q,e));
            Cells fixed=attach(q,e), flat(16,0);
            for (int i=1;i<16;i++) flat[i]=ban[i]+ban[i+16];
            List answers;
            Refinements search(fixed,ban,answers,0);
            for (auto& f:catalog) {
                if (f.empty() || !fits(q,flat,f)) continue;
                if (!still_valid(q,f)) { f.clear(); continue; }
                search.visit(f);
                check(answers.empty());
            }
            orbit(fixed,[](const Cells& t){forbidden.insert(t);});
        }
    }
};

// Phase two at rank 26. A demand's answers overestimate the possibilities
// in every realization of the current labels, for every choice of points
// with the specified counts. A short list remains complete.
struct Demand { Cells points; List answers; };
using Tests = vector<Demand>;
struct Plan {
    int i,j,width,limit;
    array<int,5> chosen;
};
array<long long,10> nodes{};
void seeds(Tests& result,const Cells& q,const List& all,Cells& b,int pos=3,int left=5) {
    if (!left) {
        if (full_triple(q,b)) {
            Demand t{b,{}};
            for (const auto& f:all) if (fits(q,b,f)) t.answers.push_back(f);
            result.push_back(move(t));
        }
        return;
    }
    for (int j=pos;j<=14;j++) if (card(j)>=2 && b[j]<q[j]) {
        ++b[j];
        seeds(result,q,all,b,j,left-1);
        --b[j];
    }
}
// Select NEW points after extending the family. Produce the entire
// Cartesian product of allowable distributions of the old five counts.
List locations(const Cells& q,const Cells& points) {
    int n=points.size();
    List distributions{Cells(q.size(),0)};
    for (int j=1;j<n;j++) if (points[j]) {
        List next;
        for (auto& t:distributions) {
            for (int v=0;v<=points[j];v++) {
                if (v>q[j+n] || points[j]-v>q[j]) continue;
                t[j+n]=v;
                t[j]=points[j]-v;
                next.push_back(t);
            }
        }
        distributions.swap(next);
    }
    check(!distributions.empty());
    return distributions;
}
// Return true only for a proved contradiction.
bool refuted(const Cells& c,Tests& tests,const Plan& plan,int depth) {
    ++nodes[depth];
    if (depth>=plan.limit-1) return false;
    stable_sort(tests.begin(),tests.end(),[](const Demand& a,const Demand& b) {
        return a.answers.size()<b.answers.size();
    });
    if ((int)tests.size()>plan.width) tests.resize(plan.width);
    auto reject_choice=[&](const Cells& e) {
        Cells larger=attach(c,e);
        Tests child;
        for (const auto& old:tests) {
            for (const auto& loc:locations(larger,old.points)) {
                int hits=0;
                for (int j=1;j<(int)loc.size();j++) if (loc[j]) hits|=j;
                if (hits!=(int)larger.size()-1) continue;
                Demand test{loc,{}};
                Refinements search(larger,loc,test.answers,60);
                for (const auto& f:old.answers) {
                    search.visit(f);
                    if (test.answers.size()>60) break;
                }
                if (test.answers.empty()) return true;
                if (test.answers.size()<=60) child.push_back(move(test));
            }
        }
        return refuted(larger,child,plan,depth+1);
    };
    Cells first(16,0);
    for (int j:plan.chosen) ++first[j];
    set<Cells> proved;
    for (size_t k=0;k<tests.size();k++) {
        const auto& t=tests[k];
        if (depth==4) {
            if (t.points!=first) continue;
            cout<<", root options "<<t.answers.size()<<flush;
        } else if (k>=8) break;
        bool none=true;
        for (const auto& e:t.answers) {
            if (proved.count(e)) continue;
            if (!reject_choice(e)) { none=false; break; }
            proved.insert(e);
        }
        if (none) return true;
    }
    return false;
}

// Build the mandatory quartet from its triple and pair-only cells.
Cells tight(int i,int j) {
    Cells q(16,0);
    q[7]=q[11]=1;
    q[13]=i;
    q[14]=j;
    for (int m:{3,5,6,9,10}) q[m]=6-count_on(q,m);
    for (int m:{1,2,4,8}) q[m]=26-count_on(q,m);
    return q;
}
void close26() {
    for (Plan plan:vector<Plan>{
        {2,4,30,8,{6,7,11,13,13}}, {4,4,30,8,{7,13,13,13,13}},
        {3,4,30,8,{7,11,13,13,13}}, {3,3,25,9,{5,7,13,13,13}}}) {
        Cells q=tight(plan.i,plan.j);
        if (!live.count(q)) continue;
        List catalog;
        Cells f(16,0),b(16,0);
        fifth(q,f,catalog);
        Tests tests;
        seeds(tests,q,catalog,b);
        cout<<"Type ("<<plan.i<<","<<plan.j<<"), traces "<<catalog.size()<<flush;
        check(refuted(q,tests,plan,4));
        cout<<", excluded"<<endl;
        orbit(q,[](const Cells& t){live.erase(t);});
        faces();
    }
    int required=0;
    for (int i=1;i<=5;i++) for (int j=i;j<=5;j++) if (i+j>=6) {
        orbit(tight(i,j),[](const Cells& t){check(!live.count(t));});
        ++required;
    }
    cout<<"Recursive nodes at depths 4 through 8";
    for (int k=4;k<=8;k++) cout<<" "<<nodes[k];
    cout<<"\nRefinements meeting the pair minimum "<<refined<<endl;
    cout<<"All "<<required<<" mandatory types excluded"<<endl;
}
int main(int argc,char** argv) {
    if (argc!=2 || (string(argv[1])!="21" && string(argv[1])!="26")) {
        cerr<<"Usage: cells {21|26} < proof.events\n";
        return 2;
    }
    rank_size=stoi(argv[1]);
    x=(rank_size-1)/5;
    Cells c(16,0);
    enumerate(c,0,rank_size+2);
    faces();
    cout<<"Rank "<<rank_size<<", labeled quartets "<<live.size()<<endl;
    vector<Event> events;
    map<Cells,List> catalogs;
    string line;
    while (getline(cin,line)) {
        events.emplace_back(line);
        catalogs[events.back().q];
    }
    check(cin.eof());
    set<Cells> seen;
    long long traces=0;
    for (auto& [q,catalog]:catalogs) {
        Cells f(16,0);
        fifth(q,f,catalog);
        if (!seen.count(q)) {
            traces+=catalog.size();
            orbit(q,[&](const Cells& t){seen.insert(t);});
        }
    }
    check(seen.size()==live.size());
    for (const auto& q:live) check(seen.count(q));
    cout<<"Traces over all quartet classes "<<traces<<endl;
    forbidden.reserve(x==4 ? 1100000 : 4700000);
    int deletions=0;
    for (const auto& event:events) {
        event.apply(catalogs.at(event.q));
        deletions+=event.deletion;
    }
    cout<<"Accepted E "<<events.size()-deletions<<", Q "<<deletions<<endl;
    cout<<"Total first-phase overlaps "<<overlaps<<endl;
    cout<<"Overlaps meeting the pair minimum "<<tried<<endl;
    cout<<"Forbidden five-label types "<<forbidden.size()<<", live quartets "<<live.size()<<endl;
    if (x==4) check(live.empty());
    else close26();
    cout<<"Certificate accepted"<<endl;
}
