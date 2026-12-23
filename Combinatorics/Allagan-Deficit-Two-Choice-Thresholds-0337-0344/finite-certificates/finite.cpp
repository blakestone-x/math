#include <bits/stdc++.h>
using namespace std; using ll=long long; ll L, powL[20], U, minS, minT, nS,nT,nC; vector<int> S; vector<vector<int>> cov; int z[15], rems[5]; vector<int> ord;
void leafS(){ll w=0;for(auto &c:cov){ll p=powL[L-c.size()];for(int i:c)p*=z[i];w+=p;}minS=min(minS,w);nS++;}
void recS(int k){if(k==10){for(int i=0;i<5;i++)z[i]=rems[i];leafS();return;}int idx=ord[k],s=S[idx],h=L;for(int i=0;i<5;i++)if((s>>i)&1)h=min<ll>(h,rems[i]);for(int v=0;v<=h;v++){z[idx]=v;for(int i=0;i<5;i++)if((s>>i)&1)rems[i]-=v;recS(k+1);for(int i=0;i<5;i++)if((s>>i)&1)rems[i]+=v;}}
void taskS(){vector<vector<int>> Es={{},{3},{3,5},{3,5,9},{3,5,9,17},{3,5,6}};for(int e=0;e<6;e++){S.clear();cov.clear();for(int i=0;i<5;i++)S.push_back(1<<i);for(int i=0;i<5;i++)for(int j=i+1;j<5;j++){int p=(1<<i)|(1<<j);if(find(Es[e].begin(),Es[e].end(),p)==Es[e].end())S.push_back(p);}for(int p:Es[e])S.push_back(31^p);assert(S.size()==15);for(int m=1;m<1<<15;m++)if(__builtin_popcount(m)<=5){int a=0;for(int i=0;i<15;i++)if(m>>i&1)a|=S[i];if(a!=31)continue;bool ok=true;for(int i=0;i<15;i++)if(m>>i&1){int b=0;for(int j=0;j<15;j++)if(i!=j&&(m>>j&1))b|=S[j];if(b==31){ok=false;break;}}if(ok){vector<int> cc;for(int i=0;i<15;i++)if(m>>i&1)cc.push_back(i);cov.push_back(cc);}}
ord.resize(10);iota(ord.begin(),ord.end(),5);stable_sort(ord.begin(),ord.end(),[](int a,int b){return __builtin_popcount(S[a])>__builtin_popcount(S[b]);});fill(rems,rems+5,L);minS=LLONG_MAX;nS=0;recS(0);cout<<"S "<<L<<" "<<e<<" "<<nS<<" "<<minS<<" "<<U<<endl;}}
int X[3],Ui[3], aa[3],bb[3];
void calcT(int t){ll w=Ui[0]*Ui[1]*Ui[2]; for(int i=0;i<3;i++){int j=(i+1)%3,k=(i+2)%3;w+=L*(X[i]*Ui[i]+X[j]*X[k]);}
 int u[3],x[3];for(int i=0;i<3;i++){u[i]=Ui[i]-aa[i];x[i]=X[i]-bb[i];}
 for(int j0=0;j0<=L-t;j0++){int q=L-t-j0,kB=L-2,f=q/kB,r=q%kB;ll pi=1;for(int i=0;i<kB;i++)pi*=L-f-(i<r);ll loss=(L-j0)*u[0]*u[1]*u[2];for(int i=0;i<3;i++){int j=(i+1)%3,k=(i+2)%3;loss+=L*(ll)x[i]*u[i]*(L-j0-aa[j]-aa[k])+L*(ll)x[j]*x[k]*(L-j0-aa[i]);}
 ll val=powL[L-1]*w-loss*pi; nT++; minT=min(minT,val);if(val<=U*L*L){cout<<"T_CAND "<<L<<" "<<val<<" ";for(int i:X)cout<<i<<",";cout<<" ";for(int i:aa)cout<<i<<",";cout<<" ";for(int i:bb)cout<<i<<",";cout<<" "<<j0<<endl;}}
}
void recT(int k,int t){if(k==6){calcT(t);return;}int i=k%3,h=min<ll>(L-t,k<3?Ui[i]:X[i]);for(int z=0;z<=h;z++){if(k<3)aa[i]=z;else bb[i]=z;recT(k+1,t+z);}}
void taskT(){nT=0;minT=LLONG_MAX;for(X[0]=L;X[0]>=1;X[0]--)for(X[1]=X[0];X[1]>=1;X[1]--)if(X[0]+X[1]<=L)for(X[2]=X[1];X[2]>=1;X[2]--){if(X[0]+X[2]>L||X[1]+X[2]>L)continue;for(int i=0;i<3;i++)Ui[i]=L-X[(i+1)%3]-X[(i+2)%3];recT(0,0);}cout<<"T "<<L<<" "<<nT<<" "<<minT<<" "<<U*L*L<<endl;}
struct Trip{int u,v,g;};vector<Trip> ts;vector<int> chosen;int cn=0;
void calcC(int a,int b){if(a>b)return;vector<Trip> p;for(int i:chosen)p.push_back(ts[i]);while(p.size()<L)p.push_back(ts[0]);ll PA=1,PD=1,P0=1,E=0;vector<int> r;for(auto t:p){PA*=L-t.u;PD*=L-t.v;r.push_back(L-t.u-t.v+t.g);P0*=r.back();}for(int i=0;i<L;i++){ll w=(p[i].u-p[i].g)*(p[i].v-p[i].g);for(int j=0;j<L;j++)if(i!=j)w*=r[j];E+=w;}
for(int j0=0;j0<=min(L-a,L-b);j0++){ll C=L*(a+b-L+j0)+(L-a-j0)*(L-b-j0);ll num=powL[L+2]-L*a*PA-L*b*PD+C*P0+L*E;nC++;if(num<=U*L*L){cn++;cout<<"C_CAND "<<L<<" "<<num<<" "<<a<<" "<<b<<" "<<j0<<" ";for(auto t:p)cout<<t.u<<","<<t.v<<","<<t.g<<";";cout<<endl;}}
}
void recC(int last,int a,int b){if(a>b&&b==L) return; // impossible a>b when b=L except none
 calcC(a,b); if(chosen.size()==L)return;for(int j=last;j>=1;j--){auto t=ts[j];if(a+t.u>L||b+t.v>L)continue;chosen.push_back(j);recC(j,a+t.u,b+t.v);chosen.pop_back();}}
void taskC(){ts.clear();for(int u=0;u<=L;u++)for(int v=0;v<=L;v++)for(int g=0;g<=min(u,v);g++)if(u+v-g<=L)ts.push_back({u,v,g});cn=0;nC=0;recC(ts.size()-1,0,0);cout<<"C "<<L<<" "<<nC<<" "<<cn<<endl;}
int main(int argc,char**argv){L=atoi(argv[1]);powL[0]=1;for(int i=1;i<=L+2;i++)powL[i]=powL[i-1]*L;auto pw=[](ll a,int k){ll z=1;while(k--)z*=a;return z;}; U=powL[L]-2*pw(L-1,L)+pw(L-2,L)+L*pw(L-2,L-2);string mode=argc>2?argv[2]:"all";if(mode=="S"||mode=="all")taskS();if(mode=="T"||mode=="all")taskT();if(mode=="C"||mode=="all")taskC();}

