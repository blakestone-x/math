// Reproduce the unlabelled seven-row census in ../catalog.cpp.
// Columns are masks of the rows containing individual points.
#pragma once
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <map>
#include <set>
#include <string>
#include <unordered_map>
#include <vector>
using namespace std;

using Rows = array<unsigned,7>;
int size_of(unsigned v) {
    int count=0;
    while (v) { ++count; v &= v-1; }
    return count;
}

namespace census {
using Columns=vector<int>;
vector<Rows> list;
set<string> seen[8];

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
    Rows r{};
    for (unsigned k=0;k<columns.size();++k) {
        assert(size_of(columns[k])>=3);
        for (int i=0;i<7;++i) if (columns[k]>>i&1) r[i]|=1u<<k;
    }
    for (int i=0;i<7;++i) {
        assert(size_of(r[i])==6);
        for (int j=0;j<i;++j)
            assert(size_of(r[i]&r[j])==3 || size_of(r[i]&r[j])==4);
    }
    list.push_back(r);
}
void extend(const Columns& columns,int depth) {
    if (depth==7) {record(columns);return;}
    int n=int(columns.size());
    for (int mask=0;mask<(1<<n);mask++) {
        int added=6-size_of(mask);
        if (added<0 || n+added>11 || (depth>=5 && added)) continue;
        // Equal columns can be exchanged. Choose an initial segment
        // in every equal group when appending the new row.
        bool ok=true;
        for (int k=0;k<n;k++) {
            if (mask>>k&1) {
                if (k && columns[k]==columns[k-1] && !(mask>>(k-1)&1)) ok=false;
            } else if (size_of(columns[k])+6-depth<3) ok=false;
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
        for (int m:next) deficit+=max(0,3-size_of(m));
        if (deficit>6*(6-depth)) continue;
        if (seen[depth+1].insert(canonical(next,depth+1)).second)
            extend(next,depth+1);
    }
}

void build() {
    extend({},0);
    assert(list.size()==2784);
    cout<<"Initial projection classes "<<list.size()<<endl;
}
}
