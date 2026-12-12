function obstructions(O,N,D,need,bridgeless){
const M={2:14,3:13,4:12,5:11},P=[];
for(let o=1;o<N;o++)for(let r=0;r<=Math.floor((o+2)/2);r++){const b=o+2-2*r;if(b<2)continue;
const cs=[];for(let c=o%2?3:2;c<=b;c+=2){
if(r>0&&o<(M[c]||6))continue;
if(c<=5&&O-o>c-2&&O-o<M[c])continue;


cs.push(c);
}
if(!cs.length)continue;
const f=b-(r%2?4:2);if(f>4+Math.max(0,D-need))continue;
P.push({o,r,b,f,cs});}
const bad=[];
function go(o,ds,f,lo,A){if(!o){const X=(ds-D)/2;if(A.length>=2&&f<=D-need&&X>=A.length-1+Number(bridgeless)&&Number.isInteger(X))bad.push({X,A});return;}
for(let i=lo;i<P.length;i++){const x=P[i];if(x.o>o)break;go(o-x.o,ds+x.b,f+x.f,i,[...A,x]);}}
go(N,0,0,0,[]);const plain=bad.map(({X,A})=>[X,A.map(({o,r,b})=>[o,r,b])]);

return plain;
}
const cells=[[32,31,7,6,false],[34,32,10,10,false]];
for(let n=20;n<=24;n++)cells.push([32,n,n-18,6,true]);
for(const x of cells){const a=obstructions(...x);if(a.length)throw Error(JSON.stringify([x,a]));console.log("cotree",JSON.stringify(x),"empty");}
