// Exact certificate for Davoodi all-cost split envelope. Node/V8, no dependencies.
const S=1n<<48n, Z=[0n,0n],ONE=[S,S];function flo(a,b){if(b<0n)return flo(-a,-b);let q=a/b;return a%b<0n?q-1n:q}function cei(a,b){return -flo(-a,b)}function rat(n,d=1){n=BigInt(n);d=BigInt(d);return [flo(n*S,d),cei(n*S,d)]}const I=n=>rat(n);function add(a,b){return [a[0]+b[0],a[1]+b[1]]}function neg(a){return [-a[1],-a[0]]}function sub(a,b){return add(a,neg(b))}function mul(a,b){let z=[a[0]*b[0],a[0]*b[1],a[1]*b[0],a[1]*b[1]],lo=z.reduce((x,y)=>x<y?x:y),hi=z.reduce((x,y)=>x>y?x:y);return [flo(lo,S),cei(hi,S)]}function div(a,b){if(b[0]<=0n)throw Error('denominator');let zs=[flo(a[0]*S,b[0]),flo(a[0]*S,b[1]),flo(a[1]*S,b[0]),flo(a[1]*S,b[1])],zt=[cei(a[0]*S,b[0]),cei(a[0]*S,b[1]),cei(a[1]*S,b[0]),cei(a[1]*S,b[1])];return [zs.reduce((x,y)=>x<y?x:y),zt.reduce((x,y)=>x>y?x:y)]}function sqr(a){if(a[0]>=0n)return [flo(a[0]*a[0],S),cei(a[1]*a[1],S)];if(a[1]<=0n)return sqr(neg(a));return [0n,sqr([0n,(-a[0]>a[1]?-a[0]:a[1])])[1]]}function sc(a,m){return mul(a,I(m))}function mx0(a){return [a[0]>0n?a[0]:0n,a[1]>0n?a[1]:0n]}function rt(n){if(n<0n)throw Error('sqrt');if(n<2n)return n;let x=1n<<BigInt((n.toString(2).length+1)>>1);while(true){let y=(x+n/x)>>1n;if(y>=x)return x;x=y}}function sqrt(a){let l=rt(a[0]*S),h=rt(a[1]*S);return [l,h*h===a[1]*S?h:h+1n]}function fl(a){return Number(a)/Number(S)}function mid(a){return (a[0]+a[1])/2n}function pow(a,n){let z=ONE;for(let j=0;j<n;j++)z=mul(z,a);return z}function phi(j,c){let den=add(sc(c,j*(j+1)),I(4*j+2));return div(sc(sub(sc(sub(I(2),c),j+1),I(2)),2),sc(den,j+1))}function pd(j,c){return div(I(2*(j+1)),add(sc(c,j*(j+1)),I(4*j+2)))}function other(j,k,c,b,pj){let m=k*(k-1)/2;return div(sub(ONE,sc(b,k+m)),mul(add(ONE,sc(c,k+m)),pj))}
function data(c,p,b){let M=sub(ONE,p),M2=sqr(M),p2=sqr(p),e=sub(I(2),c),ber=sub(mul(e,p2),b);if(ber[1]<0n)return {cut:true};let row=sub(sub(ONE,mul(add(ONE,c),p)),b);if(row[1]<0n)return {cut:true};let C=mx0(div(ber,c)),s2=div(C,M2),s=sqrt(s2),L=add(b,mul(c,p)),B=sub(mul(b,sub(ONE,sc(p,2))),mul(c,p2));return {c,p,b,M,M2,p2,e,C,s2,s,L,B}}
function T(k,d){let {c,p,b,M,M2,p2}=d,m=k*(k-1)/2;return sub(add(mul(b,add(sc(M,k),sc(sub(ONE,sc(p,2)),m))),mul(c,sub(sc(mul(p,M),k),sc(p2,m)))),M2)}
function ey(k,d){let m=k*(k-1)/2;return add(div(sc(d.L,k),d.M),div(sc(d.B,m),d.M2))}
function coef(k,d,pat){if(k<2)throw Error('sample size');if(k<=4)return -S;let {c,s2,s}=d,base=sub(sub(ONE,c),ey(k-2,d)),di=sc(s2,(k-2)*(k-3)/2),ov=sc(s,k-2),gen=add(base,add(mul(sub(I(6),c),di),sc(ov,3))),hi=sub(I(3),c)[1];if(gen[1]<hi)hi=gen[1];if(pat[k]){let sum=Z;for(let v of pat[k]){let u=add(rat(v.base[0],v.base[1]),sc(c,v.cc)); if(u[1]<=0n)continue; sum=add(sum,mul(sc(mx0(u),v.f),pow(s,v.power)))}let z=add(base,div(sum,I(k*(k-1)/2)));if(z[1]<hi)hi=z[1]}return hi}
function verifyPatterns(raw){
 const FAC=n=>{let a=1n;for(let i=2;i<=n;i++)a*=BigInt(i);return a};
 const gcd=(a,b)=>b?gcd(b,a%b):a;
 const pat={};let checks=0,patterns=0;
 for(let k=5;k<=8;k++){
   const rows=raw[k],partitions=[];
   function part(n,m,a=[]){if(!n){if(a[0]>1&&!(a[0]===2&&a[1]===1))partitions.push(a.join(','));return}for(let i=Math.min(m,n);i>=1;i--)part(n-i,i,[...a,i])}
   part(k,k);
   if(rows.length!==partitions.length||new Set(rows.map(v=>v.a.join(','))).size!==rows.length)throw Error('partition coverage');
   pat[k]=rows.map(v=>{
     if(!partitions.includes(v.a.join(',')))throw Error('bad partition');
     const ns=[1,...v.a],types=[...new Set(ns)].sort((a,b)=>a-b),ct=types.map(t=>ns.filter(x=>x===t).length);
     const K=v.a.reduce((s,x)=>s+x*(x-1)/2,0),cc=-K*(K+1)+v.a.reduce((s,n)=>s+n*(n-1)**2,0);
     let den=1n,U=0n;
     for(let [z,n,d]of v.cert){
       if(!Number.isSafeInteger(n)||!Number.isSafeInteger(d)||n<0||d<=0||z.length!==ct.length||z.some((x,i)=>x<0||x>ct[i]||!Number.isSafeInteger(x)))throw Error('certificate sign');
       let q=BigInt(d);den=den*q/gcd(den,q);
     }
     for(let [z,n,d]of v.cert)U+=BigInt(n)*(den/BigInt(d));
     for(let i=0;i<ct.length;i++)for(let j=i;j<ct.length;j++){
       if(i===j&&ct[i]===1)continue;
       let target=BigInt(types[i]*types[j]*(K+3-types[i]-types[j])*(i===j?ct[i]*(ct[i]-1)/2:ct[i]*ct[j]));
       let z=v.cert.reduce((s,[x,n,d])=>s+BigInt(n)*(den/BigInt(d))*BigInt(i===j?x[i]*(x[i]-1)/2:x[i]*x[j]),0n);
       if(z!==den*target)throw Error('certificate mismatch');
       checks++;
     }
     if(BigInt(v.U[0])*den!==U*BigInt(v.U[1])||v.K!==K||v.cc!==cc)throw Error('certificate summary mismatch');
     const freq={};for(let n of v.a)freq[n]=(freq[n]||0)+1;
     const denom=v.a.reduce((s,n)=>s*FAC(n),1n)*Object.values(freq).reduce((s,n)=>s*FAC(n),1n);
     if(FAC(k)%denom!==0n)throw Error('multinomial');
     const f=Number(FAC(k)/denom);if(!Number.isSafeInteger(f))throw Error('count');
     patterns++;
     return {base:[U-den*BigInt(K+1),den],cc,f,power:v.a.filter(n=>n>=2).reduce((s,n)=>s+n,0)-2};
   });
 }
 return {pat,checks,patterns};
}
function phiF(k,c){return 2/(k*(k+1))*(2-c-2/(k+1))/(c+(4*k+2)/(k*(k+1)))}
function bestj(c){let best=0,jj=1;for(let j=1;j<=40;j++){let b=phiF(j,c);if(b>best){best=b;jj=j}}return jj}
function chart(j,d,pat){let {c,p,b}=d,pj=pd(j,c),qr=other(j,j,c,b,pj),ql=other(j,j+1,c,b,pj);
if(qr[0]>=pj[1]&&pj[0]>=ql[1]&&p[0]>=ql[1]&&p[1]<=qr[0]&&coef(j,d,pat)<0n&&coef(j+1,d,pat)<0n)return true;
if(p[0]>=pj[1]&&p[1]<=qr[0]&&coef(j,d,pat)<0n)return true;
if(p[0]>=ql[1]&&p[1]<=pj[0]&&coef(j+1,d,pat)<0n)return true;
return false}
function trial(c,p,pat){let cm=fl(mid(c)),pm=fl(mid(p)),j0=bestj(cm),js=[j0,j0-1,j0+1].filter(j=>j>=2),b0=phi(j0,c),d=data(c,p,b0);if(d.cut)return 1;for(let j of js){let dj=j===j0?d:data(c,p,phi(j,c));if(dj.cut)return 1;if(chart(j,dj,pat))return 2}
let bf=phiF(j0,cm),Mf=1-pm,Lf=bf+cm*pm,Bf=bf*(1-2*pm)-cm*pm*pm,k0=Bf<0?Math.round(Lf*Mf/(-Bf)+.5):40;let ks=[...new Set([2,3,4,5,6,7,8,j0,j0+1,j0+2,...Array.from({length:9},(_,i)=>k0+i-4)])].filter(k=>k>=2&&k<=150);
for(let k of ks){let t=T(k,d);if(t[0]<=0n)continue;let co=coef(k,d,pat);if(co<=0n)return 3;let up=mul(sc(d.C,k*(k-1)/2),[co,co])[1];if(t[0]>up)return 4}return 0}
function run(raw,Jlo,Jhi,budget=1e7){let {pat,checks}=verifyPatterns(raw),stack=[],counts=[0,0,0,0,0],maxdepth=0,unresolved=[],nodes=0;for(let i=Jlo;i<Jhi;i++)stack.push({c:[rat(i,100)[0],rat(i+1,100)[1]],p:[0n,S/2n],dep:0});while(stack.length){if(nodes++>=budget)return {status:'BUDGET',nodes,counts,maxdepth,pending:stack.length,checks,top:stack.slice(-5).map(x=>({c:x.c.map(fl),p:x.p.map(fl),dep:x.dep}))};let x=stack.pop(),{c,p,dep}=x;maxdepth=Math.max(maxdepth,dep);let z=trial(c,p,pat);if(z){counts[z]++;continue}if(dep>=60){unresolved.push({c:c.map(fl),p:p.map(fl),dep});if(unresolved.length>=5)break;continue}let a=(c[1]-c[0]>4n*(p[1]-p[0]))?'c':'p',v=x[a],m=mid(v);if(m===v[0]||m===v[1])throw Error('no split');stack.push({...x,[a]:[v[0],m],dep:dep+1},{...x,[a]:[m,v[1]],dep:dep+1})}return {status:unresolved.length?'FAIL':'PASS',nodes,counts,maxdepth,pending:stack.length,checks,unresolved}}

