// C++17, complete enumeration on Fairfax-Ball's G9 (graph6 HCQTaXi).
// Four bits per coordinate suffice through size 15. No threshold assumptions.
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <string>
#include <unordered_set>
#include <utility>
#include <vector>
using namespace std;
using Code = uint64_t;
using Layer = unordered_set<Code>;
const string g6 = "HCQTaXi";
vector<pair<int,int>> arcs;
array<int,9> c{};
Code unit(int i) { return Code(1) << (4*i); }
int main() {
  int k=0;
  for (int j=1;j<9;j++) for (int i=0;i<j;i++,k++) {
    if ((g6[1+k/6]-63) & (1<<(5-k%6))) {
      if (!arcs.empty()) cout << " ";
      cout << i << "-" << j;
      arcs.emplace_back(i,j);
      arcs.emplace_back(j,i);
    }
  }
  cout << "\n";
  assert(arcs.size()==28);
  Layer stackBad, clearBad;
  cout << "size total restricted stackBad stackBadRestricted clearBad clearBadRestricted\n";
  for (int t=1;t<=15;t++) {
    Layer s,b;
    int total=0, restricted=0, rs=0, rb=0;
    auto visit = [&](auto&& self, int i, int left, int heavy, int occupied, Code code) -> void {
      if (i<9) {
        for(int x=(i==8?left:0);x<=left;x++) {
          c[i]=x;
          self(self,i+1,left-x,heavy+(x>=2),occupied+(x>0),code+x*unit(i));
        }
        return;
      }
      ++total;
      bool as=heavy<=1;
      restricted+=as;
      bool noStack=occupied>1, noClear=t>1;
      for(auto [u,v]: arcs) {
        if(c[u]<2) continue;
        Code y=code-2*unit(u)+unit(v);
        noStack &= stackBad.count(y)!=0;
        noClear &= clearBad.count(y)!=0;
        if (!noClear) break;
      }
      assert(!noStack||noClear);
      if(noStack) { s.insert(code); rs+=as; }
      if(noClear) { b.insert(code); rb+=as; }
      if(t>=14 && noClear) {
        cout << "obstruction";
        for(int x:c) cout << " " << x;
        cout << "\n";
      }
    };
    visit(visit,0,t,0,0,0);
    cout<<t<<" "<<total<<" "<<restricted<<" "<<s.size()<<" "<<rs<<" "<<b.size()<<" "<<rb<<"\n";
    if(t==13) assert(rs>0);
    if(t==14) assert(s==b && s.size()==2 && !rb);
    if(t==15) assert(total==490314 && b.empty());
    stackBad.swap(s); clearBad.swap(b);
  }
}
