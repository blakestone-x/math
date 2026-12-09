function obstructions(O,N,D,need,bridgeless){
const M={2:14,3:13,4:12,5:11},P=[];
for(let o=1;o<N;o++)for(let r=0;r<=Math.floor((o+2)/2);r++){const b=o+2-2*r;if(b<2||!(r%2))continue;
const cs=[];for(let c=o%2?3:2;c<=b;c+=2){
if(r>0&&o<(M[c]||6))continue;
if(c<=5&&O-o>c-2&&O-o<M[c])continue;


cs.push(c);
}
if(!cs.length)continue;
const f=b-(r%2?4:2);if(f>6+Math.max(0,D-need))continue;
P.push({o,r,b,f,cs});}
const bad=[];
function simple(A,X){const n=A.length,U=[];for(let i=0;i<n;i++)for(let j=i+1;j<n;j++)U.push([i,j]);const d=Array(n).fill(0),mask=Array(n).fill(0);function rec(i,left){if(!left){if(d.some((x,i)=>!x||x>A[i].b))return false;let S=1,prev=0;while(S!==prev){prev=S;for(let j=0;j<n;j++)if(S>>j&1)S|=mask[j];}return S===(1<<n)-1;}if(U.length-i<left)return false;const [u,v]=U[i];if(d[u]<A[u].b&&d[v]<A[v].b){d[u]++;d[v]++;mask[u]^=1<<v;mask[v]^=1<<u;if(rec(i+1,left-1))return true;mask[u]^=1<<v;mask[v]^=1<<u;d[u]--;d[v]--;}return rec(i+1,left);}return X>=n-1&&rec(0,X);}
function go(o,ds,f,lo,A){if(!o){const X=(ds-D)/2;if(A.length>=2&&f<=D-need&&X>=A.length-1+Number(bridgeless)&&Number.isInteger(X)&&simple(A,X))bad.push({X,A});return;}
for(let i=lo;i<P.length;i++){const x=P[i];if(x.o>o)break;go(o-x.o,ds+x.b,f+x.f,i,[...A,x]);}}
go(N,0,0,0,[]);const plain=bad.map(({X,A})=>[X,A.map(({o,r,b})=>[o,r,b])]);

return plain;
}


const cases=[[[52,51,3,6,false],[[2,[[14,7,2],[14,7,2],[23,11,3]]],[2,[[14,7,2],[15,7,3],[22,11,2]]],[2,[[14,7,2],[18,9,2],[19,9,3]]],[2,[[15,7,3],[18,9,2],[18,9,2]]]]],[[54,52,6,10,false],[[3,[[6,1,6],[14,7,2],[14,7,2],[18,9,2]]],[3,[[10,3,6],[14,7,2],[14,7,2],[14,7,2]]],[3,[[12,5,4],[12,5,4],[14,7,2],[14,7,2]]]]],[[52,49,9,12,false],[]],[[54,50,12,14,false],[]],[[52,39,7,12,false],[]],[[54,42,4,10,false],[]]];
for(const [row,want] of cases){const got=obstructions(...row);if(JSON.stringify(got)!==JSON.stringify(want))throw Error(JSON.stringify([row,got]));console.log("cotree",JSON.stringify(row),JSON.stringify(got));}
