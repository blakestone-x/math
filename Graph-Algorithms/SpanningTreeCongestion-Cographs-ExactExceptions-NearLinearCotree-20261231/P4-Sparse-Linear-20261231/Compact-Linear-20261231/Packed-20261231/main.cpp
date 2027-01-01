#include "replay.hpp"
int main(int argc,char**argv)try{
    ios::sync_with_stdio(false);cin.tie(nullptr);
    bool stats=false,force=false,threshold=false;
    for(int i=1;i<argc;i++){
        string a=argv[i];
        if(a=="--stats")stats=true;
        else if(a=="--force")force=true;
        else if(a=="--threshold")threshold=true;
        else throw invalid_argument("bad argument");
    }
    string line;
    while(getline(cin,line)){
        if(line.empty())continue;
        met={};
        I s=0,k=0;
        if(threshold){
            auto pos=line.find(':');
            if(pos==string::npos||!(istringstream(line.substr(0,pos))>>s>>k)||s<1||s>1000000||(s&(s-1))||k<0||k>200000000)
                throw invalid_argument("scale limit : graph");
            line.erase(0,pos+1);
        }
        Engine e(line);
        I w=bits(e.n+1);
        Q=force?6:max(12,w/64);
        portion=force?2:max(8,I(bit_floor(unsigned(w/128))));
        radix=max(4,w/128);
        I G=force?4:max(portion,I(bit_floor(unsigned(w*w/16))));
        macro=force?4:max(G,max(64,w*w*w*w/1024));
        cache.reset();microTable.reset();
        if(threshold){
            e.build(s);e.setup(s);cout<<int(e.yes(k))<<'\n';
        }else{
            Tree t;
            I val;
            if(!e.direct(val,t)){
                I p=e.optimize(G);val=max(e.D,p-2);
                t=Replay(e,p).run();
            }
            if(I(t.size())!=e.n-1)throw logic_error("tree size");
            cout<<val;
            for(auto [x,y]:t)cout<<' '<<x<<' '<<y;
            cout<<'\n';
        }
        if(stats)cerr<<e.n<<' '<<met.checks<<' '<<met.packed<<' '<<met.hits<<' '<<met.misses
          <<' '<<met.scalar<<' '<<met.cells<<' '<<met.boundaries<<' '<<met.lazy<<' '<<met.packet
          <<' '<<met.portion<<' '<<met.forks<<' '<<met.big<<' '<<met.groups<<' '<<met.edges<<'\n';
    }
    return 0;
}catch(const exception&ex){cerr<<ex.what()<<'\n';return 1;}
