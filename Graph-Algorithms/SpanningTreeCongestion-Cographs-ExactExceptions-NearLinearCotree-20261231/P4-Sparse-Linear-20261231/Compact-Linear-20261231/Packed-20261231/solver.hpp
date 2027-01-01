#pragma once
#include "packet.hpp"
using Edge=pair<I,I>;
using Tree=vector<Edge>;
struct Node{
    char op='V';
    I a=-1,b=-1,k=0,n=1,lo=0,p=0,component=1,degree=0,path=-1;
    vector<I> freq;
    bool binary()const{return op=='J'||op=='U';}
    bool join()const{return op=='J';}
    I hi()const{return p+n-1;}
    bool miss(I i)const{return op=='T'?i!=0:i==0;}
    I requests()const{return op=='T'?k-1:1;}
};
struct Unit{
    I at,stop,weight,jmass;
    bool fork;
    W code=1;
    I l=-1,r=-1;
};
struct Group{I root,weight,stop;};
struct Level{
    vector<Unit> units;
    vector<Group> groups;
    Seq hist;
};
struct Path{
    I root,last;
    vector<I> chain;
    vector<I> microIndex;
    vector<Level> levels;
    Path(I u):root(u),last(u){}
};
struct Graph{
    vector<Node> v;
    vector<I>d;
    I n,root,D;
    // Valid promised input, one postfix tree per line. E denotes an empty head.
    explicit Graph(const string&line){
        istringstream in(line);string token;vector<I> st;
        auto pop=[&](){if(st.empty())throw invalid_argument("missing operand");
            auto a=st.back();st.pop_back();return a;};
        while(in>>token){
            if(token=="E"){st.push_back(-1);continue;}
            Node t;t.op=token.at(0);
            if(t.binary()){
                t.b=pop();t.a=pop();
                if(t.a<0||t.b<0)throw invalid_argument("empty side");
                auto &x=v[t.a],&y=v[t.b];
                t.n=x.n+y.n;
                t.component=t.join()?t.n:max(x.component,y.component);
                t.degree=max(x.degree+(t.join()?y.n:0),y.degree+(t.join()?x.n:0));
            }else if(t.op=='T'||t.op=='F'){
                t.k=stoi(token.substr(1));t.a=pop();
                if(t.k<2||t.k>50000000)throw invalid_argument("spider size");
                t.n=t.component=2*t.k+(t.a<0?0:v[t.a].n);
                t.degree=t.n-t.k-1+(t.op=='T'?1:t.k-1);
            }else if(token!="V")throw invalid_argument("unknown token");
            if(t.n>100000000)throw length_error("input exceeds compiled limit");
            st.push_back(I(v.size()));v.push_back(move(t));
        }
        root=pop();if(!st.empty()||root<0||v[root].op=='U')throw invalid_argument("connected graph required");
        n=v[root].n;d.resize(n);
        for(I i=root;i>=0;i--){
            auto &t=v[i];
            if(t.binary()){
                auto &x=v[t.a],&y=v[t.b];
                x.lo=t.lo;y.lo=t.lo+x.n;
                x.p=t.p+(t.join()?y.n:0);y.p=t.p+(t.join()?x.n:0);
                if(x.n<y.n)swap(t.a,t.b);
            }else if(t.op=='V')d[t.lo]=t.p;
            else{
                for(I j=0;j<t.k;j++){
                    d[t.lo+j]=t.p+t.degree;
                    d[t.lo+j+t.k]=t.p+(t.op=='T'?1:t.k-1);
                }
                if(t.a>=0){
                    v[t.a].lo=t.lo+2*t.k;v[t.a].p=t.p+t.k;
                }
            }
        }
        D=*max_element(d.begin(),d.end());
    }
    I plain(I u,Tree&tr)const{
        auto &x=v[u];
        if(x.binary()){
            assert(x.join());auto &s=v[x.b],&h=v[x.a];
            for(I i=0;i<h.n;i++)tr.emplace_back(s.lo,h.lo+i);
            for(I i=1;i<s.n;i++)tr.emplace_back(s.lo+i,h.lo+i-1);
            return s.lo;
        }
        for(I j=1;j<x.n;j++){
            I r=x.lo;
            if(j>=x.k&&j<2*x.k&&x.miss(j-x.k))r+=x.op=='T'?j-x.k:1;
            tr.emplace_back(r,x.lo+j);
        }
        return x.lo;
    }
    bool direct(I&val,Tree&tr)const{
        auto &z=v[root];
        if(!z.binary()){
            plain(root,tr);val=n==1?0:d[0]+d[z.k]-2;return true;
        }
        if(D==n-1){
            I x=I(find(d.begin(),d.end(),D)-d.begin());val=0;
            for(I i=0;i<n;i++)if(i!=x){val=max(val,d[i]);tr.emplace_back(x,i);}
            return true;
        }
        auto &h=v[z.a],&b=v[z.b];
        if(b.n!=2||b.op!='U'||h.op!='U')return false;
        I small=z.a;
        while(v[small].op=='U')small=v[small].b;
        auto &c=v[small];
        I r=plain(small,tr);tr.emplace_back(r,b.lo);tr.emplace_back(r,b.lo+1);
        for(I i=h.lo;i<h.lo+h.n;i++)if(i<c.lo||i>=c.lo+c.n)tr.emplace_back(b.lo,i);
        val=n-2;return true;
    }
};
struct Engine:Graph{
    vector<Path> paths;
    vector<vector<I>> active;
    I g=1,lev=0,chosen=-1,special=-1;
    explicit Engine(const string&s):Graph(s){}
    Step step(const Path&P,I j)const{
        auto &u=v[P.chain[j]],&b=v[u.b];return {b.n,b.component,b.degree+1,u.join()};
    }
    void group(Level&l){
        auto &a=l.units;
        for(I i=0;i<I(a.size());){
            I total=0;
            vector<pair<I,I>> st;
            do{
                auto &u=a[i];
                I priority=bits(total^(total+u.weight));
                total+=u.weight;
                u.l=u.r=-1;
                while(!st.empty()&&st.back().first<priority){
                    u.l=st.back().second;st.pop_back();
                }
                if(!st.empty())a[st.back().second].r=i;
                st.emplace_back(priority,i++);
            }while(i<I(a.size())&&total+a[i].weight<=macro);
            l.groups.push_back({st.front().second,total,a[i-1].stop});
        }
    }
    void build(I G){
        paths.emplace_back(root);
        for(I id=0;id<I(paths.size());id++){
            I u=paths[id].root;v[u].path=id;
            while(v[u].binary()){
                paths[id].chain.push_back(u);
                paths.emplace_back(v[u].b);
                u=v[u].a;
            }
            paths[id].last=u;
            auto &x=v[u];
            if(x.k){
                x.freq.assign(x.n+1,0);
                for(I j=x.lo;j<x.lo+x.n;j++)x.freq.at(d[j]-x.p+1)++;
                partial_sum(x.freq.begin(),x.freq.end(),x.freq.begin());
            }
        }
        for(I scale=1;scale<=G;scale*=2){
            vector<I> now;
            if(scale==1){
                for(I id=0;id<I(paths.size());id++)if(!id||v[paths[id].root].n>1)now.push_back(id);
            }else for(I id:active.back())if(!id||v[paths[id].root].n>scale)now.push_back(id);
            active.push_back(move(now));
            for(I id:active.back()){
                auto &p=paths[id];Level l;
                auto insert=[&](Unit x){
                    x.fork=x.weight>scale;
                    if(!l.units.empty()&&x.weight+l.units.back().weight<=scale){
                        auto &a=l.units.back();
                        if(scale<=portion){ I z=bits(x.code)-1; a.code=(a.code<<z)|(x.code^(W(1)<<z)); }
                        a.stop=x.stop;a.jmass+=x.jmass;a.weight+=x.weight;
                    }else l.units.push_back(x);
                };
                if(scale==1){
                    for(I j=0;j<I(p.chain.size());j++){
                        auto s=step(p,j);insert({j,j+1,s.s,s.join?s.s:0,false,s.s<=portion?shape(1,s):1});
                    }
                }else for(auto x:p.levels.back().units)insert(x);
                if(scale==portion){
                    p.microIndex.resize(p.chain.size());
                    for(I i=0;i<I(l.units.size());++i)
                        for(I j=l.units[i].at;j<l.units[i].stop;j++)p.microIndex[j]=i;
                }
                group(l);p.levels.push_back(move(l));
            }
        }
    }


