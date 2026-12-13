// Second implementation of the new projection step. It shares the seed
// census with stars.cpp, but uses the original row indices even at a pivot.
// Compare two graphs directly, deriving the (4,4) marks by subtraction.
#include "profiles.hpp"

using Matrix=uint64_t;
using Profile=array<unsigned,7>;
using Test=array<array<int,128>,7>;
Test result[2784];
Matrix graph[2784];
unsigned off_diagonal[7];
int bits[65536];
int count_bits(unsigned u) { assert(u<65536); return bits[u]; }
vector<int> active;
map<string,int> dictionary;

// Canonical form by sorting rows by the sum of squared column
// multiplicities. Exhaust ties and take the largest ordered string.
string name(const Profile& r) {
    array<int,7> rank{}, pos{0,1,2,3,4,5,6};
    unsigned all=0;
    for (unsigned u:r) all|=u;
    for (unsigned w=all;w;w&=w-1) {
        unsigned bit=w&-w;
        int degree=0;
        for (unsigned u:r) if (u&bit) degree++;
        for (int i=0;i<7;i++) if (r[i]&bit) rank[i]+=degree*degree;
    }
    sort(pos.begin(),pos.end(),[&](int i,int j){return rank[i]<rank[j];});
    string best;
    auto order=[&](auto&& self,int start)->void {
        if (start==7) {
            string key;
            for (unsigned w=all;w;w&=w-1) {
                unsigned bit=w&-w;
                int m=0;
                for (int j=0;j<7;j++) if (r[pos[j]]&bit) m|=1<<j;
                key+=char(m);
            }
            sort(key.begin(),key.end());
            if (key>best) best=key;
            return;
        }
        int end=start+1;
        while (end<7 && rank[pos[end]]==rank[pos[start]]) end++;
        sort(pos.begin()+start,pos.begin()+end);
        do {
            self(self,end);
        } while (next_permutation(pos.begin()+start,pos.begin()+end));
    };
    order(order,0);
    return best;
}

struct Reverse {
    struct Choice {
        unsigned kept,extra;
        int need_old;
        bool need_new;
        int loss;
    };
    struct Domain { vector<Choice> rows; };
    array<Domain,6> domains;
    const Profile& U;
    int i;
    unsigned base,old=0;
    int a=0;
    Profile V{};
    Reverse(const Profile& rows,int pivot):U(rows),i(pivot),base(off_diagonal[i]) {
        for (unsigned s:U) old|=s;
        for (unsigned s:U) a+=count_bits(s&U[i])==3;
        // Old points are numbered consecutively by the common seed census.
        assert((old&(old+1))==0);
        unsigned pool=((old+1)*32-1)^U[i];
        int q=0;
        for (unsigned z=U[i];z;z&=z-1,++q) {
            unsigned w=z&-z;
            // Test kept subsets, not missing pairs. 'extra' uses original
            // column numbers for every old point outside U[i].
            for (unsigned kept=base;kept;kept=(kept-1)&base) {
                int t=count_bits(kept);
                if (t!=3 && t!=4) continue;
                bool ok=true;
                for (int j=0;j<7;j++) if (i!=j && !(U[j]&w) && !(kept>>j&1)) ok=false;
                if (!ok) continue;
                for (unsigned extra=pool;extra;extra=(extra-1)&pool) {
                    if (count_bits(extra)+t!=6) continue;
                    int need_old=0,loss=0;
                    bool need_new=false;
                    ok=true;
                    for (int j=0;j<7;j++) if (i!=j) {
                        int p=count_bits(U[j]&U[i]);
                        int c=count_bits(extra&U[j]);
                        bool x=U[j]&w, y=kept>>j&1;
                        if (!c && (!x || !y)) { ok=false; break; }
                        // Largest possible exterior is 3 precisely as
                        // allowed by the three cases of the overlap table.
                        if (c==1 || (c==0 && p+t==8) || (c==2 && p+t==6)) continue;
                        if ((!x && p==3) || (!y && t==3)) continue;
                        loss++;
                        if (!x) need_old|=1<<j;
                        else if (!y) need_new=true;
                        else need_old=128; // unchargeable at n=5
                    }
                    if (ok) domains[q].rows.push_back({kept,extra,need_old,need_new,loss});
                }
            }
        }
        sort(domains.begin(),domains.end(),[](auto& x,auto& y){return x.rows.size()<y.rows.size();});
        V[0]=base;
    }

