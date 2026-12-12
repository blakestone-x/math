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
int napi_create_int32(Handle,int32_t,Handle*);int napi_create_function(Handle,const char*,size_t,Fn,void*,Handle*);int napi_set_named_property(Handle,Handle,const char*,Handle);
}
static void* data(Handle e,Handle v){int t;size_t n,o;void*p;Handle b;assert(!napi_get_typedarray_info(e,v,&t,&n,&p,&b,&o));return p;}
static int id[15][15];struct Q{int a,b,c,d,e,f;};static std::vector<Q> qs;
static void init(){int j=0;for(int a=0;a<15;a++)for(int b=a+1;b<15;b++)id[b][a]=id[a][b]=j++;
for(int a=0;a<15;a++)for(int b=a+1;b<15;b++)for(int c=b+1;c<15;c++)for(int d=c+1;d<15;d++)qs.push_back({id[a][c],id[b][d],id[a][b],id[c][d],id[a][d],id[b][c]});}
static int raw(I* L,I* H,I* ld,I* us){int passes=0;for(;;){int change=0;passes++;for(auto q:qs)for(int t=0;t<2;t++){int a=q.a,b=q.b,c=t?q.e:q.c,d=t?q.f:q.d;int ah=H[a],bh=H[b],cl=L[c],dl=L[d],i=ld[81*bh+9*cl+dl],j=ld[81*ah+9*cl+dl],u=us[81*ah+9*bh+dl],v=us[81*ah+9*bh+cl];if(i>ah||j>bh||u<cl||v<dl)return -1;if(i>L[a])L[a]=i,change++;if(j>L[b])L[b]=j,change++;if(u<H[c])H[c]=u,change++;if(v<H[d])H[d]=v,change++;}if(!change)return passes;}}
static int sss(I*L,I*H){struct E{int a,b;};E es[9][105];int ne[9]={};for(int a=0;a<15;a++)for(int b=a+1;b<15;b++){int k=id[a][b];if(L[k]==H[k])es[L[k]][ne[L[k]]++]={a,b};}auto side=[](int a,int b,int x){return (x-a+15)%15<(b-a+15)%15;};int change=0;for(int g=0;g<9;g++)for(int k=0;k<ne[g];k++){auto [a,b]=es[g][k];struct S{int x,s,t;bool h;};S src[15];int ns=0;for(int x=0;x<15;x++)if(x!=a&&x!=b){int i=id[a][x],j=id[b][x];if(L[i]==H[i]&&L[j]==H[j])src[ns++]={x,L[i],L[j],side(a,b,x)};}if(!ns)continue;for(int f=k;f<ne[g];f++)for(int v=0;v<2;v++){auto [c,d]=es[g][f];if(v)std::swap(c,d);E maps[2][225];int sizes[2]={};for(int y=0;y<15;y++)if(y!=c&&y!=d){int i=id[c][y],j=id[d][y];if(L[i]!=H[i]||L[j]!=H[j])continue;for(int z=0;z<ns;z++){auto [x,s,t,h]=src[z];if(L[i]==s&&L[j]==t){int k=(h==side(c,d,y));maps[k][sizes[k]++]={x,y};}}}for(int z=0;z<2;z++)for(int i=0;i<sizes[z];i++)for(int j=0;j<i;j++){auto [x,y]=maps[z][i];auto [u,w]=maps[z][j];if(x==u||y==w)return -1;int l=id[x][u],r=id[y][w];I lo=std::max(L[l],L[r]),hi=std::min(H[l],H[r]);if(lo>hi)return -1;if(L[l]!=lo||H[l]!=hi||L[r]!=lo||H[r]!=hi){L[l]=L[r]=lo;H[l]=H[r]=hi;change++;}}}}return change;}
using V2=std::array<I,2>;using V4=std::array<I,4>;
struct G {std::vector<int> order;std::vector<V2> rows[81];void add(int g,int a,int b){if(!rows[g].size())order.push_back(g);rows[g].push_back({I(a),I(b)});}};
static std::array<uint64_t,4> trapM[81][81];
static I ordD[2][729],ordU[2][729];
static void initExtra(){for(int s=1;s<256;s++){int v[8],k=0;for(int j=0;j<8;j++)if(s>>j&1)v[k++]=j+1;for(int j=0;j<k;j++){int x=v[j],y=v[k-1-j];for(int a=1;a<=x;a++)for(int b=x;b<=8;b++)for(int c=1;c<=y;c++)for(int d=y;d<=8;d++)trapM[9*a+b][9*c+d][s>>6]|=uint64_t(1)<<(s%64);}}
for(int st=0;st<2;st++){std::fill_n(ordD[st],729,9);for(int a=1;a<=8;a++)for(int b=1;b<=8;b++)for(int c=1;c<=8;c++)for(int e=1;e<=8;e++){int aa=std::min(a,b),ab=std::max(a,b),ba=std::min(c,e),bb=std::max(c,e);if(aa>ba||ab>bb||(!st&&aa==ba&&ab==bb)){auto &d=ordD[st][81*b+9*c+e],&u=ordU[st][81*a+9*b+e];d=std::min(d,I(a));u=std::max(u,I(c));}}}}
static int trap(I*L,I*H){G g;for(auto [a,b,c,d,e,f]:qs){int r=L[a];if(r!=H[a]||r!=L[b]||r!=H[b])continue;for(int t=0;t<2;t++){if(L[c]==H[c]&&L[d]==H[d]&&L[c]==L[d]){if(L[c]>=r)return -1;g.add(9*r+L[c],e,f);}std::swap(c,e);std::swap(d,f);}}
int ch=0;for(auto k:g.order){auto& ds=g.rows[k];if(ds.size()<2)continue;std::array<uint64_t,4> table;table.fill(~uint64_t(0));table[0]--;for(auto [a,b]:ds){auto v=trapM[9*L[a]+H[a]][9*L[b]+H[b]];uint64_t good=0;for(int j=0;j<4;j++)good|=(table[j]&=v[j]);if(!good)return -1;}
for(auto [a,b]:ds)for(int t=0;t<2;t++){int lo=9,hi=0;for(int j=L[a];j<=H[a];j++){auto v=trapM[10*j][9*L[b]+H[b]];if((table[0]&v[0])|(table[1]&v[1])|(table[2]&v[2])|(table[3]&v[3])){lo=std::min(lo,j);hi=j;}}if(!hi)return -1;if(lo>L[a]||hi<H[a])L[a]=lo,H[a]=hi,ch++;std::swap(a,b);}}
return ch;}
static int prod(I*L,I*H){G gp;int used=0,ch=0;for(auto [a,b,c,d,e,f]:qs){int r=L[a];if(r!=H[a]||r!=L[b]||r!=H[b])continue;for(int t=0;t<2;t++){if(L[c]==H[c]&&L[c]==L[d]&&L[d]==H[d]){gp.add(9*r+L[c],e,f);used|=1<<r;}std::swap(c,e);std::swap(d,f);}}if(!used)return 0;
std::vector<V4> qg[9];for(auto [a,b,c,d,e,f]:qs){auto add=[&](int a,int b,int c,int d,int e,int f){int r=L[a];if((used>>r&1)&&r==H[a]&&r==L[b]&&r==H[b])qg[r].push_back({I(c),I(d),I(e),I(f)});};add(a,b,c,d,e,f);add(c,d,a,b,e,f);add(e,f,a,b,c,d);}
auto enforce=[&](int a,int b,int c,int d,bool st){auto ld=ordD[st],us=ordU[st];int sl=ld[81*H[b]+9*L[c]+L[d]],tl=ld[81*H[a]+9*L[c]+L[d]],su=us[81*H[a]+9*H[b]+L[d]],tu=us[81*H[a]+9*H[b]+L[c]];if(sl>H[a]||tl>H[b]||su<L[c]||tu<L[d])return false;if(sl>L[a])ch++,L[a]=sl;if(tl>L[b])ch++,L[b]=tl;if(su<H[c])ch++,H[c]=su;if(tu<H[d])ch++,H[d]=tu;return true;};
for(auto g:gp.order){int r=g/9,l=g%9;for(auto [p,q]:gp.rows[g]){if(L[p]>=r&&L[q]>=r)return -1;if(L[p]>=r&&H[q]>=r)H[q]=r-1,ch++;if(L[q]>=r&&H[p]>=r)H[p]=r-1,ch++;
for(auto g1:gp.order){if(g1==g||r<g1/9||l>g1%9)continue;for(auto [s,t]:gp.rows[g1])if(!enforce(p,q,s,t,true))return -1;}
for(auto [x,y,z,w]:qg[r]){if(H[x]<=l&&H[y]<=l&&!enforce(z,w,p,q,H[x]<l||H[y]<l))return -1;if(H[z]<=l&&H[w]<=l&&!enforce(x,y,p,q,H[z]<l||H[w]<l))return -1;}}}
return ch;}
template<int mode>static Handle entry(Handle e,Handle info){size_t n=mode==1?4:2;Handle vs[4];assert(!napi_get_cb_info(e,info,&n,vs,nullptr,nullptr));auto ptr=[&](int i){return (I*)data(e,vs[i]);};int r=mode==1?raw(ptr(0),ptr(1),ptr(2),ptr(3)):mode==2?sss(ptr(0),ptr(1)):mode==3?trap(ptr(0),ptr(1)):prod(ptr(0),ptr(1));Handle x;assert(!napi_create_int32(e,r,&x));return x;}
extern "C" Handle napi_register_module_v1(Handle e,Handle out){init();initExtra();for(int m=1;m<=4;m++){const char* name=m==1?"raw":m==2?"sss":m==3?"trap":"prod";Handle x;assert(!napi_create_function(e,name,(size_t)-1,m==1?entry<1>:m==2?entry<2>:m==3?entry<3>:entry<4>,nullptr,&x));assert(!napi_set_named_property(e,out,name,x));}return out;}
