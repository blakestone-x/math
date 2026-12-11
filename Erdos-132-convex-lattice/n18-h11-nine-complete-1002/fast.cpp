#include <cstddef>
#include <cstdint>
#include <algorithm>
#include <array>
#include <cassert>
#include <vector>
#include <string>
using Handle=void*;using Fn=Handle(*)(Handle,Handle);using I=uint8_t;
extern "C"{
int napi_get_cb_info(Handle,Handle,size_t*,Handle*,Handle*,Handle*);
int napi_get_typedarray_info(Handle,Handle,int*,size_t*,void**,Handle*,size_t*);
int napi_get_value_int32(Handle,Handle,int32_t*);int napi_create_int32(Handle,int32_t,Handle*);int napi_create_function(Handle,const char*,size_t,Fn,void*,Handle*);int napi_set_named_property(Handle,Handle,const char*,Handle);
}
static void* data(Handle e,Handle v){int t;size_t n,o;void*p;Handle b;assert(!napi_get_typedarray_info(e,v,&t,&n,&p,&b,&o));return p;}
static int id[11][11];struct Q{int a,b,c,d,e,f;};static std::vector<Q> qs;
static void init(){int j=0;for(int a=0;a<11;a++)for(int b=a+1;b<11;b++)id[b][a]=id[a][b]=j++;
for(int a=0;a<11;a++)for(int b=a+1;b<11;b++)for(int c=b+1;c<11;c++)for(int d=c+1;d<11;d++)qs.push_back({id[a][c],id[b][d],id[a][b],id[c][d],id[a][d],id[b][c]});}
static int raw(I* L,I* H,I* ld,I* us){int passes=0;for(;;){int change=0;passes++;for(auto q:qs)for(int t=0;t<2;t++){int a=q.a,b=q.b,c=t?q.e:q.c,d=t?q.f:q.d;int ah=H[a],bh=H[b],cl=L[c],dl=L[d],i=ld[100*bh+10*cl+dl],j=ld[100*ah+10*cl+dl],u=us[100*ah+10*bh+dl],v=us[100*ah+10*bh+cl];if(i>ah||j>bh||u<cl||v<dl)return -1;if(i>L[a])L[a]=i,change++;if(j>L[b])L[b]=j,change++;if(u<H[c])H[c]=u,change++;if(v<H[d])H[d]=v,change++;}if(!change)return passes;}}
static int sss(I*L,I*H){struct E{int a,b;};E es[10][55];int ne[10]={};for(int a=0;a<11;a++)for(int b=a+1;b<11;b++){int k=id[a][b];if(L[k]==H[k])es[L[k]][ne[L[k]]++]={a,b};}auto side=[](int a,int b,int x){return (x-a+11)%11<(b-a+11)%11;};int change=0;for(int g=0;g<10;g++)for(int k=0;k<ne[g];k++){auto [a,b]=es[g][k];struct S{int x,s,t;bool h;};S src[11];int ns=0;for(int x=0;x<11;x++)if(x!=a&&x!=b){int i=id[a][x],j=id[b][x];if(L[i]==H[i]&&L[j]==H[j])src[ns++]={x,L[i],L[j],side(a,b,x)};}if(!ns)continue;for(int f=k;f<ne[g];f++)for(int v=0;v<2;v++){auto [c,d]=es[g][f];if(v)std::swap(c,d);E maps[2][121];int sizes[2]={};for(int y=0;y<11;y++)if(y!=c&&y!=d){int i=id[c][y],j=id[d][y];if(L[i]!=H[i]||L[j]!=H[j])continue;for(int z=0;z<ns;z++){auto [x,s,t,h]=src[z];if(L[i]==s&&L[j]==t){int k=(h==side(c,d,y));maps[k][sizes[k]++]={x,y};}}}for(int z=0;z<2;z++)for(int i=0;i<sizes[z];i++)for(int j=0;j<i;j++){auto [x,y]=maps[z][i];auto [u,w]=maps[z][j];if(x==u||y==w)return -1;int l=id[x][u],r=id[y][w];I lo=std::max(L[l],L[r]),hi=std::min(H[l],H[r]);if(lo>hi)return -1;if(L[l]!=lo||H[l]!=hi||L[r]!=lo||H[r]!=hi){L[l]=L[r]=lo;H[l]=H[r]=hi;change++;}}}}return change;}


static int circle(I* L,I* H,int diam){std::vector<int> groups;int qi=0;for(int a=0;a<11;a++)for(int b=a+1;b<11;b++)for(int c=b+1;c<11;c++)for(int d=c+1;d<11;d++){
auto q=qs[qi++];auto equal=[&](int i,int j){return L[i]==H[i]&&L[j]==H[j]&&L[i]==L[j];};if(!equal(q.a,q.b)||(!equal(q.c,q.d)&&!equal(q.e,q.f)))continue;
int w=(1<<a)|(1<<b)|(1<<c)|(1<<d);for(int j=0;j<(int)groups.size();j++)if(__builtin_popcount((unsigned)(w&groups[j]))>=3){w|=groups[j];groups.erase(groups.begin()+j);j=-1;}if(__builtin_popcount((unsigned)w)>=11&&(w&diam)==diam)return 0;groups.push_back(w);}return 1;}
static Handle circle_entry(Handle e,Handle info){size_t n=3;Handle vs[3];assert(!napi_get_cb_info(e,info,&n,vs,nullptr,nullptr));int32_t diam;assert(!napi_get_value_int32(e,vs[2],&diam));int r=circle((I*)data(e,vs[0]),(I*)data(e,vs[1]),diam);Handle x;assert(!napi_create_int32(e,r,&x));return x;}

template<int mode>static Handle entry(Handle e,Handle info){size_t n=mode==1?4:2;Handle vs[4];assert(!napi_get_cb_info(e,info,&n,vs,nullptr,nullptr));auto ptr=[&](int i){return (I*)data(e,vs[i]);};int r=mode==1?raw(ptr(0),ptr(1),ptr(2),ptr(3)):sss(ptr(0),ptr(1));Handle x;assert(!napi_create_int32(e,r,&x));return x;}
extern "C" Handle napi_register_module_v1(Handle e,Handle out){init();{Handle x;assert(!napi_create_function(e,"circle",(size_t)-1,circle_entry,nullptr,&x));assert(!napi_set_named_property(e,out,"circle",x));}for(int m=1;m<=2;m++){const char* name=m==1?"raw":"sss";Handle x;assert(!napi_create_function(e,name,(size_t)-1,m==1?entry<1>:entry<2>,nullptr,&x));assert(!napi_set_named_property(e,out,name,x));}return out;}
