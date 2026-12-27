/* Exact outward-rounded fixed-point rational interval checker. Node.js standalone; no floating-point decisions. Output conversion only for readable display. */
console.log(JSON.stringify((()=>{
const S=10n**15n;function floor(x,y){if(y<0n){x=-x;y=-y}return x>=0n?x/y:-((-x+y-1n)/y)}function ceil(x,y){return-floor(-x,y)}function rat(x,y=1n){x=BigInt(x);y=BigInt(y);return[floor(x*S,y),ceil(x*S,y)]}function range(a,b,d){return[rat(a,d)[0],rat(b,d)[1]]}function add(a,b){return[a[0]+b[0],a[1]+b[1]]}function neg(a){return[-a[1],-a[0]]}function sub(a,b){return add(a,neg(b))}function mul(a,b){let q=[a[0]*b[0],a[0]*b[1],a[1]*b[0],a[1]*b[1]].sort((x,y)=>x<y?-1:x>y?1:0);return[floor(q[0],S),ceil(q[3],S)]}function sq(a){let lo=a[0]<=0n&&a[1]>=0n?0n:(a[0]**2n<a[1]**2n?a[0]**2n:a[1]**2n),hi=a[0]**2n>a[1]**2n?a[0]**2n:a[1]**2n;return[floor(lo,S),ceil(hi,S)]}function divi(a,k){k=BigInt(k);return[floor(a[0],k),ceil(a[1],k)]}function cadd(a,b){return[add(a[0],b[0]),add(a[1],b[1])]}function csub(a,b){return[sub(a[0],b[0]),sub(a[1],b[1])]}function cmul(a,b){return[sub(mul(a[0],b[0]),mul(a[1],b[1])),add(mul(a[0],b[1]),mul(a[1],b[0]))]}function cdivi(a,k){return[divi(a[0],k),divi(a[1],k)]}function cscale(a,b){return[mul(a[0],b),mul(a[1],b)]}function conj(a){return[a[0],neg(a[1])]}function cnorm2(a){return add(sq(a[0]),sq(a[1]))}const zero=[rat(0),rat(0)],one=[rat(1),rat(0)];function peval(p,z){return p.reduceRight((v,c)=>cadd(cmul(v,z),[rat(c),rat(0)]),zero)}function assert(b,msg){if(!b)throw Error(msg)}
const center=[rat(-2799855,1000000),rat(1362158,1000000)],P=[625,520,166,22,1];
assert(cnorm2(peval(P,center))[1]<rat(9,10000000000)[0],"p(center)<3e-5");assert(cnorm2(peval([520,332,66,4],center))[0]>rat(77*77)[1],"p'(center)>77");assert(cnorm2(peval([166,66,6],center))[1]<rat(48*48)[0],"p''/2<48");assert(cnorm2(peval([22,4],center))[1]<rat(13*13)[0],"p'''/6<13");
// Rouché on radius 1e-6: 3e-5+48e-12+13e-18+e-24 <77e-6.
// Exact real sign bracketing of remaining two roots
function psign(k,d){let x=rat(k,d);let p=peval(P,[x,rat(0)])[0];assert(p[0]>0n||p[1]<0n,"real sign indeterminate");return p[0]>0n?1:-1}
assert(psign(-6535,1000)*psign(-6534,1000)===-1,"real root first");assert(psign(-9866,1000)*psign(-9865,1000)===-1,"real root second");
const lam=[range(-2799856,-2799854,1000000),range(1362157,1362159,1000000)],r=[5,1,5,1,10],f=[one];
for(let i=0;i<4;i++)f.push(cmul(f[i],cadd(one,cdivi(lam,r[i]))));
let NE=rat(0),SE=zero;for(let i=0;i<5;i++){NE=add(NE,divi(cnorm2(f[i]),r[i]));SE=cadd(SE,cdivi(cmul(f[i],f[i]),r[i]))}
let d=[zero];for(let i=0;i<4;i++)d.push(csub(d[i],cscale(cdivi(f[i],r[i]),rat(2))));
let mean=cdivi(d.reduce(cadd,zero),5);d=d.map(x=>csub(x,mean));let g=[zero];for(let i=1;i<5;i++)g.push(cadd(g[i-1],d[i]));
let ND=rat(0),SD=zero;for(let i=0;i<5;i++){ND=add(ND,cdivi(cmul(conj(f[i]),g[i]),r[i])[0]);SD=cadd(SD,cdivi(cmul(f[i],g[i]),r[i]))}
assert(NE[0]>0n&&ND[0]>0n,"positive norms");
assert(cnorm2(SE)[0]>mul(rat(82*82,10000),sq(NE))[1],"entropy anisotropy >.82");
assert(cnorm2(SD)[0]>mul(rat(32761,40000),sq(ND))[1],"DV anisotropy >.905");
// Refresh eta=1/1000: shifted threshold a_eta²/(a_eta²+w²)<.81 iff 19 a_eta² <81 w².
let ae=add(neg(lam[0]),rat(1,1000));assert(mul(rat(19),sq(ae))[1]<mul(rat(81),sq(lam[1]))[0],"refreshed threshold <.81");
function out(x){return x.map(v=>Number(v)/Number(S))}
return {NE:out(NE),absSE2:out(cnorm2(SE)),ND:out(ND),absSD2:out(cnorm2(SD)),leftThreshold:out(mul(rat(19),sq(ae))),rightThreshold:out(mul(rat(81),sq(lam[1]))),realRootSigns:[psign(-6535,1000),psign(-6534,1000),psign(-9866,1000),psign(-9865,1000)],pass:true};
})()));
