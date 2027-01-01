#include "solver.hpp"
static mt19937 rng(81203);
int pick(int m){return int(rng()%m);}
Seq pack(const vector<I>&a){Seq z;for(int i:a)z.push(i);return z;}
void streams(){
    for(int trial=0;trial<4000;trial++){
        int n=1+pick(100);
        vector<int> a(n),b(n),s(n);
        for(int i=0;i<n;i++){
            a[i]=pick(pick(4)?5:50000);
            b[i]=pick(pick(4)?5:50000);
            s[i]=a[i]+b[i];
        }
        auto A=pack(a),B=pack(b);
        assert((A+B).unpack()==s);
        assert((pack(s)-B).unpack()==a);
        assert(A.rev().rev().unpack()==a);
        for(bool down:{true,false}){
            int carry=pick(60),c=carry;
            auto r=pay(A,B,c,down).unpack();
            for(int i=0;i<n;i++){
                int j=down?n-1-i:i;
                int z=a[j]-carry-b[j];
                assert(r[j]==max(z,0));carry=max(0,-z);
            }
            assert(c==carry);
        }
    }
}
// Random hidden-gap histories on a large color state with many large spikes.
// Read back without forcing a full push between every pair of updates.
void tags(){
    N=1503;vector<int> r(N),w(N);
    for(int i=0;i<N;i++){
        r[i]=pick(pick(5)?4:10000);
        w[i]=pick(pick(5)?4:10000);
    }
    Big b(0,{pack(r),pack(w)});
    for(int j=1;j<=3000;j++){
        int l=pick(N-1),h=l+1+pick(N-l);
        Ranges views;
        if(l)views.emplace_back(l-1,l);
        if(h<N)views.emplace_back(h,h+1);
        auto f=b.down(views);
        Clip clip(f,300);
        for(auto &e:f.v)if(e.hole&&e.a==l&&e.b==h){
            for(int t=0;t<5;t++){
                bool fill=pick(2);
                int a=pick(100);
                int left=a;
                for(int i=0;i<h-l&&left;i++){
                    int k=fill?l+i:h-1-i;
                    int x=min(left,fill?w[k]:r[k]);
                    left-=x;r[k]+=fill?x:-x;w[k]+=fill?-x:x;
                }
                a-=left;
                e.apply(fill?Tag{a,a}:Tag{0,-a});
            }
        }
        clip.undo(f);b.lift(f);
        if(j%30==0){
            auto z=b.down({{0,N}});
            assert(z.v[0].col.r.unpack()==r&&z.v[0].col.w.unpack()==w);
        }
    }
    assert(met.lazy>1000);
}
int main(){
    for(auto q:{6,12,20}){
        Q=q;cache.reset();met={};streams();tags();
        cout<<"Q "<<q<<" streams 4000 gap batches 3000 lazy "<<met.lazy<<" scans "<<met.packed<<" hits "<<met.hits<<" misses "<<met.misses<<endl;
    }
}
