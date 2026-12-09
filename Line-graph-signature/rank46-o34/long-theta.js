"use strict";
// A bounded stencil only on pairs of degree-two vertices of the four possible weighted thetas.
let all=0;
for(let a=1;a<=9;a++)for(let b=a;b<=9;b++)for(let c=b;c<=9;c++){
 if(a+b<7||b+c>9)continue;
 const adj=[[],[]];
 for(const l of [a,b,c]){let u=0;for(let i=1;i<=l;i++){const v=i===l?1:adj.push([])-1;adj[u].push(v);adj[v].push(u);u=v;}}
 let n=0,minGap=99;
 for(let u=2;u<adj.length;u++)for(let v=u+1;v<adj.length;v++){
  const paths=[];
  function dfs(w,vis,len){if(w===v){paths.push(len);return;}for(const y of adj[w])if(!vis.includes(y))dfs(y,[...vis,y],len+1);}
  dfs(u,[u],0);
  const d=Math.min(...paths),D=Math.max(...paths);minGap=Math.min(minGap,D-d);n++;
  if(Math.max(1,7-d)<=9-D)throw Error("admissible ear "+[a,b,c,u,v,d,D]);
 }
 all++;console.log("theta",a,b,c,"pairs",n,"minimum path gap",minGap);
}
if(all!==4)throw Error("wrong number of theta shapes");
