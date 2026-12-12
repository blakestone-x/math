// Enumerate the seven projected six-sets up to row and point permutations.
// Each column is the membership mask of one used point.
#include <algorithm>
#include <array>
#include <iostream>
#include <map>
#include <set>
#include <stdexcept>
#include <string>
#include <utility>
#include <vector>
using namespace std;

int weight(int x) { return x == 0 ? 0 : 1 + weight(x & (x-1)); }
using Columns = vector<int>;
set<string> seen[8];
map<int,int> sizes;
vector<pair<int,int>> graphs;

string canonical(const Columns& columns,int rows) {
    array<int,7> p{0,1,2,3,4,5,6};
    string best(12,char(127));
    do {
        string s;
        for (int m:columns) {
            int v=0;
            for (int j=0;j<rows;j++) v|=((m>>p[j])&1)<<j;
            s+=char(v);
        }
        sort(s.begin(),s.end());
        if (s<best) best=s;
    } while (next_permutation(p.begin(),p.begin()+rows));
    return best;
}

void record(const Columns& columns) {
    int pairs[7][7]={};
    for (int m:columns) {
        if (weight(m)<3) throw logic_error("degree");
        for(int i=0;i<7;i++) if (m>>i&1)
            for (int j=0;j<7;j++) pairs[i][j]+=(m>>j)&1;
    }
    for (int i=0;i<7;i++) {
        if (pairs[i][i]!=6) throw logic_error("row");
        for (int j=0;j<i;j++)
            if (pairs[i][j]<3 || pairs[i][j]>4) throw logic_error("pair");
    }
    sizes[columns.size()]++;
    // An edge records overlap four. With only (3,4) allowed the partner
    // on the other anchor must realize the complement, up to relabeling.
    array<int,7> p{0,1,2,3,4,5,6};
    constexpr int all=(1<<21)-1;
    int low=all,high=0;
    do {
        int m=0;
        for (int i=0;i<7;i++) for (int j=0;j<i;j++)
            m=2*m+pairs[p[i]][p[j]]-3;
        low=min(low,m);
        high=max(high,m);
    } while (next_permutation(p.begin(),p.end()));
    graphs.emplace_back(low,all-high);
}

void extend(const Columns& columns,int depth) {
    if (depth==7) {record(columns);return;}
    int n=int(columns.size());
    for (int mask=0;mask<(1<<n);mask++) {
        int added=6-weight(mask);
        if (added<0 || n+added>11 || (depth>=5 && added)) continue;
        // Equal columns can be exchanged. Choose an initial segment
        // in every equal group when appending the new row.
        bool ok=true;
        for (int k=0;k<n;k++) {
            if (mask>>k&1) {
                if (k && columns[k]==columns[k-1] && !(mask>>(k-1)&1)) ok=false;
            } else if (weight(columns[k])+6-depth<3) ok=false;
        }
        if (!ok) continue;
        for (int i=0;i<depth;i++) {
            int common=0;
            for (int k=0;k<n;k++) if (mask>>k&1) common+=(columns[k]>>i)&1;
            if (common<3 || common>4) {ok=false;break;}
        }
        if (!ok) continue;
        Columns next=columns;
        for (int k=0;k<n;k++) if (mask>>k&1) next[k]|=1<<depth;
        next.resize(n+added,1<<depth);
        sort(next.begin(),next.end());
        int deficit=0;
        for (int m:next) deficit+=max(0,3-weight(m));
        if (deficit>6*(6-depth)) continue;
        if (seen[depth+1].insert(canonical(next,depth+1)).second)
            extend(next,depth+1);
    }
}

int main() {
    extend({},0);
    for (int i=1;i<=7;i++)
        cout<<"Rows "<<i<<", partial classes "<<seen[i].size()<<'\n';
    for (auto [n,k]:sizes)
        cout<<"Support "<<n<<", complete classes "<<k<<'\n';
    set<int> types,matched;
    for (auto [g,h]:graphs) types.insert(g);
    int count=0;
    for (auto [g,h]:graphs) if (types.count(h)) {matched.insert(g);count++;}
    cout<<"Overlap graphs "<<types.size()<<'\n'
        <<"Overlap graphs admitting a complementary graph "<<matched.size()<<'\n'
        <<"Classes admitting a partner using only (3,4) "<<count<<'\n';
}
