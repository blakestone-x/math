const assert=require('assert');
const pop=x=>{let n=0;while(x){x&=x-1;n++;}return n};
function test(n,hs){
 const all=(1<<n)-1,den=1<<(n-1),terms=[];
 for(let T=1;T<=all;T++)if(pop(T)%2===0){
   const p=hs.reduce((z,e)=>z+((T&e)===T?1<<(n+1-pop(e)):0),0);
   if(p)terms.push([T,p]);
 }
 let ed=[];
 for(let i=0;i<n;i++)for(let j=i+1;j<n;j++)if(terms.some(([T])=>(T>>i&1)&&(T>>j&1)))ed.push([i,j]);
 function cut(x){let b=0;ed.forEach(([i,j],a)=>{if((x>>i^x>>j)&1)b|=1<<a});return b;}
 function gc(x){return terms.reduce((z,[T,p])=>z+(pop(x&T)&1)*p,0);}
 function component(x,v){let R=1<<v,old;do{old=R;for(let [i,j]of ed){if((R>>i&1)&&(x>>j&1))R|=1<<j;if((R>>j&1)&&(x>>i&1))R|=1<<i;}}while(old!==R);return R;}
 function connected(x){return x!==0&&component(x,Math.floor(Math.log2(x&-x)))===x;}
 if(!connected(all))return [0,0,0];
 let cases=0,proj=0,checks=0;
 for(let s=0;s<n;s++)for(let t=s+1;t<n;t++){
   let cuts=[];for(let x=0;x<=all;x++)if((x>>s&1)&&!(x>>t&1))cuts.push(x);
   // Verify the normalization step directly for every s-t cut.
   for(let x of cuts){
     let y=all^x,z=x;
     while(!(connected(z)&&connected(all^z))){
       const A=z&~component(z,s);
       if(A){const C=component(z,Math.floor(Math.log2(A&-A)));let zz=z^C;assert(gc(zz)<=gc(z)&&pop(cut(zz))<=pop(cut(z)));z=zz;}
       else{const B=(all^z)&~component(all^z,t);const C=component(all^z,Math.floor(Math.log2(B&-B)));let zz=z^C;assert(gc(zz)<=gc(z)&&pop(cut(zz))<=pop(cut(z)));z=zz;}
     }
     checks++;
   }
   for(let h=0;h<=ed.length;h++){
     let cand=0,best=Infinity;
     for(let x of cuts)if(pop(cut(x))<=h){best=Math.min(best,gc(x));if(connected(x)&&connected(all^x))cand|=cut(x);}
     const parent=Array.from({length:n},(_,i)=>i),root=i=>parent[i]===i?i:parent[i]=root(parent[i]);
     ed.forEach(([i,j],a)=>{if(!(cand>>a&1))parent[root(i)]=root(j);});
     for(let i=0;i<n;i++)root(i);
     let B=Infinity;
     let projected=terms.map(([T,p])=>{let mask=0;for(let i=0;i<n;i++)if(T>>i&1)mask^=1<<root(i);assert(pop(mask)%2===0);for(let i=0;i<n;i++)if(mask>>i&1)for(let j=i+1;j<n;j++)if(mask>>j&1)assert(ed.some(([a,b])=>(root(a)===i&&root(b)===j)||(root(a)===j&&root(b)===i)));return [mask,p]});
     for(let x of cuts)if((cut(x)&~cand)===0){
       let val=projected.reduce((z,[T,p])=>z+(pop(x&T)&1)*p,0);assert.equal(val,gc(x));proj++;
       if(pop(cut(x))<=h)B=Math.min(B,val);
     }
     assert.equal(B,best);cases++;
   }
 }
 return [cases,proj,checks];
}
let cases=0,checks=0,proj=0,H=0;
for(let n=2;n<=4;n++){let E=[];for(let e=1;e<1<<n;e++)if(pop(e)>=2)E.push(e);for(let m=0;m<1<<E.length;m++){let hs=E.filter((_,i)=>m>>i&1);let a=test(n,hs);cases+=a[0];proj+=a[1];checks+=a[2];H++;}}
console.log('PASS exact normalization and quotient tests on all labeled hypergraphs n=2..4:',H);
console.log('PASS terminal/cut-budget optimum comparisons after noncandidate contraction:',cases);
console.log('PASS parity projection and clique checks on lifted cuts:',proj);
console.log('PASS all initial cut connected-side normalizations:',checks);