    bool grow(int depth,int target,int old_marks,int available,unsigned named) {
        if (target<0 || target>6-depth) return false;
        if (depth==6) {
            unsigned support=0;
            for (unsigned s:V) support|=s;
            for (unsigned u=support;u;u&=u-1) {
                int d=0;
                for (unsigned s:V) d+=!!(s&(u&-u));
                if (d<3) return false;
            }
            auto it=dictionary.find(name(V));
            assert(it!=dictionary.end());
            return binary_search(active.begin(),active.end(),it->second);
        }
        for (const Choice& x:domains[depth].rows) {
            if ((x.need_old&~old_marks) && old_marks>=0) continue;
            int payment=old_marks<0?x.loss:int(x.need_new);
            if (payment>available) continue;
            // Names of fresh points form an initial segment after each row.
            unsigned enlarged=named|x.extra;
            if ((enlarged&(enlarged+1))!=0) continue;
            unsigned v=x.kept|(x.extra<<7);
            unsigned used=x.extra;
            bool ok=true;
            for (int h=1;h<=depth;h++) {
                unsigned common=v&V[h];
                int d=count_bits(common>>7)+count_bits(common&127);
                if (d!=3 && d!=4) { ok=false; break; }
                used|=V[h]>>7;
            }
            if (!ok || count_bits(used)>5) continue;
            V[depth+1]=v;
            if (grow(depth+1,target-(count_bits(x.kept)==3),old_marks,
                     available-payment,enlarged)) return true;
        }
        return false;
    }
    int permits(int mask) {
        if (mask==0 && grow(0,6-a,-1,1,old)) return 2;
        return grow(0,5-a,mask,2-count_bits(mask),old);
    }
};

int row(Matrix g,int i) { return int((g>>(7*i))&127); }
bool test(int k) {
    for (int i=0;i<7;i++) {
        Reverse check(census::list[k],i);
        unsigned optional=off_diagonal[i]^row(graph[k],i);
        bool any=false;
        for (int m=0;m<128;m++) {
            result[k][i][m]=0;
            if ((m&~optional)!=0 || count_bits(m)>2) continue;
            result[k][i][m]=check.permits(m);
            any|=result[k][i][m]!=0;
        }
        if (!any) return false;
    }
    return true;
}

// Transport a possible partner to the original labels. For each pair of
// profiles, recover all seven marked neighborhoods at once as complements.
bool match(int k,const vector<int>& eligible) {
    array<int,7> perm{0,1,2,3,4,5,6};
    do {
        int rename[128]={};
        for (int i=0;i<7;i++) for (int m=0;m<(1<<i);m++)
            rename[m+(1<<i)]=rename[m]|(1<<perm[i]);
        Matrix first=0;
        for (int i=0;i<7;i++)
            first|=Matrix(rename[row(graph[k],i)])<<(7*perm[i]);
        for (int h:eligible) {
            if (first&graph[h]) continue;
            int i=0;
            for (;i<7;i++) {
                int j=perm[i];
                int v=off_diagonal[j]^row(first,j)^row(graph[h],j);
                int u=0;
                for (int l=0;l<7;l++) if (v>>perm[l]&1) u|=1<<l;
                int left=result[k][i][u],right=result[h][j][v];
                if (!left || !right || (u==0 && left==1 && right==1)) break;
            }
            if (i==7) return true;
        }
    } while (next_permutation(perm.begin(),perm.end()));
    return false;
}

int main() {
    census::build();
    for (int i=0;i<65536;i++) bits[i]=size_of(i);
    for (int i=0;i<7;i++) off_diagonal[i]=127^(1<<i);
    for (int k=0;k<2784;k++) {
        const Profile& r=census::list[k];
        dictionary[name(r)]=k;
        active.push_back(k);
        for (int i=0;i<7;i++) for (int j=0;j<7;j++) if (count_bits(r[i]&r[j])==3)
            graph[k]|=Matrix(1)<<(7*i+j);
    }
    assert(dictionary.size()==active.size());
    for (int pass=1;!active.empty();pass++) {
        vector<int> eligible,next;
        for (int k:active) if (test(k)) eligible.push_back(k);
        cout<<"Round "<<pass<<", all pivots "<<eligible.size()<<flush;
        for (int k:eligible) if (match(k,eligible)) next.push_back(k);
        cout<<", after simultaneous comparison "<<next.size()<<endl;
        if (next==active) return 1;
        active.swap(next);
    }
    cout<<"No class survives at N <= 200.\n";
}
