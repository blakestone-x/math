// Exact dyadic polynomial check of equations (21), (23), (24).
// Every intermediate coefficient is a dyadic rational of small numerator;
// JavaScript Number arithmetic is exact here. BigInt rational arithmetic is
// used below instead, so every identity is checked without floating point.
const assert = (b, m) => { if(!b) throw Error(m); };
const gcd=(a,b)=>{a=a<0n?-a:a;b=b<0n?-b:b;while(b){[a,b]=[b,a%b]}return a;};
function Q(a,b=1n){a=BigInt(a); b=BigInt(b); assert(b!==0n,'den'); if(b<0n){a=-a;b=-b}let g=gcd(a,b); return [a/g,b/g];}
const qadd=([a,b],[c,d])=>Q(a*d+b*c,b*d);
const qmul=([a,b],[c,d])=>Q(a*c,b*d);
const qstr=([a,b])=>b===1n?String(a):a+'/'+b;
const add=(...ps)=>{let o={};for(let p of ps)for(let [k,v]of Object.entries(p))o[k]=qadd(o[k]??Q(0),v);return o;};
const sc=(a,p,b=1)=>Object.fromEntries(Object.entries(p).map(([k,v])=>[k,qmul(Q(a,b),v)]));
const mul=(p,q)=>{let o={};for(let [j,a]of Object.entries(p))for(let [k,b]of Object.entries(q)){let [u,v]=j.split(',').map(Number),[x,y]=k.split(',').map(Number),r=`${u+x},${v+y}`;o[r]=qadd(o[r]??Q(0),qmul(a,b));}return o;};
const sq=p=>mul(p,p),cu=p=>mul(sq(p),p);
function check(name,p,expected){let ans={};for(const [key,val] of Object.entries(p))if(val[0]!==0n)ans[key]=qstr(val);const keys=[...new Set([...Object.keys(ans),...Object.keys(expected)])].sort();for(const key of keys)assert(ans[key]===expected[key],name+' '+key+': '+ans[key]+' != '+expected[key]);console.log(name,JSON.stringify(ans));}
const X={'1,0':Q(1)},Y={'0,1':Q(1)};
const sum=add(X,Y),diff=add(X,sc(-1,Y));
// At v, scale P,Q,a,b by sqrt(2) so all polynomials are rational.
const Xu=X,Yu=Y,Av=sc(-1,sum,2),Bv=sc(-1,add(sc(3,X),Y),2),Xv=sc(-1,sum),Yv=diff;
const Au=sc(1,X,2),Bu=add(sc(-1,X),sc(-1,Y,2));
function hvals(X,Y,scaleNumer=1,scaleDenom=1){
 let C=sc(scaleNumer,add(sq(X),sc(-1,sq(Y))),scaleDenom);
 let S=sc(2*scaleNumer,mul(X,Y),scaleDenom);
 return {hr:add(sc(9,C),S),ht:sc(-9,S),
   hrr:add(sc(45,C),sc(13,S)),hrt:add(sc(-45,S),sc(6,C)),htt:add(sc(-45,C),S)};
}
const hu=hvals(Xu,Yu),hv=hvals(Xv,Yv,1,2);
function g2(X,Y,A,B){return add(sc(6,mul(X,add(sq(A),sc(-1,sq(B))))),sc(-12,mul(Y,mul(A,B))));}
function g3div6(X,Y,A,B){return add(mul(X,add(cu(A),sc(-3,mul(A,sq(B))))),sc(-1,mul(Y,add(sc(3,mul(sq(A),B)),sc(-1,cu(B))))));}
function h1(h,A,B){return add(mul(h.hr,A),mul(h.ht,B));}
function h2(h,A,B){return add(mul(h.hrr,sq(A)),sc(2,mul(h.hrt,mul(A,B))),mul(h.htt,sq(B)));}
function g1(X,Y,A,B){return add(sc(3,mul(X,A)),sc(-3,mul(Y,B)));}
const d2=add(g1(Xu,Yu,Au,Bu),sc(-1,g1(Xv,Yv,Av,Bv),2));
check('B2_before_h',d2,{'2,0':'-3/2','1,1':'3','0,2':'3/2'});
const U=add(sc(1,g2(Xu,Yu,Au,Bu),4),sc(1,h1(hu,Au,Bu),2));
// E_r^v*sqrt(2): D^2g[v] times C^2 carries (sqrt2)^-3,
// grad h[v] times C carries (sqrt2)^-1.
const V=add(sc(1,g2(Xv,Yv,Av,Bv),8),sc(1,h1(hv,Av,Bv),2));
check('U',U,{'3,0':'9/8','2,1':'19/2','1,2':'21/8'});
check('V',V,{'3,0':'-49/8','2,1':'-37/8','1,2':'31/8','0,3':'19/8'});
const Dt=add(V,sc(-1,U)),Dvt=add(V,sc(-2,U));
const P=add(g1(Xu,Yu,U,Dt),sc(-1,g1(Xv,Yv,V,Dvt),2),
 g3div6(Xu,Yu,Au,Bu),sc(-1,g3div6(Xv,Yv,Av,Bv),4),
 sc(1,h2(hu,Au,Bu),2),sc(-1,h2(hv,Av,Bv),4));
check('B4_quartic',P,{'4,0':'-215/4','3,1':'113/2','2,2':'295/2','1,3':'109/2','0,4':'13/4'});
const [a,b,c,d,e]=['4,0','3,1','2,2','1,3','0,4'].map(k=>P[k]);
const times=(a,p,b=1)=>qmul(Q(a,b),p),sumQ=(...qs)=>qs.reduce(qadd,Q(0));
const M=sumQ(times(3,a,8),times(1,c,8),times(3,e,8)),
 C6=sumQ(times(1,a,2),times(-1,e,2)),
 S6=sumQ(times(1,b,4),times(1,d,4)),
 C12=sumQ(times(1,a,8),times(-1,c,8),times(1,e,8)),
 S12=sumQ(times(1,b,8),times(-1,d,8));
const coeffs=[M,C6,S6,C12,S12].map(qstr);
assert(JSON.stringify(coeffs)===JSON.stringify(['-1/2','-57/2','111/4','-99/4','1/4']),'Fourier');
console.log('Fourier [mean,cos6,sin6,cos12,sin12]',JSON.stringify(coeffs));
const kC6=Q(225,8),kS6=Q(3,8),kC12=Q(99,8),kS12=Q(-1,8);
const residual=[M,sumQ(C6,kC6,kS6),sumQ(S6,kS6,times(-1,kC6)),sumQ(C12,times(2,kC12)),sumQ(S12,times(2,kS12))].map(qstr);
assert(JSON.stringify(residual)===JSON.stringify(['-1/2','0','0','0','0']),'residual');
console.log('PASS corrected Fourier',JSON.stringify(residual));