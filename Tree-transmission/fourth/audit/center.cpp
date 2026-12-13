// Independent unrooted census. Build branch multisets at the centroid(s).
// Compute distances as each vertex is added. C++17 standard library.
#include <algorithm>
#include <array>
#include <cstdlib>
#include <iostream>
#include <map>
#include <stdexcept>
#include <vector>
#include <string>

using namespace std;
constexpr int limit=20;
struct Branch{int size; vector<int> children;};
vector<Branch> db;
int d[limit][limit], deg[limit], order;
struct Tree {
    int vertices=0;
    int add(int parent){
        int v=vertices++;
        deg[v]=0;
        if(v){
            ++deg[parent]; ++deg[v];
            for(int j=0;j<v;++j) d[v][j]=d[j][v]=1+d[parent][j];
        }
        return v;
    }
    void append(int u,int id) {
        int v=add(u);
        for(int c:db[id].children) append(v,c);
    }
};
map<int,vector<string>,greater<int>> levels;
int countAll, outside, upper[limit],path[limit];
void process(Tree tree){
    if(tree.vertices!=order)throw logic_error("bad order");
    ++countAll;
    int score=0, t[limit]={};
    vector<int> fork;
    for(int i=0;i<order;++i) {
        for(int j=0;j<order;++j) t[i]+=d[i][j];
        if(deg[i]>2) fork.push_back(i);
        for(int j=0;j<i;++j) score+=abs(t[i]-t[j]);
    }
    bool unit=false;
    string kind=fork.empty()?"P":"multiple";
    if(fork.size()==1){
        vector<int> arm;
        for(int j=0;j<order;++j) if(deg[j]==1)arm.push_back(d[j][fork[0]]);
        sort(arm.begin(),arm.end());
        unit=arm.size()==3 && arm[0]==1;
        kind="";
        for(int a:arm)kind+=(kind.empty()?"":",")+to_string(a);
    }
    if(order==6 && fork.size()==2)kind="double-star";
    auto pos=levels.find(score);
    if(levels.size()<4 || pos!=levels.end() || score>levels.rbegin()->first){
        levels[score].push_back(kind);
        if(levels.size()>4)levels.erase(prev(levels.end()));
    }
    sort(t,t+order);
    if(!fork.empty() && !unit) outside=max(outside,score);
    for(int j=0,u=0;j<order/2;++j) {
        u+=t[order-1-j]-t[j];
        if(fork.empty())path[j]=u;
        else if(!unit)upper[j]=max(upper[j],u);
    }
}

// A sorted multiset of child IDs gives each rooted tree exactly once.
template<class Visitor>
void multisets(int left,int first,int cap,vector<int>& parts,const Visitor& use) {
    if(left==0){use(parts);return;}
    for(int i=first; i<int(db.size()) && db[i].size<=min(left,cap); ++i){
        int size=db[i].size;
        parts.push_back(i);
        multisets(left-size,i,cap,parts,use);
        parts.pop_back();
    }
}

int main(){
    vector<int> parts;
    for(int n=1;n<=limit/2;++n)
        multisets(n-1,0,n-1,parts,[&](const auto& p){db.push_back({n,p});});
    int total=0;
    for(order=1; order<=limit; ++order){
        countAll=outside=0;
        levels.clear(); fill(upper,upper+limit,0);
        multisets(order-1,0,(order-1)/2,parts,[](const auto& a){
            Tree g; g.add(-1);
            for(int id:a)g.append(0,id);
            process(g);
        });
        if(order%2==0){
            for(int i=0; i<int(db.size()); ++i)if(2*db[i].size==order)
            for(int j=i; j<int(db.size()) && 2*db[j].size==order; ++j) {
                Tree g;g.append(-1,i);g.append(0,j);process(g);
            }
        }
        total+=countAll;
        cout<<"n="<<order<<" count="<<countAll;
        if(levels.size()==4){
            auto& [val,winners]=*levels.rbegin();
            sort(winners.begin(),winners.end());
            cout<<" fourth="<<val;
            for(auto &s:winners)cout<<" ("<<s<<")";
            cout<<" best-outside="<<outside;
        }
        if(order>=12){
            cout<<" gaps";
            for(int j=0;j<order/2;++j)cout<<' '<<path[j]-upper[j];
        }
        cout<<'\n';
    }
    cout<<"Total trees "<<total<<"\n";
}
