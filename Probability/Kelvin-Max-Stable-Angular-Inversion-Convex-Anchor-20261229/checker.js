// Independent cold-verification grid/ray checker and author bivariate exact sharpness checker.
// Run: node checker.js. All arithmetic rational BigInt except exact small integer indexing.
const result=(()=>{
function gcd(a,b){while(b){[a,b]=[b,a%b]}return a<0n?-a:a}function Q(n,d=1n){n=BigInt(n);d=BigInt(d);if(d<0n){n=-n;d=-d}let g=gcd(n,d);return[n/g,d/g]}function add(a,b){return Q(a[0]*b[1]+b[0]*a[1],a[1]*b[1])}function sub(a,b){return add(a,[-b[0],b[1]])}function mul(a,b){return Q(a[0]*b[0],a[1]*b[1])}function cmp(a,b){let z=a[0]*b[1]-b[0]*a[1];return z<0n?-1:z>0n?1:0}function eq(a,b){return cmp(a,b)===0}function ceil(a){return (a[0]+a[1]-1n)/a[1]}
function tuples(k,K,fn,a=[]){if(a.length===k){fn(a);return}for(let i=0;i<=K;i++)tuples(k,K,fn,[...a,i])}
let gridFixtures=0,gridEvaluations=0,rayFixtures=0,tailTerms=0,radialCells=0,zeroComponents=0;
let state=123456789;function rand(n){state=(Math.imul(state,1664525)+1013904223)|0;return (state>>>0)%n}
for(let k=2;k<=4;k++)for(let K=3;K<=5;K++){
 const F=new Map();tuples(k,K,ss=>{if(ss.some(x=>x===0)||ss.every(x=>x===1))return;F.set(ss.join(','),BigInt(rand(19)-9));});
 function val(s){return F.get(s.join(','))||0n}let coef=[];
 tuples(k,K,j=>{let a=j.map(x=>x+1), I=j.map((x,i)=>x?i:-1).filter(i=>i>=0),c=0n;
 for(let mask=0;mask<(1<<I.length);mask++){let b=a.slice(), parity=0;for(let t=0;t<I.length;t++)if(mask>>t&1){b[I[t]]--;parity^=1}c+=(parity?-1n:1n)*val(b);}
 if(c!==0n)coef.push([j,c]);});
 for(let t=0;t<180;t++){let y=Array.from({length:k},()=>rand(4*(K+2)+1));let ss=y.map(x=>Math.max(1,Math.ceil(x/4))),direct=val(ss);let via=0n;for(let [j,c] of coef)if(j.every((x,i)=>x===0||y[i]>4*x))via+=c;
 if(direct!==via)throw Error('grid identity');gridEvaluations++;}
 gridFixtures++;
 for(let z=0;z<30;z++){
  let w=Array.from({length:k},()=>rand(8));if(w.every(x=>x===0))w[0]=1;zeroComponents+=w.filter(x=>x===0).length;
  let front=[Q(0)];for(let i=0;i<k;i++)if(w[i])for(let j=1;j<=K;j++)front.push(Q(w[i],j));
  front.sort(cmp);front=front.filter((v,i)=>i===0||!eq(v,front[i-1]));
  let direct=Q(0);for(let i=1;i<front.length;i++){let mid=mul(add(front[i-1],front[i]),Q(1,2));let ss=w.map(x=>Math.max(1,Number(ceil(Q(BigInt(x)*mid[1],mid[0])))));direct=add(direct,mul(sub(front[i],front[i-1]),Q(val(ss))));radialCells++;}
  let via=Q(0);for(let [j,c] of coef){let I=j.map((x,i)=>x?i:-1).filter(i=>i>=0);if(!I.length)throw Error('origin');let mn=Q(w[I[0]],j[I[0]]);for(let i of I){let x=Q(w[i],j[i]);if(cmp(x,mn)<0)mn=x;}
   let byIE=Q(0);for(let mask=1;mask<(1<<I.length);mask++){let mx=Q(0),sg=-1n;for(let t=0;t<I.length;t++)if(mask>>t&1){sg=-sg;let x=Q(w[I[t]],j[I[t]]);if(cmp(x,mx)>0)mx=x;}byIE=add(byIE,mul(mx,Q(sg)));}if(!eq(byIE,mn))throw Error('IE');via=add(via,mul(mn,Q(c)));tailTerms++;}
  if(!eq(via,direct))throw Error('integral');rayFixtures++;
 }
}

let bivariateCases=0, stopLossSummands=0;
for(let n=1;n<=128;n++){
 let W=Q(0),delta=Q(0);
 const maxQ=(a,b)=>cmp(a,b)>=0?a:b, absQ=a=>a[0]<0n?Q(-a[0],a[1]):a;
 for(let j=0;j<2*n;j++){
  let F=Q(Math.floor((j+1)/2),n),G=Q(1+2*Math.floor(j/2),2*n);
  W=add(W,mul(Q(1,2*n),absQ(sub(F,G))));
 }
 for(let j=0;j<=2*n;j++){
  let s=Q(j,2*n),a=Q(0),b=Q(0);
  for(let i=0;i<n;i++){
   a=add(a,mul(Q(1,n),maxQ(Q(0),sub(Q(2*i+1,2*n),s))));
   b=add(b,mul(Q(1,2*n),add(maxQ(Q(0),sub(Q(i,n),s)),maxQ(Q(0),sub(Q(i+1,n),s)))));
   stopLossSummands++;
  }
  delta=maxQ(delta,mul(Q(2),absQ(sub(a,b))));
 }
 if(!eq(W,Q(1,2*n))||!eq(delta,Q(1,2*n*n)))throw Error('bivariate sharp family '+n);
 bivariateCases++;
}

return {gridFixtures,gridEvaluations,rayFixtures,tailTerms,radialCells,zeroComponents,bivariateCases,stopLossSummands};

})();
console.log(JSON.stringify(result));
