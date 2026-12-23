// Explore two signed labels in every class modulo t. The zero class of targets is exempt.
// Counts of recursive calls are for reproducibility only.
#include <iostream>
#include <vector>
#include <bitset>
#include <algorithm>
using namespace std;
using Mask=bitset<512>;
int t,b,w,n,r,s,f,a[64],counts[101]; long long nodes=0;
Mask need;
Mask bit(int x){
  x=abs(x)%n; Mask u;
  if(x%t)u[min(x,n-x)]=1;
  return u;
}
bool rec(int k,int st,Mask S,int remain){
 nodes++;
 if((S&need)==need){for(int i=0;i<k;i++)cout<<a[i]<<" ";cout<<" f="<<f<<"\n";return true;}
 if(k==r||(need.count()-S.count())>remain)return false;
 int j=0;while(j<t&&counts[j]==b)j++;
 if(j>=t)return false;
 int inc=(j==0||2*j==t)?2:1;
 for(int i=j+(st/t)*t;i<(inc==2?n/2+(n%2):n);i+=t){
  if(!i||i<st)continue;
  if(inc==2 && 2*i==n)continue;
  int rem=remain;
  Mask A=S;
  for(int z=0;z<k;z++){
    int x=(a[z]+i)%t,y=(i-a[z])%t;
    if(x){A|=bit(a[z]+i);rem--;}
    if(y){A|=bit(a[z]-i);rem--;}
  }
  if(f){ A|=bit(i);rem-=(i%t!=0);}
  if(f==2){ A|=bit(n/2-i);rem-=((n/2-i)%t!=0);}
  counts[j]+=inc;if(inc==1)counts[t-j]++;
  a[k]=i;
  if(rec(k+1,counts[j]<b?i+1:0,A,rem))return true;
  counts[j]-=inc;if(inc==1)counts[t-j]--;
 }
 return false;
}
int main(){
b=2;
for(t=6;t<=10;t++)for(w=1;w<=b*b*t/2;w++){
 n=t*w;
 int den=t*b*t*b;
 if((n+den)*(n+den)<=2*den*den)continue;
 for(f=t*b%2;f<=2;f+=2){
 if(f==2&&n%2)continue;
 fill(counts,counts+t,0);
 if(f) counts[0]++;
 if(f==2)counts[n/2%t]++;
 if(counts[0]%2!=b%2||(!(t%2)&&counts[t/2]%2!=b%2))continue;
 r=(t*b-f)/2;
 need.reset();for(int j=1;j<=n/2;j++)if(j%t)need[j]=1;
 Mask S;if(f==2)S|=bit(n/2);
 int rem=0;
 vector<int> lab;
 for(int j=0;j<=t/2;j++)for(int k=counts[j];k<b;k+=1+(j==0||j*2==t))lab.push_back(j);
 for(int i=0;i<r;i++){
  if(f&&lab[i]%t)rem++;
  if(f==2&&(n/2-lab[i])%t)rem++;
  for(int j=0;j<i;j++)rem+=(lab[i]!=lab[j])+((lab[i]+lab[j])%t!=0);
 }
 if(need.count()-S.count()>rem)continue;
 cout<<"t="<<t<<" b="<<b<<" w="<<w<<" f="<<f<<" slack="<<int(rem-need.count()+S.count())<<flush; nodes=0;
 if(rec(0,0,S,rem)){cout<<"HIT "<<n<<endl;return 0;}
 cout<<" failed "<<nodes<<endl;
 }
}
}