const RAW={"5":[{"a":[5],"cert":[[[1,1],35,1]],"U":[35,1],"K":10,"cc":-30},{"a":[4,1],"cert":[[[1,1],18,1],[[2,1],7,1]],"U":[25,1],"K":6,"cc":-6},{"a":[3,2],"cert":[[[0,1,1],4,1],[[1,0,1],1,1],[[1,1,1],8,1]],"U":[13,1],"K":4,"cc":-6},{"a":[3,1,1],"cert":[[[2,1],6,1],[[3,1],2,1]],"U":[8,1],"K":3,"cc":0},{"a":[2,2,1],"cert":[[[1,1],2,1],[[1,2],1,1],[[2,2],3,1]],"U":[6,1],"K":2,"cc":-2}],"6":[{"a":[6],"cert":[[[1,1],66,1]],"U":[66,1],"K":15,"cc":-90},{"a":[5,1],"cert":[[[1,1],48,1],[[2,1],11,1]],"U":[59,1],"K":10,"cc":-30},{"a":[4,2],"cert":[[[0,1,1],18,1],[[1,0,1],6,1],[[1,1,1],14,1]],"U":[38,1],"K":7,"cc":-18},{"a":[4,1,1],"cert":[[[1,1],6,1],[[2,1],21,1]],"U":[27,1],"K":6,"cc":-6},{"a":[3,3],"cert":[[[0,2],12,1],[[1,2],15,1]],"U":[27,1],"K":6,"cc":-18},{"a":[3,2,1],"cert":[[[1,1,1],8,1],[[2,0,1],1,1],[[2,1,1],4,1]],"U":[13,1],"K":4,"cc":-6},{"a":[3,1,1,1],"cert":[[[3,1],8,1]],"U":[8,1],"K":3,"cc":0},{"a":[2,2,2],"cert":[[[0,3],2,1],[[1,3],6,1]],"U":[8,1],"K":3,"cc":-6},{"a":[2,2,1,1],"cert":[[[1,1],3,1],[[2,2],3,2],[[3,2],5,2]],"U":[14,2],"K":2,"cc":-2}],"7":[{"a":[7],"cert":[[[1,1],112,1]],"U":[112,1],"K":21,"cc":-210},{"a":[6,1],"cert":[[[1,1],100,1],[[2,1],16,1]],"U":[116,1],"K":15,"cc":-90},{"a":[5,2],"cert":[[[0,1,1],48,1],[[1,0,1],18,1],[[1,1,1],22,1]],"U":[88,1],"K":11,"cc":-50},{"a":[5,1,1],"cert":[[[1,1],39,1],[[2,1],33,1]],"U":[72,1],"K":10,"cc":-30},{"a":[4,3],"cert":[[[0,1,1],36,1],[[1,0,1],4,1],[[1,1,1],24,1]],"U":[64,1],"K":9,"cc":-42},{"a":[4,2,1],"cert":[[[0,1,1],6,1],[[1,1,1],24,1],[[2,0,1],6,1],[[2,1,1],2,1]],"U":[38,1],"K":7,"cc":-18},{"a":[4,1,1,1],"cert":[[[2,1],22,1],[[3,1],20,3]],"U":[86,3],"K":6,"cc":-6},{"a":[3,3,1],"cert":[[[0,2],4,1],[[1,2],16,1],[[2,2],7,1]],"U":[27,1],"K":6,"cc":-18},{"a":[3,2,2],"cert":[[[0,2,1],8,1],[[1,1,1],4,1],[[1,2,1],8,1]],"U":[20,1],"K":5,"cc":-14},{"a":[3,2,1,1],"cert":[[[2,1,1],12,1],[[3,0,1],1,1]],"U":[13,1],"K":4,"cc":-6},{"a":[3,1,1,1,1],"cert":[[[3,1],10,3],[[4,1],5,1]],"U":[25,3],"K":3,"cc":0},{"a":[2,2,2,1],"cert":[[[1,3],4,1],[[2,3],4,1]],"U":[8,1],"K":3,"cc":-6},{"a":[2,2,1,1,1],"cert":[[[2,1],3,1],[[3,2],3,1],[[4,2],1,1]],"U":[7,1],"K":2,"cc":-2}],"8":[{"a":[8],"cert":[[[1,1],176,1]],"U":[176,1],"K":28,"cc":-420},{"a":[7,1],"cert":[[[1,1],180,1],[[2,1],22,1]],"U":[202,1],"K":21,"cc":-210},{"a":[6,2],"cert":[[[0,1,1],100,1],[[1,0,1],40,1],[[1,1,1],32,1]],"U":[172,1],"K":16,"cc":-120},{"a":[6,1,1],"cert":[[[1,1],102,1],[[2,1],48,1]],"U":[150,1],"K":15,"cc":-90},{"a":[5,3],"cert":[[[0,1,1],84,1],[[1,0,1],14,1],[[1,1,1],36,1]],"U":[134,1],"K":13,"cc":-90},{"a":[5,2,1],"cert":[[[0,1,1],26,1],[[1,0,1],12,1],[[1,1,1],44,1],[[2,0,1],12,1]],"U":[94,1],"K":11,"cc":-50},{"a":[5,1,1,1],"cert":[[[1,1],8,1],[[2,1],66,1]],"U":[74,1],"K":10,"cc":-30},{"a":[4,4],"cert":[[[0,2],72,1],[[1,2],40,1]],"U":[112,1],"K":12,"cc":-84},{"a":[4,3,1],"cert":[[[0,1,1],18,1],[[1,1,1],36,1],[[2,0,1],4,1],[[2,1,1],6,1]],"U":[64,1],"K":9,"cc":-42},{"a":[4,2,2],"cert":[[[0,1,1],8,1],[[0,2,1],20,1],[[1,1,1],16,1],[[1,2,1],8,1]],"U":[52,1],"K":8,"cc":-32},{"a":[4,2,1,1],"cert":[[[1,1,1],22,1],[[2,0,1],4,1],[[2,1,1],10,1],[[3,0,1],10,3]],"U":[118,3],"K":7,"cc":-18},{"a":[4,1,1,1,1],"cert":[[[2,1],10,1],[[3,1],20,1]],"U":[30,1],"K":6,"cc":-6},{"a":[3,3,2],"cert":[[[0,0,2],2,1],[[0,1,2],16,1],[[1,0,2],4,1],[[1,1,2],14,1]],"U":[36,1],"K":7,"cc":-30},{"a":[3,3,1,1],"cert":[[[0,2],3,1],[[1,2],3,1],[[2,2],21,1]],"U":[27,1],"K":6,"cc":-18},{"a":[3,2,2,1],"cert":[[[0,2,1],2,1],[[1,2,1],12,1],[[2,1,1],4,1],[[2,2,1],2,1]],"U":[20,1],"K":5,"cc":-14},{"a":[3,2,1,1,1],"cert":[[[2,0,1],2,1],[[2,1,1],4,1],[[3,1,1],8,1]],"U":[14,1],"K":4,"cc":-6},{"a":[3,1,1,1,1,1],"cert":[[[4,1],6,1],[[5,1],12,5]],"U":[42,5],"K":3,"cc":0},{"a":[2,2,2,2],"cert":[[[0,4],4,1],[[1,4],8,1]],"U":[12,1],"K":4,"cc":-12},{"a":[2,2,2,1,1],"cert":[[[2,3],6,1],[[3,3],2,1]],"U":[8,1],"K":3,"cc":-6},{"a":[2,2,1,1,1,1],"cert":[[[2,1],10,3],[[4,2],10,3],[[5,2],2,3]],"U":[22,3],"K":2,"cc":-2}]};
function main() {
  let totals={status:'PASS',roots:0,nodes:0,cuts:[0,0,0,0,0],maxdepth:0,patternCertificates:47,coefficientChecks:127,groups:[]};
  for(let lo=107;lo<182;lo+=5){let hi=Math.min(lo+5,182),r=run(RAW,lo,hi,200000);if(r.status!=='PASS'||r.pending!==0||r.unresolved.length||r.checks!==127||r.nodes!==2*r.counts.reduce((s,x)=>s+x,0)-(hi-lo))throw Error('unclosed group '+JSON.stringify({lo,hi,r}));totals.groups.push({lo,hi,nodes:r.nodes,cuts:r.counts,maxdepth:r.maxdepth});totals.roots+=hi-lo;totals.nodes+=r.nodes;totals.cuts=totals.cuts.map((x,i)=>x+r.counts[i]);totals.maxdepth=Math.max(totals.maxdepth,r.maxdepth)}
  if(totals.roots!==75)throw Error('coverage');return totals;
}
console.log(JSON.stringify(main(),null,2));
