// Independently test explicit affine-switching constructions for every unlabeled
// positive probability partition with minimal admissible power-of-two denominator,
// in dimensions 2,4,6,8,10,12. Checks every vertex and every individual switch.
"use strict";
function* parts(n,m=n,p=[]){if(n===0){yield p;return;}for(let a=Math.min(m,n);a>=1;a--)yield* parts(n-a,a,[...p,a]);}
let cases=0,vertices=0,neighborChecks=0,blocks=0,switchIncidences=0;
for(let n=2;n<=12;n+=2){
  const m=n/2, size=2**n;
  for(let k=1;2**k<=n;k++){
    const L=2**k;if(n%L)continue;
    const h=L/2,rep=n/L;
    for(const b of parts(L)){
      if(b.length<2||b.every(x=>x%2===0))continue;
      cases++;
      const q=b.length,lab=[];
      for(let i=0;i<q;i++)for(let j=0;j<b[i];j++)lab.push(i);
      const cols=[];
      for(let j=0;j<h;j++)for(let z=0;z<rep;z++)cols.push(j,j+h);
      const cs=new Int32Array(size),ds=new Int32Array(size),groups=new Map();
      for(let x=0;x<size;x++){
        let syn=0,del=0;
        for(let j=0;j<n;j++){if((x>>j)&1)syn^=cols[j];}
        for(let j=0;j<m;j++)if(((x>>(2*j))^(x>>(2*j+1)))&1)del|=1<<j;
        ds[x]=del;cs[x]=lab[syn];
        if(lab[syn]!==lab[syn^h]){
          if(!groups.has(del))groups.set(del,[]);
          groups.get(del).push([x,lab[syn^h]]);
        }
      }
      for(let x=0;x<size;x++){
        const counts=Array(q).fill(0);
        for(let j=0;j<n;j++){counts[cs[x^(1<<j)]]++;neighborChecks++;}
        if(counts.some((v,i)=>v!==rep*b[i]))throw Error("base mismatch");
        vertices++;
      }
      const expected=Math.min(2**m,2**(m+1)*(L-b[0])/L);
      if(groups.size!==expected)throw Error("block count mismatch");
      for(const [del,list] of groups){
        blocks++;
        if(list.length!==2**m)throw Error("block support mismatch");
        const changed=new Map();
        for(const [x,c] of list){
          if(ds[x]!==del||cs[x]===c)throw Error("direction mismatch");
          for(let j=0;j<n;j++){
            const y=x^(1<<j),old=y*q+cs[x],now=y*q+c;
            changed.set(old,(changed.get(old)||0)-1);
            changed.set(now,(changed.get(now)||0)+1);
            switchIncidences++;
          }
        }
        if([...changed.values()].some(x=>x!==0))throw Error("switch changes adjacency counts");
      }
    }
  }
}
console.log(JSON.stringify({cases,vertices,neighborChecks,blocks,switchIncidences,failures:0}));
