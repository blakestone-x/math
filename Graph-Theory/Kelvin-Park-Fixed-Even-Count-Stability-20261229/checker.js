'use strict';
let cases=0,checks=0;
const pairs=[[0,1],[0,2],[1,2]];
for(let s=3;s<=51;s+=2)for(const X of pairs)for(const Y of pairs)for(let p=0;p<=1;p++){
 const m=s-1,x=m,y=m+1,A=X.find(c=>Y.includes(c)),b=X.find(c=>c!==A),c=Y.find(c=>c!==A);
 const C=Array.from({length:m+2},()=>[0,0,0]);
 function put(i,j,col){C[i][col]++;C[j][col]++}
 for(let i=0;i<m;i++){
   put(x,i,p&&i===0?b:A);put(y,i,p&&i===(b===c?1:0)?c:A);
   for(let j=i+1;j<m;j++)put(i,j,p&&b===c&&i===0&&j===1?3-A-b:A)
 }
 for(let i=0;i<m;i++){if(C[i].some(v=>v!==0&&v%2===0))throw Error('odd interior');checks++}
 for(const [z,P] of [[x,X],[y,Y]]){for(let k=0;k<3;k++){if(P.includes(k)?C[z][k]%2!==p:C[z][k]!==0)throw Error('terminal');checks++}}
 cases++;
}
console.log(JSON.stringify({cases,checks}));

