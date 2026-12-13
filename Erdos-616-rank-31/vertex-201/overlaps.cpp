// Replay the rank-31 certificate and check one extra table at exterior overlap 3.
#define main old_main
#include "../check.cpp"
#undef main
// This is the pivot step in ../pivots.cpp, with the same parameters.
void check_pivots(int i,int j){
 const A t=tight(i,j);
 require(live.count(code(transform(t),perm4[0])));
 Case q(t);
 masks();
 int pivots=0;
 vector<Cell> pending;
 for(const auto& e:q.list){
    const auto& f=e.take;
    if(f[5]!=1 || f[7] || f[13])continue;
    ++pivots;
    if(f[11]==1 && f[9]>=1)continue;
    Cell trial{};
    copy(f.begin(),f.end(),trial.begin());
    pending.push_back(trial);
 }
 const int exceptions=pending.size();
 steps=0; limit=9; rootcap=1200;
 for(int pass=0;pass<2 && !pending.empty();pass++){
    width=pass?220:125; trialcount=pass?4:3; maxs=pass?550:350;
    Node n;
    n.n=16;
    copy(t.begin(),t.end(),n.c.begin());
    n.init();
    Cell ban{};
    n.ban(q,ban,1,6);
    stable_sort(n.requests.begin(),n.requests.end(),[](const Request& a,const Request& b){
       return a.options.size()<b.options.size();
    });
    if(int(n.requests.size())>width)n.requests.resize(width);
    // Each trial assumes just one fifth edge. A true return is
    // inconclusive. Retain that trace for a wider second search.
    vector<Cell> next;
    for(const auto& e:pending)if(n.trial(e))next.push_back(e);
    pending=move(next);
 }
 require(pending.empty());
 cout<<"("<<i<<","<<j<<") pivots: "<<pivots<<" traces, "<<exceptions
     <<" exceptions refuted in "<<steps<<" nodes."<<endl;
}

void check_extra(int i, int j) {
    Case catalog(tight(i,j));
    int count=0;
    for (const Candidate& candidate : catalog.list) {
        const A& f=candidate.take;
        if (f[7] || f[5]+f[13]!=1 || f[8]!=3) continue;
        if (!f[13] && !f[11]) continue; // already excluded by the pivot test
        ++count;
        const int k=f[3]+f[11];
        require(k==3 || k==4);
        // c=0 demands two four-overlaps. c=2 demands two three-overlaps.
        require(f[9]==1 || (i==4 && k==4 && f[9]==0)
                        || (i==3 && k==3 && f[9]==2));
    }
    cout<<"("<<i<<","<<j<<") exterior overlap 3: "<<count
        <<" traces pass the extra-point test.\n";
}
int main() {
    require(old_main()==0);
    for (auto [i,j] : {make_pair(4,4),make_pair(3,4),make_pair(4,3)})
        check_pivots(i,j);
    for (auto [i,j] : {make_pair(4,4),make_pair(3,4),make_pair(4,3)})
        check_extra(i,j);
}
