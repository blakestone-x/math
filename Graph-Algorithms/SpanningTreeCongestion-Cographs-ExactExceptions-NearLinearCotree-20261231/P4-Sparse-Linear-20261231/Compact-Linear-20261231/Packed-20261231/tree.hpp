#pragma once
#include "frame.hpp"
// Fixed coordinate tiles, variable number of packed words per tile.
// The tree touches a whole tile only at a boundary or in a scanned window.
struct Big {
    struct Node {I r=0,w=0;Tag t;};
    I lo,hi,m;
    vector<Node> a;
    vector<Colors> blocks;
    Big(I l,const Colors&c):lo(l),hi(l+c.r.n),m((c.r.n+Q-1)/Q),a(4*m+4),blocks(m){
        Cursor r(c.r),w(c.w);
        for(I i=0;i<m;i++){
            I n=min(Q,hi-lo-i*Q);blocks[i]={r.read(n),w.read(n)};
        }
        init(1,0,m);
    }
    void init(I p,I l,I h){
        if(h-l==1){save(p,l);return;}
        I k=(h+l)/2;init(2*p,l,k);init(2*p+1,k,h);pull(p);
    }
    void save(I p,I l){a[p]={blocks[l].r.sum,blocks[l].w.sum,{}};}
    void pull(I p){a[p]={a[2*p].r+a[2*p+1].r,a[2*p].w+a[2*p+1].w,{}};}
    void apply(I p,Tag t){
        if(!t.f&&!t.delta)return;
        ++met.lazy;
        auto &u=a[p];u.r+=t.delta;u.w-=t.delta;
        assert(u.r>=0&&u.w>=0);
        u.t.f+=t.f;u.t.delta+=t.delta;
    }
    void push(I p,I l,I h){
        auto &u=a[p];Tag t=u.t;
        if(!t.f&&!t.delta)return;
        if(h-l==1)blocks[l].tag(t);
        else {
            auto x=a[2*p],y=a[2*p+1];
            apply(2*p,t.part(0,0,x.r,x.w,x.r+y.r,x.w+y.w));
            apply(2*p+1,t.part(x.r,x.w,x.r+y.r,x.w+y.w,x.r+y.r,x.w+y.w));
        }
        u.t={};
    }
    enum Mode{SUM,READ,WRITE,PAINT};
    struct Visit{
        Mode op;
        I l,h,r=0,w=0;
        Colors c;
        Cursor* cr=nullptr;
        Cursor* cw=nullptr;
        Tag t;
        I R=0,Wt=0;
        Visit(Mode mode,I l,I h):op(mode),l(l),h(h){}
        Tag take(I x,I y){
            auto z=t.part(r,w,r+x,w+y,R,Wt);r+=x;w+=y;return z;
        }
    };
    void visit(I p,I l,I h,Visit&v){
        const I s=lo+l*Q,e=min(hi,lo+h*Q);
        if(v.l>=e||v.h<=s)return;
        ++met.boundaries;
        if(v.l<=s&&e<=v.h){
            if(v.op==SUM){v.r+=a[p].r;v.w+=a[p].w;return;}
            if(v.op==PAINT){apply(p,v.take(a[p].r,a[p].w));return;}
        }
        push(p,l,h);
        if(h-l>1){
            I k=(l+h)/2;visit(2*p,l,k,v);visit(2*p+1,k,h,v);pull(p);
        }else{
            I i=max(v.l,s)-s,j=min(v.h,e)-s;
            auto &b=blocks[l];
            auto z=cut(b,i,j);
            if(v.op==SUM){v.r+=z.r.sum;v.w+=z.w.sum;return;}
            if(v.op==READ){v.c.cat(z);return;}
            if(v.op==WRITE)z={v.cr->read(j-i),v.cw->read(j-i)};
            else z.tag(v.take(z.r.sum,z.w.sum));
            auto u=cut(b,0,i);u.cat(z);u.cat(cut(b,j,e-s));b=move(u);save(p,l);
        }
    }
    Frame down(const Ranges&span){
        Frame f(span);
        for(auto &b:f.v){
            Visit v(b.hole?SUM:READ,b.a,b.b);visit(1,0,m,v);
            if(b.hole)b.col={one(v.r),one(v.w)};
            else if(v.c.r.n)f.set(max(lo,b.a),v.c);
        }
        return f;
    }
    void lift(const Frame&f){
        for(auto &b:f.v){
            I l=max(lo,b.a),h=min(hi,b.b);
            if(l>=h)continue;
            if(b.hole){
                Visit z(SUM,l,h);visit(1,0,m,z);
                Visit v(PAINT,l,h);
                v.t={b.fills,b.col.r.sum-z.r};v.R=z.r;v.Wt=z.w;
                assert(b.col.w.sum==z.w-v.t.delta);
                if(v.t.f||v.t.delta)visit(1,0,m,v);
            }else{
                Visit v(WRITE,l,h);
                Cursor r(b.col.r),w(b.col.w);r.read(l-b.a);w.read(l-b.a);
                v.cr=&r;v.cw=&w;
                visit(1,0,m,v);
            }
        }
    }
    Seq totals(){
        Visit v(READ,lo,hi);visit(1,0,m,v);return v.c.r+v.c.w;
    }
};
// Large-path / small-region interface. Keep excess separately for both colors.
struct Clip{
    vector<Colors> extra;
    Clip(Frame&f,I b){
        for(auto &e:f.v){
            auto shorten=[&](Seq&s){
                Seq u,x;
                for(I n:s.unpack()){
                    ++met.cells;
                    I y=min(n,8*b+4);u.push(y);x.push(n-y);
                }
                s=move(u);return x;
            };
            extra.push_back({shorten(e.col.r),shorten(e.col.w)});
        }
    }
    void undo(Frame&f){
        for(size_t i=0;i<f.v.size();++i){
            auto &c=f.v[i].col;c={c.r+extra[i].r,c.w+extra[i].w};
        }
    }
};

