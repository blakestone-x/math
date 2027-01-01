#pragma once
#include <bits/stdc++.h>
using namespace std;
using I=int;
using W=uint64_t;
constexpr I lanes=numeric_limits<W>::digits;
static I bits(W x){return int(bit_width(x));}
struct Meter {
    W packed=0, hits=0, misses=0, scalar=0, cells=0, boundaries=0, lazy=0;
    W packet=0, portion=0, forks=0, big=0, checks=0, groups=0, edges=0;
} met;
I Q=16, portion=8, macro=512, radix=4;
// Paged direct addressing. Each coordinate uses a self-terminating string
// of base 2^radix digits, so keys of different shapes use distinct paths.
template<class T> struct Memo {
    vector<int> go;
    vector<T> val;
    int width=0;
    void reset(){width=2<<radix; go.assign(width,0);val.clear();}
    template<class F> const T& get(const W *key,int k,F fn) {
        if(!width)reset();
        int p=0,base=width/2;
        for(int i=0;i<k;++i) {
            W x=key[i];
            do {
                int slot=p+int(x&(base-1)); x>>=radix; if(x)slot+=base;
                if(!x && i+1==k) {
                    if(!go[slot]) {
                        ++met.misses;
                        val.push_back(fn()); go[slot]=int(val.size());
                    } else ++met.hits;
                    return val[go[slot]-1];
                }
                if(!go[slot]){
                    if(go.size()+width>INT_MAX)throw length_error("memo address");
                    go[slot]=int(go.size()); go.resize(go.size()+width);
                }
                p=go[slot];
            }while(x);
        }
        throw logic_error("empty key");
    }
};
struct Block{
    W code=1;
    I n=0,sum=0;
    I len()const{return bits(code)-1;}
    void add(I x){
        assert(x>=0);
        int b=2*bits(W(x)+1)-1;
        assert(b+len()<lanes);
        code=(code<<b)|(W(x)+1);
        ++n;sum+=x;
    }
    vector<I> decode()const {
        vector<I> v;
        int j=len();
        W z=code^(W(1)<<j);
        while(j){
            int b=j-bits(z)+1;
            j-=2*b-1;assert(j>=0);
            v.push_back(int((z>>j)-1)); z&=(W(1)<<j)-1;
        }
        assert(int(v.size())==n);
        return v;
    }
};
struct Result {vector<Block> v; I out=0;};
Memo<Result> cache;
void emit(vector<Block>& v,Block b) {
    if(!b.n)return;
    if(!v.empty() && v.back().len()+b.len()<=Q){
        auto &a=v.back();
        a.code=(a.code<<b.len())|(b.code^(W(1)<<b.len()));
        a.n+=b.n;a.sum+=b.sum;
    }else v.push_back(b);
}
Block single(I x){Block b;b.add(x);return b;}
pair<Block,Block> split(Block b,I k){
    if(!k)return {{},b};
    if(k==b.n)return {b,{}};
    assert(k>0&&k<b.n);
    W key[]={0,b.code,W(k)};
    auto &r=cache.get(key,3,[&](){
        Result p;p.v.resize(2);I i=0;
        for(I x:b.decode())p.v[i++>=k].add(x);
        return p;
    });
    return {r.v[0],r.v[1]};
}
Block reversed(Block b){
    if(b.n<=1)return b;
    W key[]={1,b.code};
    return cache.get(key,2,[&](){
        auto v=b.decode();Block a;
        for(auto i=v.rbegin();i!=v.rend();++i)a.add(*i);
        return Result{{a}};
    }).v[0];
}
struct Seq{
    vector<Block> v;
    I n=0,sum=0;
    void push(Block b){emit(v,b);n+=b.n;sum+=b.sum;}
    void push(I x){push(single(x));}
    void cat(const Seq&s){for(auto b:s.v)push(b);}
    void zero(I k){
        while(k>0){
            I m=min(Q,k);push(Block{(W(1)<<(m+1))-1,m,0});k-=m;
        }
    }
    Seq rev()const{Seq z;for(auto i=v.rbegin();i!=v.rend();++i)z.push(reversed(*i));return z;}
    vector<I> unpack()const{
        vector<I> x;
        for(auto b:v){auto a=b.decode();x.insert(x.end(),a.begin(),a.end());}
        return x;
    }
};
Seq zero(I k){Seq z;z.zero(k);return z;}
Seq one(I x){Seq z;z.push(x);return z;}
struct Cursor{
    const Seq &s;size_t i=0;Block a;
    Cursor(const Seq &s):s(s){next();}
    void next(){a=i<s.v.size()?s.v[i++]:Block{};}
    Block take(I m){
        auto [b,c]=split(a,m);a=c;if(!a.n)next();return b;
    }
    Seq read(I k){
        Seq r;
        while(k>0){assert(a.n);I m=min(k,a.n);r.push(take(m));k-=m;}
        return r;
    }
};
Seq cut(const Seq &s,I l,I h){
    assert(0<=l&&l<=h&&h<=s.n);
    Cursor c(s);c.read(l);return c.read(h-l);
}
enum Op { ADD=2,SUB,PAY };
Seq combine(const Seq&x,const Seq&y,Op op,I &carry){
    assert(x.n==y.n);
    Seq z;Cursor a(x),b(y);
    while(a.a.n){
        ++met.packed;
        I m=min(a.a.n,b.a.n);
        Block u=a.take(m),v=b.take(m);
        if(op==PAY && carry>=u.sum){
            carry+=v.sum-u.sum;z.zero(m);continue;
        }
        if(m==1){
            ++met.scalar;
            if(op==PAY){I d=u.sum-v.sum-carry;z.push(max(d,0));carry=max(-d,0);}
            else z.push(op==ADD?u.sum+v.sum:u.sum-v.sum);
            continue;
        }
        W key[]={W(op),u.code,v.code,W(carry)};
        const auto &r=cache.get(key,4,[&](){
            auto p=u.decode(),q=v.decode();Result r;r.out=carry;
            for(int i=0;i<m;i++){
                I d=p[i]+(op==ADD?q[i]:-q[i]);
                if(op==PAY){
                    d-=r.out;r.out=max(-d,0);d=max(d,0);
                }
                emit(r.v,single(d));
            }
            return r;
        });
        for(auto t:r.v)z.push(t);
        carry=r.out;
    }
    return z;
}
Seq operator+(const Seq&a,const Seq&b){I t=0;return combine(a,b,ADD,t);}
Seq operator-(const Seq&a,const Seq&b){I t=0;return combine(a,b,SUB,t);}
Seq pay(const Seq&a,const Seq&b,I&c,bool down){
    if(!down)return combine(a,b,PAY,c);
    return combine(a.rev(),b.rev(),PAY,c).rev();
}
// A sequence of fills and erasures restricted to a continuous subinterval.
struct Tag { I f=0,delta=0;
    Tag part(I redBefore,I whiteBefore,I redAfter,I whiteAfter,I red,I white)const{
        auto at=[&](I r,I w){return min({f,delta+red-r,w});};
        I a=at(redBefore,whiteBefore),b=at(redAfter,whiteAfter);
        (void)white;
        assert(f>=a && f>=b);
        return {f-a,b-a};
    }
};
struct Colors{
    Seq r,w;
    void cat(const Colors& b){r.cat(b.r);w.cat(b.w);}
    void tag(Tag t){
        if(!t.f&&!t.delta)return;
        Seq d=r+w,z=zero(r.n);
        I c=t.f,goal=r.sum+t.delta;
        assert(goal>=0&&goal<=d.sum&&t.f>=t.delta);
        auto white=pay(w,z,c,false);auto red=d-white;c=red.sum-goal;
        assert(c>=0);
        r=pay(red,z,c,true);w=d-r;
    }
};
Colors red(const Seq&d){return {d,zero(d.n)};}
Colors cut(const Colors&d,I l,I h){return {cut(d.r,l,h),cut(d.w,l,h)};}

