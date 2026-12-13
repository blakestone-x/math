// First implementation. C++17, enable assertions. See README.md.
#include "profiles.hpp"

using Key=array<unsigned char,12>;
using Order=array<int,7>;
const Order id{0,1,2,3,4,5,6};
int ones[65536];
int wt(unsigned u) { assert(u<65536); return ones[u]; }
int degree(const Rows& r,int i) {
    int d=0;
    for (unsigned u:r) d+=wt(u&r[i])==3;
    return d;
}

// Sort rows by the number of three-overlaps and their column degree
// histograms. Try all orders within ties. Sort the column masks.
Key canonical(const Rows& r) {
    Order p=id;
    int value[7]={};
    unsigned all=0;
    for (unsigned x:r) all|=x;
    for (int i=0;i<7;i++) {
        value[i]=degree(r,i)<<21;
        for (unsigned t=r[i];t;t&=t-1) {
            unsigned bit=t&-t;
            int d=0;
            for (unsigned u:r) d+=!!(u&bit);
            value[i]+=1<<(3*(d-1));
        }
    }
    sort(p.begin(),p.end(),[&](int i,int j){return value[i]<value[j];});
    int end[7];
    for (int k=6;k>=0;k--)
        end[k]=(k==6 || value[p[k]]!=value[p[k+1]])?k+1:end[k+1];
    Key best;
    best.fill(128);
    auto visit=[&](auto&& self,int k)->void {
        if (k<7) {
            for (int j=k;j<end[k];j++) {
                swap(p[j],p[k]); self(self,k+1); swap(p[j],p[k]);
            }
            return;
        }
        Key key{};
        int pos=0;
        for (unsigned t=all;t;t&=t-1) {
            unsigned bit=t&-t;
            int v=0;
            for (int i:p) v=2*v+!!(r[i]&bit);
            key[pos++]=v;
        }
        sort(key.begin(),key.begin()+pos);
        best=min(best,key);
    };
    visit(visit,0);
    return best;
}
map<Key,int> index_of;
bool alive[2784];

struct Search {
    struct Option {
        unsigned row;
        int three, loss, barred, forced;
    };
    vector<Option> options[6];
    Rows r{};
    array<int,6> order;
    int need, marked;
    unsigned old;

    // For n=6 there is at most one extra loss. For n=5 there are
    // exactly two marked rows in total, and no extra loss.
    bool dfs(int step,unsigned all,unsigned twice,unsigned thrice,
             int remaining,int budget,int marks) {
        if (step==6) {
            if (all!=thrice || remaining) return false;
            auto e=index_of.find(canonical(r));
            assert(e!=index_of.end());
            return alive[e->second];
        }
        unsigned used=old|all;
        for (auto [row,three,loss,barred,forced]:options[order[step]]) {
            if (budget<0 && (barred || wt(forced|marks|marked)>2 ||
                             (forced&63&~marked))) continue;
            if (budget>=0 && loss>budget) continue;
            if (three>remaining || remaining-three>5-step) continue;
            if (wt(all|row)>11) continue;
            // Newly seen points can be named in first-appearance order.
            unsigned fresh=row&~used;
            if (fresh && (fresh&-fresh)!=((used+1)&~used)) continue;
            if (fresh && ((fresh+(fresh&-fresh))&fresh)) continue;
            unsigned tw=twice|(all&row), th=thrice|(twice&row);
            if (step>=4 && ((all|row)!=tw || (step==5 && tw!=th))) continue;
            int l=1;
            for (;l<=step;l++) {
                int d=wt(row&r[l]);
                if (d<3 || d>4) break;
            }
            if (l<=step) continue;
            r[step+1]=row;
            if (dfs(step+1,all|row,tw,th,remaining-three,
                    budget-loss,marks|forced)) return true;
        }
        return false;
    }

    bool init(const Rows& rows,int i) {
        // Split the old rows at row i. Each x[j] lives on its six points.
        // Each y[j] uses the same complementary alphabet.
        Rows x{},y{};
        unsigned support=0;
        for (auto t:rows) support|=t;
        unsigned M=support&~rows[i];
        int n=wt(M),j=0;
        for (unsigned t:rows) if (t!=rows[i]) {
            for (unsigned z=rows[i],h=1;z;z&=z-1,h*=2)
                if ((z&-z)&t) x[j]|=h;
            for (unsigned z=M,h=1;z;z&=z-1,h*=2)
                if ((z&-z)&t) y[j]|=h;
            j++;
        }
        need=6-degree(rows,i);
        old=(1u<<(6+n))-1;
        for (int w=0;w<6;w++) {
            order[w]=w;
            unsigned allowed=0;
            for (int j=0;j<6;j++) if (x[j]>>w&1) allowed|=1<<j;
            // Reverse row w omits only labels j for which x[j] contains w.
            for (unsigned omit=allowed;omit;omit=(omit-1)&allowed) {
                int d=wt(omit);
                if (d<2 || d>3) continue;
                // The reverse star uses at most five points off its first row.
                for (unsigned E=0;E<(1u<<(n+5));E++) if (wt(E)==d) {
                    int loss=0,barred=0,forced=0;
                    int j=0;
                    for (;j<6;j++) {
                        int c=wt(E&y[j]),p=wt(x[j]),t=6-d;
                        bool a=(x[j]>>w)&1, b=!(omit>>j&1);
                        if (c==0 && !(a&&b)) break;
                        bool extra=(c==0 && (p==3 || t==3)) ||
                                   (c>1 && !(p==3 && t==3)) || c>2;
                        if (!extra) continue;
                        if ((a || p==4) && (b || t==4)) ++loss;
                        if (a && b) barred=1;
                        if (!a && p==4) forced|=1<<j;
                        if (!b && t==4) forced|=1<<(6+w);
                    }
                    if (j==6)
                        options[w].push_back({(63^omit)|(E<<6),d-2,loss,barred,forced});
                }
            }
            if (options[w].empty()) return false;
        }
        stable_sort(order.begin(),order.end(),[&](int i,int j){
            return options[i].size()<options[j].size();
        });
        r[0]=63;
        return true;
    }
    int run(int mask) {
        marked=mask;
        // 2 permits n=6, 1 permits only n=5, 0 permits neither.
        if (!marked && dfs(0,63,0,0,need,1,0)) return 2;
        return dfs(0,63,0,0,need-1,-1,0);
    }
};

