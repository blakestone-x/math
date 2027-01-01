// Node.js diagnostic: local image constancy for small rational slopes.
// This tests the forward local formula, not the EK theorem or converse.
function gcd(a,b){while(b)[a,b]=[b,a%b];return a}
function vp(a,p){if(!a)return Infinity;let v=0;while(a%p===0){a/=p;v++}return v}
function pf(a){let R=[];for(let p=2;p*p<=a;p++){if(a%p===0){R.push(p);while(a%p===0)a/=p}}if(a>1)R.push(a);return R}
let pairs=0,nonempty=0,checks=0;
for(let A=1;A<=24;A++)for(let B=A+1;B<=24;B++)for(let D=2;D<=10;D++){
 if(gcd(gcd(A,B),D)!==1||A%D===0&&B%D===0)continue;
 let rows=Array.from({length:D},(_,r)=>{let i=Math.floor(A*r/D),j=Math.floor(B*r/D);return {i,j,delta:A*j-B*i}});
 let R=rows.filter(x=>x.delta!==0);if(!R.length)throw Error("empty branches");
 let P=pf(gcd(A,B)).filter(p=>R.every(({i,j})=>vp(i,p)<vp(A,p)&&vp(j,p)<vp(B,p)));
 if(P.length)nonempty++;
 for(let p of P){
  let c=Math.min(...R.map(({i,j,delta})=>vp(Math.abs(delta),p)-vp(i,p)-vp(j,p)));if(c<1)throw Error("bad conductor");
  let q=p**c;
  for(let m=1;m<=100;m++)for(let {i,j,delta} of rows){
   let x=A*m+i,y=B*m+j,s=delta?i:A,t=delta?j:B;
   let vx=vp(x,p),vy=vp(y,p),vs=vp(s,p),vt=vp(t,p);
   if(vx-vy!==vs-vt)throw Error("valuation");
   let xu=x/p**vx,yu=y/p**vy,su=s/p**vs,tu=t/p**vt;
   if((xu*tu-yu*su)%q!==0)throw Error("unit");
   checks++
  }
 }
 pairs++;
}
console.log({pairs,nonempty,checks,result:"PASS"});
// Expected: pairs=2062, nonempty=35, checks=14100, PASS.
