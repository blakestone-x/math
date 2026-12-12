// Build a ternary template with pairwise incompatible 31-windows.
// Usage: ./construct WIDTH FREE OFFSET-MASK SEED [output-path]
#include <algorithm>
#include <array>
#include <cstdint>
#include <cstdlib>
#include <fstream>
#include <iostream>
#include <stdexcept>
#include <string>
#include <vector>
using namespace std;
using word=uint32_t;
const int N=10080, k=31, step=840, m=98;
const word low=(word(1)<<k)-1;
word state;
word random32(){
    state^=state<<13;
    state^=state>>17;
    return state^=state<<5;
}
struct Window{word x,mask;};
Window advance_one(Window w, char c){
    return {((w.x<<1)|(c=='1'))&low,((w.mask<<1)|(c=='0'||c=='1'))&low};
}
bool compatible(Window a, Window b){return !((a.x^b.x)&a.mask&b.mask);}
vector<Window> seen;
string out;
Window tail{0,0};
bool add(const string& part){
    Window temp=tail;
    auto prev=seen.size();
    size_t i=out.size();
    for(char c:part){
        temp=advance_one(temp,c);
        if (++i<k) continue;
        for (auto old:seen) if(compatible(old,temp)){
            seen.resize(prev);return false;
        }
        seen.push_back(temp);
    }
    tail=temp; out+=part;return true;
}
void reset(){seen.clear();out.clear();tail={0,0};}
string fixed_part(int len,bool core){
    string s;
    for(int i=0;i<len;++i) s+=char('0'+(random32()>>31));
    if(core)s.replace(m-3,7,"010*110");
    return s;
}
bool append_fixed(int len,bool core=false){
    for(int i=0;i<100;++i)if(add(fixed_part(len,core)))return true;
    return len==0;
}
int main(int argc,char** argv){
    if(argc<5)return 2;
    int width=stoi(argv[1]),r=stoi(argv[2]),wild=stoi(argv[3]);
    int seed=stoi(argv[4]); state=seed;
    if(__builtin_popcount((unsigned)wild)!=r || wild>=1<<width || !state)throw runtime_error("parameters");
    vector<string> options;
    for(int j=0;j<1<<width;++j)if(!(j&wild)){
        string a;
        for(int i=0;i<width;++i)a+=wild>>i&1?'?':char('0'+(j>>i&1));
        bool good=true;
        for (int d=1;d<=4;++d) {
            bool mismatch=false;
            for(int u=d;u<width;++u)
                mismatch|=a[u]!='?'&&a[u-d]!='?'&&a[u]!=a[u-d];
            good&=mismatch;
        }
        if(good)options.push_back(a);
    }

    struct Piece { int n,kind; };  // kind 0 = fixed, 1 = marker, 2 = core
    vector<Piece> plan;
    int origin=0;
    for(int site=1;site<=12;++site){
        int end=site==12?N:site*step-m;
        int gap=end-origin;
        if(gap%width)plan.push_back({gap%width,0});
        for(int i=0;i<gap/width;++i)plan.push_back({width,1});
        if(site!=12)plan.push_back({2*m+1,2});
        origin=end+2*m+1;
    }
    int calls=0;
    auto search=[&](auto &&self,int i,int blocks,int skipped)->bool{
        if(i==(int)plan.size()){
            cout<<width<<" "<<r<<" "<<wild<<" "<<seed<<" "<<options.size()<<" "<<blocks<<" "<<skipped<<" "<<blocks*r<<" "<<calls<<endl;
            if(argc>5) ofstream(argv[5])<<out<<"\n";
            return true;
        }
        if(++calls>20000)return false;
        auto [n,kind]=plan[i];
        Window last=tail;
        auto pos=out.size(),before=seen.size();
        int tried=0,total=kind==1?options.size():0;
        vector<string> order=kind==1?options:vector<string>{};
        for(int t=0;t<total+50 && tried<6 && calls<=20000;++t){
            if(t<total)swap(order[t],order[t+random32()%(total-t)]);
            string choice=t<total?order[t]:fixed_part(n,kind==2);
            if(!add(choice))continue;
            ++tried;
            if(self(self,i+1,blocks+(t<total),skipped+(kind==1 && t>=total)))return true;
            seen.resize(before);tail=last;out.resize(pos);
        }
        return false;
    };
    if(search(search,0,0,0))return 0;
    cerr<<"construction failed "<<width<<" "<<r<<" "<<wild<<endl;
    return 1;
}
