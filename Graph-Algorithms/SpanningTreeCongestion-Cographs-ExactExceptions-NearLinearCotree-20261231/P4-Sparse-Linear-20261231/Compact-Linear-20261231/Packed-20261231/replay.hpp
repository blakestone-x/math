#pragma once
#include "solver.hpp"
// Summary index for occupied supports. A group rewrites only explicit
// windows and clears a prefix of each old gap.
struct Occupied{
    struct Pair{I first=-1,last=-1;};
    vector<Pair> t;
    I n;
    explicit Occupied(I n):t(4*n+4),n(n){}
    static Pair merge(Pair a,Pair b){
        if(a.first<0)return b;
        if(b.first<0)return a;
        return {a.first,b.last};
    }
    Pair read(I i,I j,I p,I l,I h){
        if(i>=h||j<=l||t[p].first<0)return {};
        if(i<=l&&h<=j)return t[p];
        I k=(l+h)/2;
        return merge(read(i,j,2*p,l,k),read(i,j,2*p+1,k,h));
    }
    void write(I i,I j,I p,I l,I h,const vector<vector<I>>* bins){
        if(i>=h||j<=l)return;
        if(!bins&&i<=l&&h<=j){t[p]={};return;}
        if(h-l==1){t[p]=!bins||(*bins)[l].empty()?Pair{}:Pair{l,l};return;}
        if(t[p].first<0)t[2*p]=t[2*p+1]=Pair{};
        I k=(l+h)/2;
        write(i,j,2*p,l,k,bins);write(i,j,2*p+1,k,h,bins);
        t[p]=merge(t[2*p],t[2*p+1]);
    }
};
struct Masks{
    vector<vector<W>> levels;
    explicit Masks(I n){
        do{n=(n+lanes-1)/lanes;levels.emplace_back(n,0);}while(n>1);
    }
    void set(I i,bool on){
        for(auto &v:levels){
            auto &a=v[i/lanes];W old=a,m=W(1)<<(i%lanes);
            if(on)a|=m;else a&=~m;
            if((!old)==(!a))break;
            i/=lanes;
        }
    }
    I next(I i,I l=0)const{
        if(l==I(levels.size())||i/lanes>=I(levels[l].size()))return -1;
        W a=levels[l][i/lanes]&(~W(0)<<(i%lanes));
        if(a)return lanes*(i/lanes)+countr_zero(a);
        I j=next(i/lanes+1,l+1);
        return j<0?-1:lanes*j+countr_zero(levels[l][j]);
    }
};
struct Replay{
    const Engine &e;
    I P,n,r;
    Tree out;
    vector<vector<I>> bins;
    vector<I> link;
    Occupied occ;
    Replay(const Engine&e,I P):e(e),P(P),n(e.n),r(e.chosen),bins(n),link(n,-1),occ(n){}
    void edge(I i,I j){out.emplace_back(i,j);}
    void group(const vector<I>&steps,I start,I end,I mass){
        ++met.edges;
        auto &x=e.v[steps[start]];
        I p=x.p,h=x.hi();
        Ranges windows;
        auto add=[&](I l,I z){
            l=max(0,l);z=min(n,z);
            if(l<z)windows.emplace_back(l,z);
        };
        add(p,p+mass);add(min(n-1,P-h),P-h+mass);
        sort(windows.begin(),windows.end());
        if(windows.size()>1&&windows[1].first<=windows[0].second){
            windows[0].second=max(windows[0].second,windows[1].second);windows.pop_back();
        }
        struct Part{I l,h,idx;bool gap;};
        vector<Part> parts;
        vector<Occupied::Pair> rows;
        I j=0;
        auto gap=[&](I l,I h){
            if(l>=h)return;
            parts.push_back({l,h,I(rows.size()),true});
            rows.push_back(occ.read(l,h,1,0,n));
        };
        for(auto [a,b]:windows){
            gap(j,a);parts.push_back({a,b,I(rows.size()),false});
            for(I i=a;i<b;i++)rows.push_back(bins[i].empty()?Occupied::Pair{}:Occupied::Pair{i,i});
            j=b;
        }
        gap(j,n);
        auto idx=[&](I i){
            for(auto &b:parts)if(b.l<=i&&i<b.h&&!b.gap)return b.idx+i-b.l;
            throw logic_error("replay outside window");
        };
        bool big=mass>macro;
        optional<Masks> mask;
        if(!big){
            mask.emplace(I(rows.size()));
            for(I i=0;i<I(rows.size());i++)if(rows[i].first>=0)mask->set(i,true);
        }
        I ptr=0;
        auto ask=[&](I i){
            I a=idx(e.d[i]),k;
            if(big){
                ptr=max(ptr,a);
                while(ptr<I(rows.size())&&rows[ptr].first<0)ptr++;
                k=ptr;
            }else k=mask->next(a);
            if(k<0||k>=I(rows.size()))throw logic_error("no witness");
            auto &q=rows[k];
            I y=q.first;
            edge(i,bins[y].back());bins[y].pop_back();
            if(bins[y].empty()){
                if(y==q.last){q={};if(!big)mask->set(k,false);}
                else q.first=link[y];
            }
        };
        for(I t=start;t<end;t++){
            auto &a=e.v[steps[t]];
            I b=(e.v[a.a].lo<=r&&r<e.v[a.a].lo+e.v[a.a].n)?a.b:a.a;
            auto &s=e.v[b];
            if(a.join()){
                for(I y=s.lo;y<s.lo+s.n;y++){
                    edge(r,y);
                    I c=P-e.d[y];
                    if(c<0)continue;
                    c=min(c,n-1);
                    I k=idx(c);
                    bins[c].push_back(y);rows[k]={c,c};if(!big)mask->set(k,true);
                }
            }else if(big){
                vector<vector<I>> by(mass);
                for(I i=s.lo;i<s.lo+s.n;i++)by[e.d[i]-p].push_back(i);
                for(auto &row:by)for(I i:row)ask(i);
            }else for(I i=s.lo;i<s.lo+s.n;i++)ask(i);
        }
        for(auto &a:parts){
            if(a.gap){
                I u=rows[a.idx].first;if(u<0)u=a.h;
                if(a.l<u)occ.write(a.l,u,1,0,n,nullptr);
            }else occ.write(a.l,a.h,1,0,n,&bins);
        }
        I last=-1;
        for(auto q:rows)if(q.first>=0){
            if(last>=0)link[last]=q.first;
            last=q.last;
        }
        if(last>=0)link[last]=-1;
    }
    Tree run(){
        I u=e.root;
        vector<I> path;
        I start=0,s=0;
        while(e.v[u].binary()){
            auto &a=e.v[u];auto &x=e.v[a.a];
            I next=(x.lo<=r&&r<x.lo+x.n)?a.a:a.b;
            I l=a.n-e.v[next].n;
            if(s&&s+l>macro){group(path,start,I(path.size()),s);s=0;start=I(path.size());}
            path.push_back(u);s+=l;u=next;
        }
        if(s)group(path,start,I(path.size()),s);
        auto &x=e.v[u];
        assert(r==x.lo);
        if(x.k){
            bool internal=e.d[r]+e.d[r+x.k]<=P;
            I c=occ.read(e.d[r+x.k],n,1,0,n).first;
            for(I i=1;i<x.n;i++){
                I a=r;
                if(i>=x.k&&i<2*x.k&&x.miss(i-x.k)){
                    if(internal)a+=x.op=='T'?i-x.k:1;
                    else{
                        if(c<0)throw logic_error("spider replay");
                        a=bins[c].back();bins[c].pop_back();
                        if(bins[c].empty())c=link[c];
                    }
                }
                edge(r+i,a);
            }
        }
        return move(out);
    }
};

