#include<bits/stdc++.h>
using namespace std;
struct Field {
 int p,k,q; vector<int> poly;vector<vector<int>> add,mul;vector<int> neg,inv;
 Field(int p_,vector<int> c):p(p_),k(c.size()),poly(c){
 q=1;for(int i=0;i<k;i++)q*=p;add.assign(q,vector<int>(q));mul=add;neg.assign(q,0);inv=neg;
 for(int a=0;a<q;a++)for(int b=0;b<q;b++){
 vector<int>x(k),y(k);int aa=a,bb=b;
 for(int i=0;i<k;i++){x[i]=aa%p;y[i]=bb%p;aa/=p;bb/=p;}
 int z=0;for(int i=k-1;i>=0;i--)z=p*z+(x[i]+y[i])%p;add[a][b]=z;
 vector<int> v(2*k-1);for(int i=0;i<k;i++)for(int j=0;j<k;j++)v[i+j]=(v[i+j]+x[i]*y[j])%p;
 for(int i=2*k-2;i>=k;i--)for(int j=0;j<k;j++)v[i-k+j]=(v[i-k+j]+p*p-v[i]*poly[j])%p;
 z=0;for(int i=k-1;i>=0;i--)z=p*z+v[i];mul[a][b]=z;
 if(add[a][b]==0)neg[a]=b;if(mul[a][b]==1)inv[a]=b;
 }
 for(int a=1;a<q;a++)if(!inv[a])throw runtime_error("not field");
 }
 int sub(int a,int b){return add[a][neg[b]];}
 int pow(int a,int e){int v=1;for(;e;e/=2,a=mul[a][a])if(e&1)v=mul[v][a];return v;}
};
int rankcheck(Field &F,int s,int d,int first,int last, const vector<int> *chosen=nullptr) {
 int q=F.q;vector<pair<int,int>> pts;for(int x=0;x<q;x++)for(int y=0;y<q;y++)if(F.add[F.pow(y,s)][y]==F.pow(x,s+1))pts.emplace_back(x,y);
 int n=pts.size();assert(n==s*s*s);
 vector<vector<unsigned char>> B(n);int rank=0,goal=n-(d+1)*(d+2)/2;
 vector<int> dirs; if(chosen) dirs=*chosen; else for(int a=first;a<last;a++)dirs.push_back(a);
 for(int a:dirs){
 vector<vector<int>> lines(q);
 for(int t=0;t<n;t++){auto [x,y]=pts[t];lines[a<0?x:F.sub(y,F.mul[a][x])].push_back(t);}
 for(auto &L:lines){
 if((int)L.size()<=d+1)continue;vector<int> z;
 for(int t:L)z.push_back(a<0?pts[t].second:pts[t].first);
 vector<int>den(d+1,1);
 for(int i=0;i<=d;i++)for(int j=0;j<=d;j++)if(i!=j)den[i]=F.mul[den[i]][F.sub(z[i],z[j])];
 for(int r=d+1;r<(int)L.size();r++){
 vector<unsigned char> row(n);row[L[r]]=1;
 for(int i=0;i<=d;i++){int u=F.inv[den[i]];for(int j=0;j<=d;j++)if(i!=j)u=F.mul[u][F.sub(z[r],z[j])];row[L[i]]=F.neg[u];}
 for(int i=0;i<n;i++)if(row[i]){
 if(B[i].empty()){
 int inv=F.inv[row[i]];for(int j=i;j<n;j++)row[j]=F.mul[row[j]][inv];B[i]=move(row);rank++;break;
 }else{
 int u=F.neg[row[i]];for(int j=i;j<n;j++)row[j]=F.add[row[j]][F.mul[B[i][j]][u]];
 }
 }
 if(rank==goal)return n-rank;
 }
 }
 }
 return n-rank;
}
int main(){
 vector<tuple<int,int,vector<int>>> fields={{2,2,{1,1}},{3,3,{1,0}},{2,4,{1,1,0,0}},{5,5,{2,0}},{2,8,{1,1,0,0,0,0}},{3,9,{2,1,0,0}}};
 for(auto [p,s,pol]:fields){
 Field F(p,pol);for(int d=1;d<s;d++){
 int expected=(d+1)*(d+2)/2;bool should=(s==2)||(s==p?d<=p-2:d<=s-s/p); int dim=rankcheck(F,s,d,should?0:-1,F.q);
 cout<<"s="<<s<<" d="<<d<<" dim="<<dim<<" code="<<expected<<" "<<(should==(dim==expected)?"PASS":"FAIL")<<endl;
 if(should!=(dim==expected))return 2; int h=s-d; int two=s*s*s-rankcheck(F,s,d,-1,1); int predicted=(s*s-s)*h+s*s*(h-1)-(s-1)*h*(h-1); if(two!=predicted){cout<<"Two direction FAIL "<<two<<" "<<predicted<<endl;return 3;} cout<<" two-direction-rank="<<two<<" PASS"<<endl;
 if(should && s>2){ int alpha=0; for(int a=2;a<F.q;a++){int y=a,o=1;while(y!=1 && o<F.q){y=F.mul[y][a];o++;}if(o==F.q-1){alpha=a;break;}} assert(alpha); int nonzero=(s!=p && d==s-s/p)?d+p:d+1; vector<int> dirs={0}; for(int k=0;k<nonzero;k++)dirs.push_back(F.pow(alpha,s*k)); int rankdim=rankcheck(F,s,d,0,0,&dirs); if(rankdim!=expected){cout<<" Constructed FAIL "<<rankdim<<endl;return 4;}cout<<" constructed "<<dirs.size()<<" finite directions PASS"<<endl;}
 }
 }
}
