// Exact finite check for the three-point modal onset.
const assert=require("node:assert/strict");
const gcd=(a,b)=>b?gcd(b,a%b):a;
const H=[40,100,250,500,1000,4000,10000,40000];
const lim=41000,phi=Array.from({length:lim+1},(_,i)=>i);
for(let p=2;p<=lim;p++)if(phi[p]===p)for(let j=p;j<=lim;j+=p)phi[j]-=phi[j]/p;
function count(q,h){
 let top=0,best=-1,bys=[];
 for(let b=2;b<q;b++){
   const g=Math.floor((q-1)/b);
   const f=phi[b]*(g*q-b*g*(g+1)/2);
   if(b>h)top+=f;
   else if(f>best){best=f;bys=[b]} else if(f===best)bys.push(b);
 }
 return {top,best,bys};
}
for(let q=3;q<=40;q++){
 const brute=Array(q).fill(0);
 for(let a=1;a<=q;a++)for(let b=a+1;b<=q;b++)for(let c=b+1;c<=q;c++)
   brute[(c-a)/gcd(b-a,c-a)]++;
 for(let h=2;h<q;h++){
   assert.equal(count(q,h).top,brute.slice(h+1).reduce((a,b)=>a+b,0));
   assert.equal(count(q,h).best,Math.max(...brute.slice(2,h+1)));
 }
}
for(const h of H){
 let q=h+1, crossing;
 for(const hi=h+Math.ceil(4*Math.sqrt(h));q<=hi;q++){
   const ans=count(q,h);
   if(ans.top>=ans.best&&!crossing)crossing=q;
   if(crossing)assert(ans.top>=ans.best);
 }
 assert(crossing);
 console.log({h,crossing,excess:crossing-h,nearModePrime:count(crossing,h).bys.every(p=>phi[p]===p-1)});
}
