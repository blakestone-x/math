#pragma once
#include "tree.hpp"
struct Step {I s,component,closed;bool join;};
struct Tiny{
    static constexpr I MAX=9;
    I n=0,l=0,h=0,ml=-1,mh=-1;
    I r[MAX]{},w[MAX]{},f[MAX]{};
    int test(Step a){
        I i=a.join?h:l,j=a.join?mh:ml;
        I cap=j>=i?a.component:a.closed;
        if(a.join){
            I can=0;
            for(I k=i;k<n;k++)can+=w[k];
            for(I k=0;k<=j;k++)can+=r[k]+w[k];
            if(i<=j)can-=a.s;
            if(can>=a.s-cap)return 1;
        }else{
            I used=0;bool high=false;
            for(I k=0;k<n;k++){used+=r[k];if(k>i&&r[k])high=true;}
            if(!high&&used<=cap)return 1;
        }
        I *u=a.join?r:w,*v=a.join?w:r;
        I z=min(a.s,u[i]),d=a.s-z;
        u[i]-=z;v[i]-=d;
        assert(v[i]>=0);
        auto spend=[&](I at,I dir,I c){
            for(I k=at;k>=0&&k<n&&c;k+=dir){
                I x=min(c,u[k]);c-=x;u[k]-=x;v[k]+=x;
                if(!a.join)f[k]+=x;
            }
            return c;
        };
        if(a.join){spend(i-1,-1,d);spend(j,-1,a.s);}
        else if(spend(i+1,1,d))return -1;
        return 0;
    }
};
struct Answer{Tiny z;I status;};
Memo<Answer> microTable;
struct Window{
    Frame f;
    Tiny a;
    Window(Frame &parent,I l,I h){
        Ranges u;
        for(I x:{l,h,T-l,T-h})if(x>=0)u.push_back({x,x+1});
        sort(u.begin(),u.end());u.erase(unique(u.begin(),u.end()),u.end());
        f=parent.down(u);
        a.n=I(f.v.size());assert(a.n<=Tiny::MAX);
        for(I i=0;i<a.n;++i){
            auto &b=f.v[i];
            if(!b.hole){
                if(b.a==l)a.l=i;
                if(b.a==h)a.h=i;
                if(b.a==T-l)a.ml=i;
                if(b.a==T-h)a.mh=i;
            }
            a.r[i]=b.col.r.sum;a.w[i]=b.col.w.sum;
        }
    }
    // Run one contiguous short portion. code is independent of vertex IDs.
    template<class F> I run(I n,F get,W code,I weight){
        ++met.portion;
        if(n==1)return a.test(get(0));
        I c=8*weight+4;
        W key[4+2*Tiny::MAX]{code,W(a.n),W(10*a.l+a.h),W(10*(a.ml+1)+a.mh+1)};
        Tiny x=a;
        for(I i=0;i<a.n;++i){
            key[4+2*i]=x.r[i]=min(a.r[i],c);
            key[5+2*i]=x.w[i]=min(a.w[i],c);
            x.f[i]=0;
        }
        const auto& ans=microTable.get(key,4+2*a.n,[&](){
            auto y=x;
            for(I j=0;j<n;j++){
                I ok=y.test(get(j));
                if(ok)return Answer{y,ok<0?-1:j+1};
            }
            return Answer{y,0};
        });
        if(ans.status)return ans.status;
        for(I i=0;i<a.n;++i){
            a.r[i]+=ans.z.r[i]-x.r[i];a.w[i]+=ans.z.w[i]-x.w[i];a.f[i]+=ans.z.f[i];
        }
        return 0;
    }
    void finish(Frame&parent){
        for(I i=0;i<a.n;++i){
            auto&b=f.v[i];b.col={one(a.r[i]),one(a.w[i])};
            if(b.hole)b.fills=a.f[i];
        }
        parent.lift(f);
    }
};
// One bit for the label and three positive unary integers.
W shape(W code,Step s){
    code=(code<<1)|W(s.join);
    for(I i:{s.s,s.component,s.closed})code=(code<<i)|1;
    return code;
}

