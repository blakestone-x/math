#pragma once
#include "stream.hpp"
// Cost domain [0,N). Supports above it act at the last position.
I N,T;
using Span=pair<I,I>;
using Ranges=vector<Span>;
Ranges windows(I p,I h,I b,I g){
    Ranges v,u;
    auto put=[&](I a,I z){
        a=max(0,a);z=min(N,z);
        if(a<z)v.emplace_back(a,z);
    };
    auto both=[&](I a,I z){
        put(a,z);put(T-z+1,T-a+1);
    };
    both(p/g,(p+b-1)/g+1);both((h-b+1)/g,h/g+1);
    sort(v.begin(),v.end());
    for(auto [a,z]:v){
        if(!u.empty()&&u.back().second>=a)u.back().second=max(u.back().second,z);
        else u.emplace_back(a,z);
    }
    return u;
}
struct Band{
    I a,b;bool hole;
    Colors col;
    I fills=0;
    void apply(Tag t){
        if(hole){fills+=t.f;col={one(col.r.sum+t.delta),one(col.w.sum-t.delta)};}
        else col.tag(t);
    }
};
struct Frame{
    vector<Band> v;
    Frame()=default;
    explicit Frame(const Ranges&u){
        I j=0;
        auto add=[&](I a,I b,bool gap){
            if(a<b)v.push_back({a,b,gap,red(zero(gap?1:b-a))});
        };
        for(auto [a,b]:u){add(j,a,true);add(a,b,false);j=b;}
        add(j,N,true);
    }
    Band& site(I a,I b){
        for(auto &e:v)if(e.a<=a&&b<=e.b&&!e.hole)return e;
        throw logic_error("unexposed site");
    }
    void set(I a,const Colors& z){
        if(!z.r.n)return;
        auto &e=site(a,a+z.r.n);
        auto c=cut(e.col,0,a-e.a);c.cat(z);c.cat(cut(e.col,a-e.a+z.r.n,e.b-e.a));e.col=move(c);
    }
    void add(I a,const Seq& d){
        auto &e=site(a,a+d.n);I i=a-e.a;
        auto r=cut(e.col.r,0,i);r.cat(cut(e.col.r,i,i+d.n)+d);r.cat(cut(e.col.r,i+d.n,e.b-e.a));
        e.col.r=move(r);
    }
    // Slice extended by zeros outside the histogram domain.
    Seq get(I a,I b,int kind){
        Seq s;I l=max(a,0),h=min(b,N);
        if(h<=l)return zero(b-a);
        s.zero(l-a);
        auto &e=site(l,h);
        if(kind!=1)s.cat(cut(e.col.r,l-e.a,h-e.a));
        if(kind!=0){
            Seq u;u.zero(l-a);u.cat(cut(e.col.w,l-e.a,h-e.a));
            if(kind==1)s=move(u);else s=s+u;
        }
        s.zero(b-h);return s;
    }
    I prefix(I i,int kind)const{
        I s=0;
        for(auto &e:v){
            if(e.a>=i)break;
            auto take=[&](const Seq& v){
                if(e.b<=i)return v.sum;
                assert(!e.hole);return cut(v,0,i-e.a).sum;
            };
            if(kind!=1)s+=take(e.col.r);
            if(kind!=0)s+=take(e.col.w);
        }
        return s;
    }
    I tail(I i,int kind)const{return prefix(N,kind)-prefix(i,kind);}
    Frame down(const Ranges&u) {
        Frame f(u);
        for(auto &b:f.v){
            if(b.hole)b.col={one(prefix(b.b,0)-prefix(b.a,0)),one(prefix(b.b,1)-prefix(b.a,1))};
            else {
                auto &e=site(b.a,b.b);
                b.col=cut(e.col,b.a-e.a,b.b-e.a);
            }
        }
        return f;
    }
    void lift(const Frame& sub){
        for(auto &b:sub.v){
            if(!b.hole){set(b.a,b.col);continue;}
            I r=prefix(b.b,0)-prefix(b.a,0),w=prefix(b.b,1)-prefix(b.a,1);
            Tag t{b.fills,b.col.r.sum-r};
            assert(b.col.w.sum==w-t.delta);
            if(!t.f&&!t.delta)continue;
            I p=0,q=0;
            for(auto &e:v){
                I a=max(e.a,b.a),h=min(e.b,b.b);
                if(a>=h)continue;
                auto z=e.hole?e.col:cut(e.col,a-e.a,h-e.a);
                I x=p+z.r.sum,y=q+z.w.sum;
                Tag htag=t.part(p,q,x,y,r,w);
                if(e.hole){assert(e.a==a&&e.b==h);e.apply(htag);}
                else{z.tag(htag);set(a,z);}
                p=x;q=y;
            }
        }
    }
    // Construct a light child from the parent. A is the side histogram.
    bool child(bool join,I l,const Seq&A,Colors &out){
        I h=l+A.n,c;
        if(join){
            c=tail(h,1)+prefix(T-h+1,2);
            if(T-h+1>l)c-=cut(A,0,min(A.n,T-h+1-l)).sum;
            auto q=get(l,h,1)+get(T-h+1,T-l+1,2).rev();
            q=q-reflected(A,l,l,h);
            out.r=pay(A,q,c,true);out.w=A-out.r;
        }else{
            if(tail(h,0))return false;
            c=prefix(l,0);
            out.w=pay(A,get(l,h,0),c,false);
            if(c)return false;
            out.r=A-out.w;
        }
        return true;
    }
    static Seq slice(const Seq&v,I l,I a,I b){
        I p=max(a,l),q=min(b,l+v.n);
        if(p>=q)return zero(b-a);
        Seq z;z.zero(p-a);z.cat(cut(v,p-l,q-l));z.zero(b-q);
        return z;
    }
    static Seq reflected(const Seq&v,I l,I a,I b){
        return slice(v,l,T-b+1,T-a+1).rev();
    }
    // Update the continuing child with two oriented scans.
    bool advance(bool join,I l,const Seq&A){
        I c=join && T-N>=l ? cut(A,0,min(A.n,T-N-l+1)).sum:0;
        for(I i=0;i<int(v.size());++i){
            Band &e=v[join?v.size()-1-i:i];
            if(e.hole){
                I m=min(c,join?e.col.r.sum:e.col.w.sum); c-=m;
                e.apply(join?Tag{0,-m}:Tag{m,m});
                continue;
            }
            auto b=slice(A,l,e.a,e.b);
            auto d=(e.col.r+e.col.w)-b;
            if(join){
                e.col.r=pay(e.col.r,b+reflected(A,l,e.a,e.b),c,true);e.col.w=d-e.col.r;
            }else{
                e.col.w=pay(e.col.w,b,c,false);e.col.r=d-e.col.w;
            }
        }
        return join||!c;
    }
};