    I low(I u)const{return v[u].p/g;}
    I high(I u)const{return v[u].hi()/g;}
    Seq terminal(I u)const{
        auto &x=v[u];if(!x.k)return one(1);
        Seq z;I pos=0;
        for(I i=low(u);i<=high(u);i++){
            I next=x.freq[min(x.n,(i+1)*g-x.p)];z.push(next-pos);pos=next;
        }
        return z;
    }
    // 1 success, -1 no center in continuation, 0 continue
    int record(Frame&f,Path&p,const Unit&u,bool prepare){
        auto &x=v[p.chain[u.at]];I l=x.p/g,h=x.hi()/g;
        if(u.fork){
            ++met.forks;
            I id=v[x.b].path,offset=low(x.b);
            const Seq &a=paths[id].levels[lev].hist;
            if(prepare){f.add(offset,a);return 0;}
            Colors z;
            if(f.child(x.join(),offset,a,z)&&process(id,false,z))return 1;
            return f.advance(x.join(),offset,a)?0:-1;
        }
        if(prepare){
            if(u.jmass)f.add(h,one(u.jmass));
            if(u.weight>u.jmass)f.add(l,one(u.weight-u.jmass));
            return 0;
        }
        ++met.packet;
        Window c(f,l,h);
        for(I j=u.at;j<u.stop;){
            auto &a=g<=portion?u:p.levels[bits(portion)-1].units[p.microIndex[j]];
            assert(a.at==j&&a.stop<=u.stop);
            I ok=c.run(a.stop-j,[&](int k){return step(p,k+j);},a.code,a.weight);
            if(ok<0)return -1;
            if(ok){chosen=v[v[p.chain[j+ok-1]].b].lo;return 1;}
            j=a.stop;
        }
        c.finish(f);return 0;
    }
    I endAt(const Path&p,I j)const{return j==I(p.chain.size())?p.last:p.chain[j];}
    Ranges area(const Path&p,I a,I b)const{
        auto &x=v[p.chain[a]];
        return windows(x.p,x.hi(),x.n-v[endAt(p,b)].n,g);
    }
    int visit(Frame&f,Path&p,I i,I a,I b,bool prepare){
        const auto &u=p.levels[lev].units[i];
        auto sub=[&](I j,I l,I h){
            auto y=f.down(area(p,l,h));
            I r=j<0?record(y,p,u,prepare):visit(y,p,j,l,h,prepare);
            if(!r)f.lift(y);
            return r;
        };
        if(u.l>=0){I r=sub(u.l,a,u.at);if(r)return r;}
        I r=(u.at==a&&u.stop==b)?record(f,p,u,prepare):sub(-1,u.at,u.stop);
        if(r)return r;
        if(u.r>=0)return sub(u.r,u.stop,b);
        return 0;
    }
    bool process(I id,bool prepare,const Colors& incoming){
        auto &p=paths[id];auto &z=p.levels[lev];
        I u=p.root,l=low(u),h=high(u);
        bool large=v[u].n>macro;
        unique_ptr<Big> big;
        Frame frame;
        if(large)big=make_unique<Big>(l,incoming);
        else{frame=Frame(windows(v[u].p,v[u].hi(),v[u].n,g));frame.set(l,incoming);}
        I j=0;
        for(auto group:z.groups){
            ++met.groups;
            I a=j;j=group.stop;
            auto win=area(p,a,j);
            Frame f=large?big->down(win):frame.down(win);
            optional<Clip> cap;
            // During construction also bound inherited counts. Additions commute with restoring the excess.
            if(large&&group.weight<=macro)cap.emplace(f,group.weight);
            if(group.weight>macro)++met.big;
            int result=visit(f,p,group.root,a,j,prepare);
            if(result)return result>0;
            if(cap)cap->undo(f);
            if(large)big->lift(f);else frame.lift(f);
        }
        auto &last=v[p.last];
        I lo=low(p.last),hi=high(p.last);
        Ranges w={{lo,hi+1}};
        auto f=large?big->down(w):frame.down(w);
        if(prepare){
            f.add(lo,terminal(p.last));
            if(large){big->lift(f);z.hist=big->totals();}
            else {frame.lift(f);z.hist=frame.get(l,h+1,2);}
            assert(z.hist.sum==v[u].n);
            return false;
        }
        assert(f.prefix(N,2)==last.n);
        if(last.k&&d[last.lo]/g+d[last.lo+last.k]/g>T&&
           f.tail(d[last.lo+last.k]/g,1)<last.requests())return false;
        chosen=last.lo;return true;
    }
    void setup(I scale){
        g=scale;lev=bits(g)-1;
        T=0;N=n/g+2;
        for(auto i=active[lev].rbegin();i!=active[lev].rend();++i){
            I u=paths[*i].root;
            process(*i,true,red(zero(high(u)-low(u)+1)));
        }
    }
    bool yes(I limit){
        ++met.checks;
        T=limit;N=max(n/g+2,T+2);chosen=-1;
        return process(0,false,red(paths[0].levels[lev].hist));
    }
    I optimize(I G){
        build(G);
        I l=0,h=2*n,lim=0;
        for(I s=G;s;s/=2){
            setup(s);
            I a=max(0,l/s-4),b=h/s+2;
            while(a<b){
                I mid=(a+b)/2;
                if(yes(mid))b=mid;else a=mid+1;
            }
            l=max(l,a*s-2*(s-1));h=min(h,a*s+4*(s-1));
            assert(l<=h);lim=a;
        }
        if(!yes(lim))throw logic_error("refinement");
        return lim;
    }
};

