#include <bits/stdc++.h>
using namespace std;using A5=array<int,5>;using A6=array<int,6>;
int im4[6]={3,12,5,10,9,6}; // inside pair masks for 01|23,02|13,03|12.
vector<pair<int,int>> ed;int ID[5][5],PM[5][3][2];array<array<int,5>,24> pa[10];int aw[10][24];
struct Act{array<int,4>C;A5 O;int bb[5][18],ae[10][24];};vector<Act>G;int per[24][4];
int permask(int s,const array<int,4>&p){int z=0;for(int i=0;i<4;i++)if(s>>i&1)z|=1<<p[i];return z;}
int cv(A5 v){int z=0;for(int x:v)z=4*z+x;return z;}
void init(){for(int i=0;i<5;i++)for(int j=i+1;j<5;j++){ID[i][j]=ID[j][i]=ed.size();ed.push_back({i,j});}
for(int i=0;i<5;i++){int v[4],n=0;for(int k=0;k<5;k++)if(i!=k)v[n++]=k;for(int t=0;t<3;t++){PM[i][t][0]=ID[v[0]][v[t+1]];vector<int>other;for(int y=1;y<4;y++)if(y!=t+1)other.push_back(v[y]);PM[i][t][1]=ID[other[0]][other[1]];}}
array<int,4>p={0,1,2,3};int t=0;do{copy(p.begin(),p.end(),per[t++]);}while(next_permutation(p.begin(),p.end()));
for(int e=0;e<10;e++){auto [i,j]=ed[e];for(int t=0;t<24;t++){A5 row;int n=1;for(int k=0;k<5;k++)row[k]=(k==i||k==j)?per[t][0]:per[t][n++];pa[e][t]=row;aw[e][t]=cv(row);}}
do{if(permask(3,p)!=3&&permask(3,p)!=12)continue;A5 o={0,1,2,3,4};do{if(o[0]>2||o[1]>2||o[2]>2)continue;Act z{};z.C=p;z.O=o;
for(int i=0;i<5;i++)for(int s=0;s<18;s++){int cm=permask(im4[s/3],p),cc=find(im4,im4+6,cm)-im4;int e=PM[i][s%3][0],f=PM[i][s%3][1];auto [a,b]=ed[e];auto [c,d]=ed[f];int g=ID[o[a]][o[b]],h=ID[o[c]][o[d]],rr=o[i],v=0;while(v<3&&!((PM[rr][v][0]==g&&PM[rr][v][1]==h)||(PM[rr][v][0]==h&&PM[rr][v][1]==g)))v++;assert(v<3);z.bb[i][s]=3*cc+v;}
for(int e=0;e<10;e++)for(int t=0;t<24;t++){auto [a,b]=ed[e];A5 row;for(int i=0;i<5;i++)row[o[i]]=p[pa[e][t][i]];z.ae[e][t]=ID[o[a]][o[b]]*1024+cv(row);}G.push_back(z);}while(next_permutation(o.begin(),o.end()));}while(next_permutation(p.begin(),p.end()));assert(G.size()==96);}
long long labeledB=0,canonicalB=0,validB=0,nonemptyB=0,Alists=0,classes=0;map<int,long long>hist,orb;int want[3]={1,2,2},r[5][4],EL[6],ts[6],keys[6];A5 cur;vector<int>st;
using U=uint64_t;U comp[4096][6][64][3];int seq[6][180],sel[5],Ereq[5][5];long long fixSum;bool once=0;
void preRows(){if(once)return;once=1;for(int t=0;t<6;t++){int n=0;for(int w=0;w<4096;w++){int ct[4]={};for(int j=0;j<6;j++)ct[(w>>(2*j))&3]++;bool ok=1;for(int u=0;u<4;u++)ok&=(ct[u]==2-((im4[t]>>u)&1));if(ok)seq[t][n++]=w;}assert(n==180);}
 for(int x=0;x<4096;x++)for(int t=0;t<6;t++)for(int i=0;i<180;i++){int z=x^seq[t][i],m=0;for(int j=0;j<6;j++)if(!(z>>(2*j)&3))m|=1<<j;comp[x][t][m][i/64]|=1ull<<(i%64);}}
void goA(int d){if(!d){preRows();for(int i=0;i<5;i++)for(int j=0;j<i;j++){int m=0,e=ID[i][j];for(int v=0;v<6;v++)if(EL[v]==e)m|=1<<v;Ereq[i][j]=m;}}
 if(d==5){for(int j=0;j<6;j++){A5 row;for(int i=0;i<5;i++)row[i]=(sel[i]>>(2*j))&3;int e=EL[j],t=0;while(t<24&&pa[e][t]!=row)t++;assert(t<24);ts[j]=t;keys[j]=1024*e+cv(row);if(j&&keys[j-1]>keys[j])return;}
 Alists++;int fix=0;for(int g:st){A6 z;for(int j=0;j<6;j++)z[j]=G[g].ae[EL[j]][ts[j]];sort(z.begin(),z.end());fix+=equal(z.begin(),z.end(),keys);}fixSum+=fix;return;}
 int t=cur[d]/3;for(int h=0;h<3;h++){U q=h==2?((1ull<<52)-1):~0ull;for(int j=0;j<d;j++)q&=comp[sel[j]][t][Ereq[d][j]][h];while(q){int i=64*h+__builtin_ctzll(q);q&=q-1;sel[d]=seq[t][i];goA(d+1);}}}
void base(){labeledB++;st.clear();for(int g=0;g<96;g++){A5 v;for(int i=0;i<5;i++)v[G[g].O[i]]=G[g].bb[i][cur[i]];if(v>cur)return;if(v==cur)st.push_back(g);}canonicalB++;
int n[10]={};n[ID[0][1]]=n[ID[0][2]]=n[ID[1][2]]=n[ID[3][4]]=1;for(int i=0;i<5;i++){int s=cur[i];n[PM[i][s%3][0]]++;n[PM[i][s%3][1]]++;for(int j=0;j<4;j++)r[i][j]=2-((im4[s/3]>>j)&1);}int k=0;for(int e=0;e<10;e++)if(n[e]>2)return;else for(int l=n[e];l<2;l++)EL[k++]=e;assert(k==6);validB++;auto v=classes;fixSum=0;goA(0);assert(fixSum%st.size()==0);classes+=fixSum/st.size();if(v<classes)nonemptyB++;hist[st.size()]++;orb[st.size()]+=classes-v;}
void rec(int d){if(d==5){base();return;}for(int m=0;m<3;m++)if(want[m]){want[m]--;for(int s=m*6;s<m*6+6;s++){cur[d]=s;rec(d+1);}want[m]++;}}
int main(){init();rec(0);printf("D-base labelled %lld orbit reps %lld admissible %lld extendible %lld A-lists %lld full Hamming orbits %lld\n",labeledB,canonicalB,validB,nonemptyB,Alists,classes);for(auto [h,n]:hist)printf("stabilizer %d admissible bases %lld Hamming orbits %lld\n",h,n,orb[h]);}
