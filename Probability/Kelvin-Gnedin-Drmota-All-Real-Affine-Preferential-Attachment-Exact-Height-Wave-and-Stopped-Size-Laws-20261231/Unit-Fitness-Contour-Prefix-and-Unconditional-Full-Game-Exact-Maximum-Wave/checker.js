// Exact finite diagnostics for the first-child contour decomposition of PORTs.
const hist = new Map();
let trees=0, prefixes=0, allocations=0, recompositions=0, maxN=8;
function contour(T,v,arr){arr.push(1);for(const u of T[v])contour(T,u,arr);arr.push(-1);}
function pref(A){let d=0,m=0,M=[0];for(const x of A){d+=x;m=Math.max(m,d);M.push(m);}if(d!==0)throw Error("unbalanced");return M;}
function size(T,v){let x=1;for(const u of T[v])x+=size(T,u);return x;}
function group(T,children){const a=[1];for(const v of children)contour(T,v,a);a.push(-1);return a;}
const fact=n=>{let v=1n;for(let i=2;i<=n;i++)v*=BigInt(i);return v;};
const odd=n=>{let v=1n;for(let k=1;k<=n;k+=2)v*=BigInt(k);return v;};
function check(T){
 const n=T.length;
 if(n<2)return;
 trees++;
 const ix=T[0].indexOf(1);if(ix<0)throw Error("missing first child");
 const L=group(T,T[0].slice(0,ix)), C=[];contour(T,1,C);
 const R=group(T,T[0].slice(ix+1));
 const A=[];contour(T,0,A);
 const seg=[L.slice(1,-1),C,R.slice(1,-1)], local=[L,C,R];
 const recon=[1,...seg[0],...seg[1],...seg[2],-1];
 if(A.join(",")!==recon.join(","))throw Error("contour decomposition");
 recompositions++;
 const H=pref(A), HM=local.map(pref);
 for(let k=0;k<=2*n;k++){
  let expect=0;
  if(k>0){
   expect=1;let remaining=k-1;
   for(let i=0;i<3;i++){
    const used=Math.max(0,Math.min(seg[i].length,remaining));
    if(i===1){if(used>0)expect=Math.max(expect,1+HM[i][used]);}
    else expect=Math.max(expect,HM[i][used+1]);
    remaining-=seg[i].length;
   }
  }
  prefixes++;
  if(expect!==H[k])throw Error("prefix mismatch "+JSON.stringify({n,k,expect,actual:H[k]}));
 }
 const m=[L.length/2,C.length/2,R.length/2].map(x=>x-1);
 if(m.reduce((a,b)=>a+b,0)!==n-2)throw Error("allocation sum");
 const key=n+":"+m.join(",");hist.set(key,(hist.get(key)??0n)+1n);
}
function gen(T){check(T);if(T.length===maxN)return;
 const n=T.length;
 for(let v=0;v<n;v++)for(let i=0;i<=T[v].length;i++){
  T[v].splice(i,0,n);T.push([]);gen(T);T.pop();T[v].splice(i,1);
 }
}
gen([[]]);
for(let n=2;n<=maxN;n++)for(let x=0;x<=n-2;x++)for(let y=0;y<=n-2-x;y++){
 const z=n-2-x-y, key=n+":"+[x,y,z].join(",");
 const expected=fact(n-2)/(fact(x)*fact(y)*fact(z))*odd(2*x-1)*odd(2*y-1)*odd(2*z-1);
 allocations++;
 if(hist.get(key)!==expected)throw Error("allocation histogram "+key);
}
const out={maxN,trees,prefixes,recompositions,allocations,mismatches:0};console.log(JSON.stringify(out));
