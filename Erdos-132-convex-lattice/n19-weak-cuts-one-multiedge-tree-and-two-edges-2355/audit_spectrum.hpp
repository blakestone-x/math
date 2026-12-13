// Supplementary verification of batch 2355. This uses the submitted
// dyadic primitive operations, but replaces both spectral tests and the
// auxiliary-point cover. The runner also explores BOTH signs for k.
#include <vector>
struct Ranks {
    Slots lo;
    int n=0;
    B dd;
    void add(B a){assert(n<24);lo[n++]=a;}

    bool survive(int depth, Samples sites={}, bool last=false)const{
        Slots lowlist=lo;
        for(int j=0;j<n;++j)if(!narrow(lowlist[j],low))return false;
        // Exact backward ratio stabbing. Reserve the forced unit and
        // descend at most seven steps; scale by 4^7 for exact bridges.
        sort(lowlist.begin(),lowlist.begin()+n,
            [](B x,B y){return x.l>y.l || (x.l==y.l && x.h<y.h);});
        Int cur=G*16384;
        int rank=0;
        Palette pal;
        int k=0;
        for(int j=0;j<n;++j){
            Int a=lowlist[j].l*16384,b=lowlist[j].h*16384;
            while(!rank||b<cur){
                if(rank==7)return false;
                assert(cur%4==0);
                cur=max(a,cur/4);++rank;
            }
            assert(cur>=a);
            if(!k||lowlist[j].h<pal[k-1].l){
                if(k==7)return false;
                pal[k++]=lowlist[j];
            }
        }
        if(!last||k<6||depth<(k==6?10:8))return true;
        // Reversed disjoint witnesses as known low radii; the top two
        // lengths may be used freely.
        pal[k++]=dd;pal[k++]=one;
        const bool hole=k==8;
        const int cap=hole?11:12;
        vector<P> bins;
        auto add_area=[&](P q,int force){
            B bound(-3*G/2,3*G/2);
            if(!narrow(q.x,bound)||!narrow(q.y,bound))return;
            B missing=low;
            for(int u=6;u>=0;--u){
                B h=len(q-sites[u]);
                bool definite=false;
                if(!(force&(1<<u)))for(int i=k-1;i>=0;--i){
                    if(meets(h,pal[i])){definite=true;break;}
                }
                if(!definite&&(!hole||!narrow(missing,h)))return;
            }
            for(int j=int(bins.size())-1;j>=0;--j){
                B x=enclose(q.x,bins[j].x),y=enclose(q.y,bins[j].y);
                Big w=x.h-x.l,h=y.h-y.l;
                if(w*w+h*h<Big(G)*small){
                    bins[j]={x,y};return;
                }
            }
            bins.push_back(q);
        };
        for(int u=0;u<(hole?3:1);++u){
            // Start with anchors 1,0; then 2,1; then 0,2.
            int v=(u+1)%3,w=(u+2)%3;
            P O=sites[v],R=sites[u],T=sites[w];
            P tangent=R-O;
            B D2=len(tangent),D=radical(D2);
            if(D.l<G/256)return true;
            P unit=reciprocal(D)*tangent;
            auto line=[&](P foot,B rad,int required){
                if(rad.h<0)return;
                P off=radical(rad)*J(unit);
                add_area(foot+off,required);add_area(foot-off,required);
            };
            for(int i=k-1;i>=0;--i){
                if(hole){
                    B h=dot(half*(R+O)-T,unit);
                    line(T+h*unit,pal[i]-square(h),(1<<u)|(1<<v));
                }
                for(int j=k-1;j>=0;--j){
                    // Separate projections at both endpoints, intersect
                    // the two radius-derived perpendicular squares.
                    B a=half*(D+(pal[i]-pal[j])*reciprocal(D));
                    B b=half*(D+(pal[j]-pal[i])*reciprocal(D));
                    B q=pal[j]-square(b);
                    if(!narrow(q,pal[i]-square(a)))continue;
                    P foot=O+a*unit,other=R-b*unit;
                    if(!narrow(foot.x,other.x)||!narrow(foot.y,other.y))continue;
                    line(foot,q,u?(1<<w):0);
                }
                if(int(bins.size())>=cap)return true;
            }
        }
        return false;
    }
};
