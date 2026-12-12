// Use exactly the verifier and the deductions in check.cpp.
#define main rank31_replay
#include "check.cpp"
#undef main
// Run after all quartet exclusions. In each ordered companion type,
// an A,C singleton in cell 5 forces hits in both cells 11 and 9.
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
int main(){
 require(rank31_replay()==0);
 check_pivots(4,4);
 check_pivots(3,4);
 check_pivots(4,3);
}
