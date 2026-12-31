
const gcd=(a,b)=>{if(a<0n)a=-a;if(b<0n)b=-b;while(b){let t=a%b;a=b;b=t}return a};
function Q(a,b=1n){a=BigInt(a);b=BigInt(b);if(!b)throw Error('zero denominator');if(b<0){a=-a;b=-b}let g=gcd(a,b);return [a/g,b/g]}
const add=(x,y)=>Q(x[0]*y[1]+x[1]*y[0],x[1]*y[1]),mul=(x,y)=>Q(x[0]*y[0],x[1]*y[1]),neg=x=>[-x[0],x[1]],sub=(x,y)=>add(x,neg(y)),div=(x,y)=>Q(x[0]*y[1],x[1]*y[0]),cmp=(x,y)=>x[0]*y[1]-y[0]*x[1],eq=(x,y)=>cmp(x,y)===0n;
let localChecks=0;
for(let d=1;d<=12;d++)for(let [pn,pd] of [[1n,5n],[1n,2n],[4n,5n],[2n,7n],[6n,7n]]){
 const zero=Array(d).fill(0),dirs=Array.from({length:2*d},(_,i)=>zero.map((_,j)=>j===Math.floor(i/2)?(i%2?-1:1):0)),plus=dirs[0],minus=dirs[1],vecAdd=(a,b)=>a.map((v,i)=>v+b[i]),edge=(a,b)=>[a.join(','),b.join(',')].sort().join(':');
 let S=Q(0n);
 for(let z of dirs){
  let list=[edge(z,vecAdd(z,plus)),edge(z,vecAdd(z,minus)),edge(zero,plus),edge(zero,minus),edge(zero,z)],E=[...new Set(list)],num=0n;
  for(let mask=0;mask<(1<<E.length);mask++){
   let vals=list.map(e=>(mask>>E.indexOf(e))&1),ones=E.reduce((s,_,i)=>s+((mask>>i)&1),0);
   num+=pn**BigInt(ones)*(pd-pn)**BigInt(E.length-ones)*BigInt(vals[4]*(vals[0]-vals[1]-vals[2]+vals[3])**2)
  }
  S=add(S,Q(num,pd**BigInt(E.length)*16n*BigInt(d)**3n));
 }
 let m1=Q(pn*(pd-pn)*(2n*pd+(2n*BigInt(d)-3n)*pn),4n*BigInt(d)**3n*pd**3n);
 if(!eq(S,m1))throw Error('moment error d='+d);
 localChecks++;
}
console.log('local exact moment comparisons',localChecks);
function solveBareiss(M){
 let n=M.length,prev=1n;
 for(let k=0;k<n-1;k++){
  if(!M[k][k]){let r=M.findIndex((row,i)=>i>k&&row[k]);if(r<0)throw Error('singular');[M[k],M[r]]=[M[r],M[k]]}
  let pivot=M[k][k];
  for(let i=k+1;i<n;i++){for(let j=k+1;j<=n;j++){let z=M[i][j]*pivot-M[i][k]*M[k][j];if(z%prev!==0n)throw Error('nonintegral Bareiss');M[i][j]=z/prev}M[i][k]=0n}
  prev=pivot
 }
 let x=Array(n);for(let i=n-1;i>=0;i--){let z=Q(M[i][n]);for(let j=i+1;j<n;j++)z=sub(z,mul(Q(M[i][j]),x[j]));x[i]=div(z,Q(M[i][i]))}return x
}
let torusChecks=0;
for(let n of [4,5,6])for(let [pn,pd] of [[1n,5n],[1n,2n],[4n,5n]])for(let [mn,md] of [[1n,10n],[1n,1n],[3n,1n],[10n,1n]]){
 let N=1<<n,M=Array.from({length:N},()=>Array(N+1).fill(0n)),scale=2n*pd*md;
 function bit(s,i){return (s>>i)&1}
 function move(s,delta){let t=0;for(let i=0;i<n;i++)t|=bit(s,(i+delta+n)%n)<<i;return t}
 let js=Array.from({length:N},(_,s)=>Q(bit(s,0)-bit(s,n-1),2n));
 for(let s=1;s<N;s++){
  let m=M[s];function transition(t,r){m[s]+=r;m[t]-=r}
  for(let i=0;i<n;i++)transition(s^(1<<i),2n*mn*(bit(s,i)?pd-pn:pn));
  if(bit(s,0))transition(move(s,1),pd*md);
  if(bit(s,n-1))transition(move(s,-1),pd*md);
  m[N]=js[s][0]*scale/js[s][1]
 }
 M[0][0]=1n;let f=solveBareiss(M),ef=Q(0),m0=Q(0),m1=Q(0);
 for(let s=0;s<N;s++){
  let ones=Array.from({length:n},(_,i)=>bit(s,i)).reduce((a,b)=>a+b,0),w=Q(pn**BigInt(ones)*(pd-pn)**BigInt(n-ones),pd**BigInt(n));
  ef=add(ef,mul(w,mul(js[s],f[s])));
  m0=add(m0,mul(w,mul(js[s],js[s])));
  for(let z of [1,-1])if(bit(s,z===1?0:n-1)){let h=sub(js[move(s,z)],js[s]);m1=add(m1,mul(Q(1,4),mul(w,mul(h,h))))}
 }
 let p=Q(pn,pd),mu=Q(mn,md),one=Q(1),u=sub(one,p);
 if(!eq(m0,div(mul(p,u),Q(2)))||!eq(m1,div(mul(mul(p,u),sub(Q(2),p)),Q(4))))throw Error('finite moment mismatch');
 let D=sub(p,mul(Q(2),ef)),lower=div(mul(p,mu),add(mu,u)),upper=sub(p,div(mul(p,u),add(mu,div(sub(Q(2),p),Q(2)))));
 if(cmp(D,lower)<=0n||cmp(D,upper)>0n)throw Error('rational sandwich');
 torusChecks++;
}
console.log('finite cycle environment exact resolvent and rational sandwich comparisons',torusChecks);

let walshChecks=0;
for(let d=1;d<=24;d++){
 let zero=Array(d).fill(0),dirs=Array.from({length:2*d},(_,i)=>zero.map((_,j)=>j===Math.floor(i/2)?(i%2?-1:1):0)),plus=dirs[0],minus=dirs[1],va=(a,b)=>a.map((v,i)=>v+b[i]),edge=(a,b)=>[a.join(','),b.join(',')].sort().join(':');
 let L=new Map(),P=new Map();function accum(M,key,c0,c1=0){let [a,b]=M.get(key)||[0,0];M.set(key,[a+c0,b+c1])}
 for(let z of dirs){let ez=edge(zero,z),list=[edge(zero,plus),edge(zero,minus),edge(z,va(z,plus)),edge(z,va(z,minus))],sig=[1,-1,-1,1];for(let i=0;i<4;i++){let e=list[i],s=sig[i];accum(L,e,0,s);if(e===ez)accum(L,e,s,-2*s);else accum(P,[e,ez].sort().join('|'),s)}}
 let l0=0,l1=0,l2=0,q=0;for(let [a,b] of L.values()){l0+=a*a;l1+=2*a*b;l2+=b*b}for(let [a,b] of P.values()){q+=a*a;if(b)throw Error()}
 if(l0!==8||l1!==16*d-24||l2!==8*d*d-20*d+16||q!==8*d-6)throw Error('m2 Walsh count');
 walshChecks++;
}
console.log('exact all-p polynomial m2 Walsh count dimensions',walshChecks);
