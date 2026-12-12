// Independent verifier for the rank-26 obstruction. C++17, standard library.
// Read text events on stdin. No event generator or precomputed type lists used.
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
constexpr int r=26;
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
    return f[0]>=6 && f[3]>=1 && (f[3]>5 ||
        (f[1]+f[2]<=11+f[3] && f[0]+f[1]+f[2]<=19+f[3]));
}
void refresh() {
    // Every face of a live quartet occurs as its first three labels
    // under some permutation. Use masks 3,5,6,7.
    faces.clear();
    for (const string& s:live) faces.insert(face(s[0],s[1],s[2],s[3]));
}
bool small(int a,int b,int c,int t) {
    if (t>=6) return true; // pair sizes >=6 checked separately
    return faces.count(face(a,b,c,t));
}

// Enumerate the intersection sizes themselves, in descending mask order.
// At a pair its two incident triple intersections are already fixed.
void bases(A& x,int i,int repeat) {
    if (repeat>28) return;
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
        for (x[i]=1;x[i]<=5;x[i]++) bases(x,i-1,repeat+2*x[i]);
    } else {
        int a=(15-i)&(i-15);
        int start=x[i+a]+x[15-a];
        for (x[i]=max(start,6);x[i]<=r && repeat+x[i]-start<=28;x[i]++)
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
        const int lower=(pop(i)==1 ? 6:pop(i)==2 ? 1:0);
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
        if (v[0]<6) return false;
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
    void eliminate(const A& ban) {
        bool forces=false;
        for (int j:{7,11,13,14}) if (ban[j]==cells[j]) forces=true;
        require(forces);
        for (int j=1;j<15;j++) require(ban[j]<=cells[j]);
        for (const auto& f:list) {
            bool avoids=true;
            for (int j=1;j<15;j++) if (f.take[j]+ban[j]>cells[j]) avoids=false;
            if (avoids) require(!f.active || !present(f));
        }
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

// Second phase. Extend a live quartet by repeatedly requesting an edge
// missing a specified five-set. At most eight labels are materialized.
// A ninth is tested through its trace on those eight.
using Cell=array<int,256>;
int width,limit,root_index;
int level(int n){return n==1?0:level(n/2)+1;}
long long calls[10],work[10];
struct Request {
 Cell ban{};
 vector<Cell> options;
};
struct Node {
 int n;
 Cell c{},z{};
 vector<Request> requests;
 void init(){
  z=c;
  for(int b=1;b<n;b*=2)
   for(int j=0;j<n;j++)if(!(j&b))z[j]+=z[j+b];
 }
 // A possible edge G in a child of this node intersects both new labels.
 // a is the inclusion transform of the counts in the new edge.
 bool possible(const Cell& y)const{
  int b=n/2;
  Cell a=y;
  for(int d=1;d<n;d*=2)
   for(int j=0;j<n;j++)if(!(j&d))a[j]+=a[j+d];
  if(a[b]<6)return false;
  for(int i=1;i<b;i*=2){
    if(!small(a[b],a[i],z[i+b],a[b+i]))return false;
    for(int j=1;j<i;j*=2){
      if(!a[b+i+j]){
       int s[]={z[i+j],z[j+b],z[i+b],z[i+j+b],a[j],a[i],a[i+j],a[b],a[j+b],a[i+b]};
       string t;for(int d:s)t+=char(d);
       if(!live.count(t))return false;
      }
      for(int k=1;k<j;k*=2){
       if(a[b+i+j+k])continue;
       int p[]={0,k,j,j+k,i,i+k,i+j,i+j+k,b,b+k,b+j,b+j+k,b+i,b+i+k,b+i+j,b+i+j+k};
       string u;
       u.reserve(25);
       for(int h=1;h<16;h++)if((h&(h-1))!=0)u+=char(z[p[h]]);
       for(int h=1;h<15;h++)u+=char(a[p[h]]);
       if(dead.count(u))return false;
      }
    }
  }
  return true;
 }
 // The proposed edge takes u[j] points from parent cell j. Split
 // that many between j and j+b, excluding the refined ban. At j=0
 // there is no upper bound on available points outside the union.
 void split(const Cell& u,Request& out,Cell& v,int j,int rem){
  int b=n/2;
  if(j<0){
   work[level(n)]++;
   if(rem<=0 && possible(v))out.options.push_back(v);
   return;
  }
  while(j>0&&!u[j]){v[j]=v[j+b]=0;j--;}
  int lo=j?max(0,u[j]+out.ban[j]-c[j]):max(0,rem);
  int hi=min(u[j],c[j+b]-out.ban[j+b]);
  for(int s=lo;s<=hi;s++){
   v[j+b]=s;v[j]=u[j]-s;
   split(u,out,v,j-1,rem-s);
   if(out.options.size()>60)break;
  }
 }
 // Every feasible refinement of an avoided five-set is a demand.
 // If a list grows beyond 60, ignore this demand altogether. No
 // partially generated list is used to deduce a contradiction.
 bool derive(const Request& r,Cell& t,int j){
  int b=n/2;
  while(j<b&&!r.ban[j])j++;
  if(j==b){
    for(int i=1;i<n;i*=2){
     bool hit=false; for(int j=1;j<n;j++)if(t[j]&&(j&i))hit=true;
     if(!hit)return true;
    }
    Request next;
    next.ban=t;
    Cell v{};
    for(auto& u:r.options){
     split(u,next,v,b-1,6);
     if(next.options.size()>60)return true; // ignoring a demand can only weaken the test
    }
    if(next.options.empty())return false;
    requests.push_back(move(next));
    return true;
  }
  for(int x=max(0,r.ban[j]-c[j]);x<=min(c[j+b],r.ban[j]);x++){
   t[j+b]=x;t[j]=r.ban[j]-x;
   if(!derive(r,t,j+1))return false;
  }
  t[j]=t[j+b]=0;
  return true;
 }
 // Fix one candidate as the next edge and refine every demand.
 bool trial(const Cell& e)const{
  Node t;t.n=2*n;
  for(int i=0;i<n;i++){t.c[i+n]=e[i];t.c[i]=i?c[i]-e[i]:0;}
  t.init();
  Cell w{};
  for(auto& r:requests)if(!t.derive(r,w,1))return false;
  return t.run();
 }
 // True is inconclusive, false is a proof of impossibility.
 bool run(){
   int d=level(n);
   calls[d]++;
   if(requests.empty())return true;
   stable_sort(requests.begin(),requests.end(),[](auto& a,auto& b){return a.options.size()<b.options.size();});
   if(int(requests.size())>width)requests.resize(width);
   if(d==4){
     require(root_index<int(requests.size()));
     cout<<"  Root request with "<<requests[root_index].options.size()<<" possible witnesses (by trace), masks";
     for(int j=1;j<15;j++)for(int k=0;k<requests[root_index].ban[j];k++)cout<<" "<<j;
     cout<<endl;
   }
   if(d==limit-1)return true;
   map<Cell,bool> seen;
   // At the root test one chosen request. Below the root try up to
   // eight short lists. One completely refuted list suffices.
   int first=d==4?root_index:0;
   for(int j=first;j<(int)requests.size()&&j<(d==4?first+1:8);j++){
    auto& r=requests[j];bool yes=false;
    for(auto& e:r.options){
      auto it=seen.find(e);
      if(it==seen.end())it=seen.emplace(e,trial(e)).first;
      if(it->second){yes=true;break;}
    }
    if(!yes)return false;
   }
   return true;
 }
 void ban(const Case& q,Cell& w,int j,int left){
   if(!left){
     bool ok=false;
     for(int h:{7,11,13,14})if(w[h]==c[h])ok=true;
     if(!ok)return;
     Request r;r.ban=w;
     for(auto& f:q.list){
      bool y=true;
      for(int k=1;k<15;k++)if(f.take[k]+w[k]>c[k]){y=false;break;}
      if(y){
       Cell v{};copy(f.take.begin(),f.take.end(),v.begin());
       r.options.push_back(v);
      }
     }
     requests.push_back(move(r));return;
   }
   for(int k=j;k<15;k++)if(pop(k)>1&&w[k]<c[k]){
     w[k]++;ban(q,w,k,left-1);w[k]--;
   }
 }
};
A tight(int i,int j) {
    return A{0,10+i,10+j,4,15,5-i,5-j,1,15,5-i,5-j,1,0,i,j,0};
}
void finaltest(){
    // Ordered by the search. Each refutation may be used by later ones.
    for(array<int,5> config:vector<array<int,5>>{
        {2,4,30,8,3},{4,4,30,8,0},{3,4,30,8,4},{3,3,25,9,1}}){
        auto [i,j,w,h,id]=config;
        A t=tight(i,j);
        if(!live.count(code(transform(t),perm4[0])))continue;
        Case q(t);
        Node n;n.n=16;copy(t.begin(),t.end(),n.c.begin());n.init();
        Cell ban{};
        n.ban(q,ban,1,5);
        cout<<"Checking ("<<i<<","<<j<<"), "<<q.list.size()<<" live traces"<<endl;
        width=w;limit=h;root_index=id;
        require(!n.run());
        for(auto& p:perm4)live.erase(code(transform(t),p));
        refresh();
    }
    int count=0;
    for(int i=1;i<=5;i++)for(int j=max(i,6-i);j<=5;j++){
        A t=transform(tight(i,j));
        for(auto& p:perm4)require(!live.count(code(t,p)));
        ++count;
    }
    for(int k=4;k<=8;k++)cout<<"At "<<k<<" labels, "<<calls[k]<<" nodes and "<<work[k]<<" split assignments."<<endl;
    cout<<"All "<<count<<" required tight types excluded."<<endl;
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
        for (int i:{1,2,4,8}) require(base[i]==r);
        Case& c=cases.try_emplace(t,t).first->second;
        if (type=='E') {
            A e=readCells(),in{},out{};
            e[0]=r-transform(e)[0];
            for (int k=0;k<5;k++) {
                int a=readInt(30);
                require((a&15)!=15 && pop(a&15)>=2);
                if (a&16) in[a&15]++; else out[a]++;
            }
            c.exclude(e,in,out);
        } else {
            require(type=='Q');
            A ban{};
            for (int k=0;k<5;k++) {
                int a=readInt(14);
                require(pop(a)>=2);
                ban[a]++;
            }
            c.eliminate(ban);
            ++four;
        }
        ++events;
    }
    require(cin.eof());
    cout<<events-four<<" five-edge exclusions, "<<four<<" quartet eliminations.\n"
        <<checked<<" overlap assignments checked in phase one.\n";
    cout<<dead.size()<<" labeled exclusions, "<<live.size()<<" labeled quartets left."<<endl;
    finaltest();
}
