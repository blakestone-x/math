// Read the one-order residual vectors from transfer.cpp in order, after
// the transformed value maps and true weights. Never sum box counts.
#include <algorithm>
#include <array>
#include <iostream>
#include <stdexcept>
#include <string>
#include <vector>

using namespace std;
using Z=__int128_t;
using U=__uint128_t;
void check(bool ok){if(!ok)throw runtime_error("residual check");}
string str(Z n){check(n>=0);return n<10?string(1,char('0'+n)):str(n/10)+char('0'+n%10);}
Z number(){
    string t;check(bool(cin>>t)&&t.size()<=35);Z n=0;
    for(size_t i=t[0]=='-';i<t.size();++i){char d=t[i];check('0'<=d&&d<='9');n=10*n+(d-'0');}
    return t[0]=='-'?-n:n;
}
struct Row{
    int h,Q;
    Z w[9],v[9],Y,c,t;
    vector<Z> vals;
    long long singles=0;
    void load(){
        check(bool(cin>>h)&&h>=1300&&h<6000);
        for(Z& x:w)x=number();
        Y=number();c=number();
        for(Z& x:v)x=number();
        t=number();
        Q=(Y-1)/w[8];
        check(w[0]==1&&4*w[7]<w[8]&&v[8]>0&&Q<=h&&4*Q>h&&0<t&&t<w[7]);
    }
    bool hit(int i,Z x,int p,int n)const{
        if(x>p*w[i]||x< -n*w[i])return false;
        if(i==0)return true;
        int l=max(-n,int((x-p*w[i-1])/w[i])-1);
        int u=min( p,int((x+n*w[i-1])/w[i])+1);
        for(int j=l;j<=u;++j)
            if(hit(i-1,x-j*w[i],p-max(j,0),n-max(-j,0)))return true;
        return false;
    }
    void add(){
        ++singles;
        Z x=c+Q*v[8];
        for(int i=0;i<8;++i){
            int a;check(bool(cin>>a)&&a>=-h&&a<=2*h);
            x+=a*v[i];
        }
        for(int q=Q;q>=1;--q,x-=v[8]){
            if(x>=Y)continue;
            if(4*x<=h*w[8]||hit(8,x,h,h-1))break;
            check(w[8]<x && x%w[8]%w[7]>t);
            vals.push_back(x);
        }
    }
    void report(){
        if(!singles)return;
        sort(vals.begin(),vals.end());
        vals.erase(unique(vals.begin(),vals.end()),vals.end());
        cout<<h<<' '<<singles<<' '<<vals.size();
        if(!vals.empty()){
            U total=0;
            for(Z x:vals)total+=U(x);
            cout<<' '<<str(vals.front())<<' '<<str(vals.back())
                <<' '<<str(Z(total>>64))<<' '<<str(Z(total&U(~0ULL)));
        }
        cout<<endl;
    }
};
int main(){
    try{
        ios::sync_with_stdio(false);cin.tie(nullptr);
        int n;check(bool(cin>>n)&&1<=n&&n<=6000);
        vector<Row> rows(n);
        for(Row& r:rows)r.load();
        string word,rest;
        int pos=0;
        long long count=0;
        check(bool(cin>>word)&&word=="orders");getline(cin,rest);cout<<word<<rest<<"\n";
        check(bool(cin>>word)&&word=="primary");getline(cin,rest);cout<<word<<rest<<endl;
        while(cin>>word&&word=="point"){
            int h;check(bool(cin>>h));
            while(pos<n&&rows[pos].h<h){rows[pos].report();vector<Z>().swap(rows[pos++].vals);}
            check(pos<n&&rows[pos].h==h);
            rows[pos].add();
            ++count;
        }
        check(word=="individual");
        long long boxes,stated;
        check(bool(cin>>boxes>>word>>stated)&&word=="unresolved"&&stated==count);
        cin>>ws;check(cin.eof());
        for(;pos<n;++pos)rows[pos].report();
        cout<<"individual "<<boxes<<" unresolved "<<stated<<endl;
    }catch(const exception& e){cerr<<e.what()<<endl;return 1;}
}
