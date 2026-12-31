
function gcd(a,b){a=a<0n?-a:a;b=b<0n?-b:b;while(b){let c=a%b;a=b;b=c;}return a;}
function R(a,b=1n){a=BigInt(a);b=BigInt(b);if(b===0n)throw 'den';if(b<0n){a=-a;b=-b;}let g=gcd(a,b);return [a/g,b/g];}
function add(x,y){return R(x[0]*y[1]+y[0]*x[1],x[1]*y[1]);}
function sub(x,y){return add(x,[-y[0],y[1]]);}
function mul(x,y){return R(x[0]*y[0],x[1]*y[1]);}
function div(x,y){return R(x[0]*y[1],x[1]*y[0]);}
function cmp(x,y){let z=x[0]*y[1]-y[0]*x[1];return z<0n?-1:z>0n?1:0;}
function pow(x,n){let a=R(1);for(let i=0;i<n;i++)a=mul(a,x);return a;}
let seed=6871249;function rng(n){seed=(Math.imul(seed,1664525)+1013904223)>>>0;return seed%n;}
function partition(s,n){let cuts=[0,s];for(let i=1;i<n;i++)cuts.push(rng(s+1));cuts.sort((a,b)=>a-b);let res=[];for(let i=1;i<cuts.length;i++)res.push(cuts[i]-cuts[i-1]);for(let i=n-1;i>0;i--){let j=rng(i+1);[res[i],res[j]]=[res[j],res[i]];}return res;}
let cases=0,terms=0,eq=0,strict=0,byDim={};
const D=100000;
for(let d=3;d<=9;d++)for(let run=0;run<42;run++){
let n=d+1,T=1+rng(Math.floor(D/(8*d*d)));let m=partition(D-T,n);let N=1+rng(7),X=[];
for(let k=0;k<N;k++){let y=partition(T,n);if(k<n&&run%4===0){y=Array(n).fill(0);y[k]=T;}if(run%7===0&&k===0){m=Array(n).fill(0);m[rng(n)]=D-T;}let x=y.map((v,i)=>v+m[i]);if(!X.some(z=>z.every((v,i)=>v===x[i])))X.push(x);}
N=X.length;let V=R(0),EN=R(0);
for(let s=1;s<(1<<N);s++){let xs=X.filter((_,i)=>s>>i&1),parity=xs.length%2?1:-1;let maxs=Array.from({length:n},(_,j)=>Math.max(...xs.map(x=>x[j])));let v=Math.max(0,2*D-maxs.reduce((a,b)=>a+b,0));V=add(V,mul(R(parity),pow(R(v,D),d)));terms++;
for(let i=0;i<n;i++){if(xs.some(x=>x[i]===0))continue;let den=R(1);for(let j=0;j<n;j++)if(j!==i){let z=R(0);for(let x of xs){let r=R(x[j],x[i]);if(cmp(z,r)<0)z=r;}den=add(den,z);}EN=add(EN,div(R(parity),den));terms++;}}
let mins=Array.from({length:n},(_,j)=>Math.min(...X.map(x=>x[j]))),maxs=Array.from({length:n},(_,j)=>Math.max(...X.map(x=>x[j]))),s=D-mins.reduce((a,b)=>a+b,0),delta=R(s,D);
let gap=sub(V,EN);
if(s===0){if(cmp(gap,R(0))!==0)throw 'singleton';eq++;}else {let aa=maxs.map((v,i)=>R(s-v+mins[i],s));let aaSum=aa.reduce((a,b)=>add(a,b),R(0)),aMax=aa.reduce((a,b)=>cmp(a,b)<0?b:a,R(0)),B=sub(aaSum,aMax);let fact=1;for(let j=1;j<=d;j++)fact*=j;let bound=add(mul(pow(delta,2),sub(R(d*(d-1)/2),mul(R(fact),pow(delta,d-2)))),mul(mul(delta,B),sub(sub(R(1),delta),mul(R(4*d*d),delta))));if(cmp(gap,bound)<0||cmp(bound,R(0))<=0)throw JSON.stringify({d,X},(_,v)=>typeof v==='bigint'?v.toString():v);strict++;}
cases++;byDim[d]=(byDim[d]??0)+1;}
console.log(JSON.stringify({cases,terms,eq,strict,byDim}));
