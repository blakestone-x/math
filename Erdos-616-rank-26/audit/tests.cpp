// Appended by check.sh to the verifier definitions, in place of main().
// Reference calculations use explicit sets of at most 64 labeled points.
#include <bitset>
#include <random>

namespace crosscheck {
using Points = bitset<64>;
using Edges = array<Points,257>; // index by one-bit label, last is at most 256

void check(bool ok, const char* message, int depth, int trial) {
    if (!ok) {
        cerr << "Failed " << message << " at depth " << depth
             << ", trial " << trial << '\n';
        exit(1);
    }
}

// Recompute every byte by intersecting the indicated sets of points directly.
string reference(const Edges& e, const Label& p) {
    string key;
    for (int mask=1; mask<(1<<p.size())-1; ++mask) {
        if ((mask & (mask-1)) == 0) continue;
        Points common;
        common.set();
        for (size_t j=0; j<p.size(); ++j)
            if (mask & (1<<j)) common &= e[p[j]];
        key.push_back(char(common.count()));
    }
    return key;
}

// Populate the globals consulted by Node::possible from raw membership.
// For the tuple test, also save the five-label keys to probe individually.
struct Keys {
    set<string> empty, occupied;
};

void allow(const Edges& e, int n, Keys* five=nullptr) {
    int b=n/2;  // the latest assigned label, with n the proposed one
    for (int i=1; i<b; i*=2) {
        Points common=e[i]&e[b]&e[n];
        if (common.count()<=5) {
            Triangle t{int((e[b]&e[n]).count()),int((e[i]&e[n]).count()),
                       int((e[i]&e[b]).count()),int(common.count())};
            sort(t.begin(),t.begin()+3);
            faces.insert(t);
        }
        for (int j=1; j<i; j*=2) {
            Points four=common&e[j];
            if (four.none()) live.insert(reference(e,{j,i,b,n}));
            if (!five) continue;
            for (int k=1; k<j; k*=2) {
                auto& keys=(four&e[k]).none() ? five->empty : five->occupied;
                keys.insert(reference(e,{k,j,i,b,n}));
            }
        }
    }
}

void reset() {
    faces.clear();
    live.clear();
    dead.clear();
}

void tuples() {
    mt19937 rng(256);
    long long passed=0, shortPairs=0, triples=0, quartets=0, quintuples=0;
    for (int d=5; d<=8; ++d) for (int trial=0; trial<1000; ++trial) {
        reset();
        Node t;
        int n=t.n=1<<d;
        Cell y{};
        Edges e{};
        // Explicit Fisher-Yates steps give a portable test sequence.
        for (int bit=1; bit<=n; bit*=2) {
            int order[64];
            for (int i=0; i<64; ++i) order[i]=i;
            for (int i=63; i>0; --i) swap(order[i],order[rng()%(i+1)]);
            for (int i=0; i<26; ++i) e[bit].set(order[i]);
        }
        for (int point=0; point<64; ++point) {
            int cell=0;
            for (int bit=1; bit<n; bit*=2) if(e[bit][point]) cell+=bit;
            if (cell) ++t.c[cell];
            if (e[n][point]) ++y[cell];
        }
        t.init();
        Keys keys;
        allow(e,n,&keys);
        // A full intersection that is nonempty must not trigger a lookup
        // of an exclusion for an empty intersection. Avoid ambiguous keys.
        for (const auto& key:keys.occupied)
            if (!keys.empty.count(key)) dead.insert(key);
        if ((e[n]&e[n/2]).count()<6) {
            check(!t.possible(y),"short pair",d,trial);
            ++shortPairs;
            continue;
        }
        check(t.possible(y),"positive tuple test",d,trial);
        ++passed;
        // Each single change below must force rejection on its own.
        const auto savedFaces=faces;
        const auto savedLive=live;
        for (const auto& key:savedFaces) {
            faces.erase(key);
            check(!t.possible(y),"triple key",d,trial);
            faces.insert(key);
            ++triples;
        }
        for (const auto& key:savedLive) {
            live.erase(key);
            check(!t.possible(y),"quartet key",d,trial);
            live.insert(key);
            ++quartets;
        }
        for (const auto& key:keys.empty) {
            dead.insert(key);
            check(!t.possible(y),"five-label key",d,trial);
            dead.erase(key);
            ++quintuples;
        }
    }
    cout << passed << " accepted test tuples, " << shortPairs << " short pairs.\n"
         << triples << " triple, " << quartets << " quartet and "
         << quintuples << " five-label key tests.\n";
}

// Sixteen labeled points lie in nonexterior child cells. The first five
// are forbidden. A proposed edge takes u[j] points of each parent cell j.
// Outside all assigned edges, arbitrary additional points are available.
void splits() {
    mt19937 rng(55);
    long long tests=0, feasible=0, total=0;
    for (int d=5; d<=8; ++d) for (int trial=0; trial<500; ++trial) {
        reset();
        Node t;
        int n=t.n=1<<d, b=n/2;
        vector<int> parents{0};
        for (int k=0; k<4; ++k) parents.push_back(1+rng()%(b-1));
        Request out;
        Cell u{},v{};
        int cells[16];
        Edges base{};
        for (int i=0; i<16; ++i) {
            int j=parents[(i<5)+rng()%(5-(i<5))];
            int h=cells[i]=j+((!j || rng()%3!=0) ? b : 0);
            ++t.c[h];
            for (int bit=1; bit<n; bit*=2) if (h&bit) base[bit].set(i);
            if (i<5) ++out.ban[h];
            else if (rng()%4) ++u[j];
        }
        u[0]+=rng()%4;
        t.init();

        set<Cell> expected;
        for (int subset=0; subset<(1<<11); ++subset) {
            if (bitset<11>(subset).count()<6) continue;
            Cell candidate{};
            int inside=0;
            for (int p=5; p<16; ++p) if ((subset>>(p-5))&1) {
                ++candidate[cells[p]];
                inside+=cells[p]>=b;
            }
            if (inside<6 || candidate[b]>u[0]) continue;
            bool fits=true;
            for (int j:parents)
                if (j && candidate[j]+candidate[j+b]!=u[j]) fits=false;
            if (!fits) continue;
            candidate[0]=u[0]-candidate[b];
            if (!expected.insert(candidate).second) continue;

            // Enable every triple and quartet that can arise from an
            // explicitly feasible split. No five-label key is excluded.
            Edges e=base;
            for (int p=5; p<16; ++p) if ((subset>>(p-5))&1) e[n].set(p);
            for (int p=0; p<candidate[0]; ++p) e[n].set(16+p);
            allow(e,n);
        }
        t.split(u,out,v,b-1,6);
        check(out.options.size()<=60,"test instance exceeded cutoff",d,trial);
        const set<Cell> actual(out.options.begin(),out.options.end());
        check(actual==expected,"split options",d,trial);
        check(actual.size()==out.options.size(),"duplicate split",d,trial);
        ++tests;
        if (!actual.empty()) ++feasible;
        total+=actual.size();
    }
    cout << tests << " split tests, " << feasible << " feasible, "
         << total << " distinct options summed over tests.\n";
}
} // namespace crosscheck

int main() {
    crosscheck::tuples();
    crosscheck::splits();
    cout << "All audit checks passed.\n";
}