constexpr int full=(1<<21)-1;
int pair_bit(int i,int j) {
    if (i<j) swap(i,j);
    return 1<<(20-(i*(i-1)/2+j));
}
int permute_graph(int g,const Order& p) {
    int m=0;
    for (int i=0;i<7;i++) for (int j=0;j<i;j++)
        m=m*2+!!(g&pair_bit(p[i],p[j]));
    return m;
}
int permute_set(int g,const Order& p) {
    int z=0;
    for (int i=0;i<7;i++) if (g>>p[i]&1) z|=1<<i;
    return z;
}

// A state stores the graph of three-overlaps, its disjoint graph of
// (4,4) pairs, and isolated vertices forced to use n=5.
struct State { int g,m,need; };
vector<State> states[2784];
int allowed[7][128];
int graph_of[2784];
bool possible[1<<21];

void combine(int k,int i,int used[7],int marked,int need) {
    if (i==7) {
        if (possible[full^(graph_of[k]|marked)])
            states[k].push_back({graph_of[k],marked,need});
        return;
    }
    for (int m=0;m<128;m++) if (allowed[i][m] && (m&((1<<i)-1))==used[i]) {
        int q=marked;
        for (int j=i+1;j<7;j++) if (m>>j&1) {
            used[j]|=1<<i;
            q|=pair_bit(i,j);
        }
        bool forced=(m==0 && allowed[i][m]==1);
        combine(k,i+1,used,q,need|(forced<<i));
        for (int j=i+1;j<7;j++) if (m>>j&1) used[j]^=1<<i;
    }
}
bool local_test(int k) {
    const Rows& rows=census::list[k];
    for (int i=0;i<7;i++) {
        Search search;
        if (!search.init(rows,i)) return false;
        int allowed_marks=0;
        for (int j=0;j<7;j++) if (wt(rows[i]&rows[j])==4) allowed_marks|=1<<j;
        bool any=false;
        for (int m=0;m<128;m++) {
            allowed[i][m]=0;
            if (wt(m)>2 || (m&~allowed_marks)) continue;
            int compressed=(m&((1<<i)-1))|((m>>(i+1))<<i);
            allowed[i][m]=search.run(compressed);
            any|=allowed[i][m]!=0;
        }
        if (!any) return false;
    }
    int used[7]={};
    states[k].clear();
    combine(k,0,used,0,0);
    return !states[k].empty();
}

uint64_t code(int g,int m) { return (uint64_t(g)<<21)|m; }
void pair_test() {
    unordered_map<uint64_t,vector<int>> offers;
    vector<char> wanted(1<<21);
    for (int k=0;k<2784;k++) if (alive[k]) {
        for (auto [g,m,t]:states[k]) {
            offers[code(g,m)];
            wanted[full^(g|m)]=1;
        }
    }
    for (int k=0;k<2784;k++) if (alive[k]) {
        Order p=id;
        do {
            int h=permute_graph(graph_of[k],p);
            if (!wanted[h]) continue;
            for (auto [g,m,t]:states[k]) {
                int z=permute_graph(m,p);
                auto it=offers.find(code(full^(h|z),z));
                if (it!=offers.end()) it->second.push_back(permute_set(t,p));
            }
        } while (next_permutation(p.begin(),p.end()));
    }
    for (int k=0;k<2784;k++) if (alive[k]) {
        bool ok=false;
        for (auto [g,m,t]:states[k]) {
            auto& target=offers.at(code(g,m));
            if (any_of(target.begin(),target.end(),[&](int u){return !(u&t);})) {
                ok=true;
                break;
            }
        }
        if (!ok) alive[k]=false;
    }
}
int count_live() { return count(begin(alive),end(alive),true); }
int main() {
    census::build();
    for (int i=0;i<65536;++i) ones[i]=size_of(i);
    for (int k=0;k<2784;k++) {
        const Rows& r=census::list[k];
        index_of[canonical(r)]=k;
        for (int i=0;i<7;i++) for (int j=0;j<i;j++)
            if (wt(r[i]&r[j])==3) graph_of[k]|=pair_bit(i,j);
        alive[k]=true;
    }
    assert(index_of.size()==2784);
    for (int pass=1;count_live();pass++) {
        int before=count_live();
        fill(begin(possible),end(possible),false);
        for (int k=0;k<2784;k++) if (alive[k] && !possible[graph_of[k]]) {
            Order p=id;
            do {
                possible[permute_graph(graph_of[k],p)]=true;
            } while (next_permutation(p.begin(),p.end()));
        }
        for (int k=0;k<2784;k++) if (alive[k]) alive[k]=local_test(k);
        cout<<"Pass "<<pass<<", local and graph tests "<<count_live();
        pair_test();
        cout<<", paired states leave "<<count_live()<<endl;
        if (count_live()>=before) return 1;
    }
    cout<<"No class survives at N <= 200.\n";
}
