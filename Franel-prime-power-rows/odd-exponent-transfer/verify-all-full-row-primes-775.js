"use strict";
const ck=(x,m)=>{if(!x)throw Error(m);};
function prime(n){if(n<2)return false;for(let j=2;j*j<=n;j++)if(n%j===0)return false;return true;}
function choose(L,H,n,p,parent){
 for(let l=Math.floor(L)+1;l<H;l++)if(l>parent&&(p-1)%l&&l*l>n&&prime(l))return l;
 return 0;
}
function mod(x,p){return (x%p+p)%p;}
function pow(x,e,p){let r=1;for(;e;e>>=1,x=x*x%p)if(e&1)r=r*x%p;return r;}
function val(n,l){let v=0;while(n){n=Math.floor(n/l);v+=n;}return v;}
let profiles=0,entries=0,exponents=0,evenIrregular=0,oddOdd=0,oddEven=0,examples={};
for(let p=3;p<=53;p+=2)if(prime(p))for(let P=p;P<=1600;P*=p)for(let a=2;a<p;a++){
 const T=[1];for(let i=1;i<a;i++) T.push(T[i-1]*(a-i)*pow(i,p-2,p)%p);
 for(const mode of ["whole","below"]){
  if(mode==="below"&&a%2===0)continue;
  const n=a*P-1, l=mode==="whole"?choose((a-1)*P,a*P,n,p,a*P/p-1):choose((a-1)*P/a,a*P/(a+1),n,p,a*P/p-1);
  if(!l)continue;
  profiles++;
  const delta=a*P-(mode==="whole"?1:a+1)*l;
  const V=val(n,l), size=Array(a).fill(0), signs=Array(a).fill(0);
  for(let i=0;i<a;i++)for(let k=0;k<P;k++){
    const j=i*P+k,v=V-val(j,l)-val(n-j,l);
    const w=mode==="whole"?+(j>=delta&&j<l):+(j%l>=delta);
    ck(v===w,"valuation support");entries++;
    if(v){size[i]++;signs[i]+=k%2?-1:1;}
  }
  for(let e=0;e<p-1;e++){
   if(mode==="below"&&!(e%2))continue;
   let C=0,Cplus=0;
   for(let i=0;i<a;i++){const t=pow(T[i],e,p);C=mod(C+t,p);Cplus=mod(Cplus+t*(e%2?signs[i]:size[i]),p);}
   const expected=mode==="whole"?e%2?a%2?C:C-2:2*l:2*C-2;
   ck(Cplus===mod(expected,p),"character coefficient");exponents++;
   if(C===0){
    const tr=[p,a,e,P,l,Cplus];
    if(mode==="below"){oddOdd++;examples.oddOdd??=tr;}
    if(mode==="whole"&&e%2&&a%2===0){oddEven++;examples.oddEven??=tr;}
    if(mode==="whole"&&e%2===0){evenIrregular++;examples.evenIrregular??=tr;}
   }
  }
 }
}
ck(oddOdd&&oddEven&&evenIrregular,"irregular examples missing");
console.log(JSON.stringify({profiles,entries,exponents,evenIrregular,oddOdd,oddEven,examples}));
