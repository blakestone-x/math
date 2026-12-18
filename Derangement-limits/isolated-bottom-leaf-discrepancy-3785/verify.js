const ok=(v,m)=>{if(!v)throw Error(JSON.stringify(m))};
function each(n,f){const p=[];function go(mask){if(p.length===n)return f(p);for(let j=1;j<=n;j++)if(!(mask&(1<<j))){p.push(j);go(mask|(1<<j));p.pop()}}go(0)}
function calc(n,word){
 const k=word.length,z=word.indexOf("S");let N=0,P=0,W=0,hr=0,ht=0;
 each(n,p=>{
  const tab=new Map(),cs=[0];
  for(let h=0;h<=n;h++){
   function rec(j,l){if(j===k){
    if(l!==n)return;const key=cs.join(",");(tab.get(key)||tab.set(key,[]).get(key)).push(h);
    let a=cs[z],b=cs[z+1]-1;while(b>=a&&p[b]<=h){W++;b--}return;
   }
   let b=0,t=n+1;for(let r=l;r<=n;r++){
    if(r>l){const x=p[r-1];if(x<=h){if(x<=b)break;b=x}else{if(word[j]==="B"||x>=t)break;t=x}}
    cs.push(r);rec(j+1,r);cs.pop();
   }}
   rec(0,0);
  }
  N+=tab.size>0;P+=tab.size;
  for(const [k,hs] of tab)for(let j=1;j<word.length;j++)if(word[j-1]!==word[j]){
   const a=k.split(",").map(Number);a[j]++;const ys=tab.get(a.join(","));
   if(ys?.some(y=>hs.includes(y))){if(word[j-1]==="S")hr++;else ht++;}
  }
 });
 return {n,word,N,P,W,hr,ht};
}
for(const word of ["SBSBS","SSBSB","BSBSBSB","SBSB","BSBSB"]){
 const s=[...word].filter(x=>x==="S").length,d=word.length-s;
 const coarse="S".repeat(s)+"B".repeat(d-1), A=calc(6,coarse), B=calc(5,coarse), C=calc(6,word);
 const ell=d-+(word[0]==="B"),r=d-+(word.at(-1)==="B");
 ok(C.hr===ell*(A.W-(s-1)*B.W)&&C.ht===r*(A.W-s*B.W),[A,B,C]);
 console.log(JSON.stringify({word,N:C.N,P:C.P,E:C.hr+C.ht,W:A.W,Wprev:B.W}));
}