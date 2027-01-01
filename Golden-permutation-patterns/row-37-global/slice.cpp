// Slice the row-34 maximum-anchored exact/upper-bound counter at the second-largest label.
// Same code base, with memory reduced by a factor of two.
#define OMIT_SCORE_MAIN
#include "score.cpp"

struct Slices : Walker<Dense,true>{
    using Base=Walker<Dense,true>;
    U K,keep;
    bool included;
    Slices(const Word& w,Dense& D,bool include,int width): Base(w,width,D),
            K(top/2),keep(K-1),included(include) {}
    void extend(U d,U yes,U done,int depth,int i){
        U options=lower&~bit(i);
        for(int a=depth-1;a>=0 && options;--a)
            options&=region[target[a]][dir[source[a]][i]];
        while(options){
            int j=take(options);
            U add=d|zone[i][j];
            if(!allowed(add))continue;
            source[depth]=i;target[depth]=j;
            step(add,yes|bit(i),done,depth+1);
        }
    }
    void step(U d,U yes,U done,int depth){
        visits++;
        // A required second-highest donor must enter on the first
        // encounter with its bit. It cannot be used as a fixed point
        // inside a swept interval.
        if(included && (d&K) && !(yes&K)){
            if(lower&K)extend(d,yes,done|K,depth,n-2);
            return;
        }
        cover.add(yes&keep,d&~yes&keep);
        U rem=d&lower&~done&keep;
        while(rem){
            int i=take(rem);
            done|=bit(i);
            extend(d,yes,done,depth,i);
        }
    }
    U run(){
        for(int z=1;z<n;z++){
            if(!included && z==n-2)continue;
            lower=below(z);
            permitted=below(z==n-1?n:n-1);
            if(included && z<n-2)permitted&=~K;
            for(int j=0;j<z;j++){
                U d=zone[z][j];if(!allowed(d))continue;
                source[0]=z;target[0]=j;
                step(d,bit(z),bit(z),1);
            }
        }
        return cover.survivors();
    }
};
pair<U,U> solve(const Word& w,bool record,int width=0){
    U total=0,steps=0;
    int n=int(w.size());
    Word v=w;
    sort(v.begin(),v.end());
    if(n<2||n>37)throw runtime_error("bad length");
    for(int j=0;j<n;j++)if(v[j]!=j+1)throw runtime_error("bad word");
    for(bool include:{false,true}){
        Dense d(n-2);
        Slices s(w,d,include,width ? width : n-1);
        U m=s.run();
        if(record)cout<<include<<" "<<m<<" "<<s.visits<<endl;
        total+=m;steps+=s.visits;
    }
    return {total,steps};
}
int main(int argc,char**argv){
    if(argc>1){
        int h=0,first=1;
        if(string(argv[1])=="cap"){
            if(argc<5)throw invalid_argument("cap h w1 ... wn");
            h=stoi(argv[2]);first=3;
            if(h<1||h>=argc-first)throw invalid_argument("cap out of range");
        }
        Word w;for(int j=first;j<argc;j++)w.push_back(stoi(argv[j]));
        auto [m,c]=solve(w,true,h); cout<<"total "<<m<<" "<<c<<endl;
        return 0;
    }
    int tested=0;
    mt19937 gen(1772);
    for(int j=2;j<=23;j++){
        Word w(j);iota(w.begin(),w.end(),1);
        auto check=[&]{
            auto [m,c]=solve(w,false);
            Dense d(j-1);U full=Walker<Dense,false>(w,j-1,d).run();
            if(m!=full||(j<15&&m!=direct(w)))throw runtime_error("counter mismatch");
            Dense q(j-1);
            int h=max(1,2*j/3);
            U up=Walker<Dense,true>(w,h,q).run();
            if(up<m||solve(w,false,h).first!=up)throw runtime_error("cap mismatch");
            tested++;
        };
        if(j<=6){do{check();}while(next_permutation(w.begin(),w.end()));}
        else for(int i=0;i<(j<16?40:8);i++){shuffle(w.begin(),w.end(),gen);check();}
    }
    cout<<"PASS "<<tested<<endl;
    return 0;
}
