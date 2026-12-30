#include <bits/stdc++.h>
using namespace std;
const int NEG=-1000000000;
// Nonnegative caps with rank 0..m-1 score min(m-1-r,L), theta scaled separately.
// Rank sequence admissibility: pair goods in chronological order and rank <= own turn index.
int calc(const vector<int>&w,int i,int j,int h,int L){
 int m=w.size(),bi=count(w.begin(),w.end(),i),bj=count(w.begin(),w.end(),j),k=max(0,bj-h);
 if(!k)return 0; // vacuous; only used with other count tests 
 vector<int> turns,weights;int seen=0;
 for(int t=0;t<m;t++)if(w[t]==i||w[t]==j){
 turns.push_back(t);weights.push_back(w[t]==i?-1:(seen++<k?1:0));
 }
 vector<int>dp(m,NEG),dq(m,NEG);
 for(int u=0;u<(int)turns.size();u++){
  int z=u==0?0:NEG;
  fill(dq.begin(),dq.end(),NEG);
  for(int p=0;p<=turns[u];p++){
   if(u>0&&p>0)z=max(z,dp[p-1]);
   if(z>NEG)dq[p]=z+weights[u]*min(m-1-p,L);
  }
  dp.swap(dq);
 }
 return *max_element(dp.begin(),dp.end());
}
int main(){
 vector<int> theta={0,1,2,3,4,5,6,8,12,16,24,40}; // quarters
 long long words=0,caps=0,checks=0,maxgap=0;
 for(int m=0;m<=10;m++){
  int lim=1;for(int i=0;i<m;i++)lim*=3;
  for(int x=0;x<lim;x++){
   vector<int>w(m);int y=x;for(int t=0;t<m;t++){w[t]=y%3;y/=3;}
   int bc[2]={int(count(w.begin(),w.end(),0)),int(count(w.begin(),w.end(),1))};
   vector<int>opt(theta.size(),m);
   for(int h=0;h<=m;h++){
    bool done=true;for(int q=0;q<(int)theta.size();q++)if(opt[q]==m)done=false;
    if(done)break;
    if(abs(bc[0]-bc[1])>h)continue;
    vector<bool> ok(theta.size(),true);
    for(int i=0;i<2;i++){
     int j=1-i,k=max(0,bc[j]-h);if(k==0)continue;
     int delta=bc[i]-k;if(delta<0)abort();
     for(int L=0;L<m;L++){
      int v=calc(w,i,j,h,L);caps++;
      for(int q=0;q<(int)theta.size();q++)if(4*v-theta[q]*delta>0)ok[q]=false;
     }
    }
    for(int q=0;q<(int)theta.size();q++)if(ok[q])opt[q]=min(opt[q],h);
   }
   for(int i=0;i<(int)theta.size();i++)for(int j=i;j<(int)theta.size();j++){
    int add=(2*(theta[j]-theta[i])+3)/4; // ceil(2 delta)
    if(!(opt[j]<=opt[i]&&opt[i]<=opt[j]+add)){
     cerr<<"FAIL "<<m<<" "<<x<<" "<<theta[i]<<" "<<theta[j]<<" "<<opt[i]<<" "<<opt[j]<<endl;return 1;
    }
    maxgap=max(maxgap,(long long)(opt[i]-opt[j]));checks++;
   }words++;
  }
  cout<<"m="<<m<<" words="<<words<<" cap_DPs="<<caps<<" transfer_checks="<<checks<<" max_observed_gap="<<maxgap<<endl;
 }
}
