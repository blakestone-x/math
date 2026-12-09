const M={2:14,3:13,4:12,5:11},P=[];
for(let o=1;o<=27;o++)for(let r=0;r<=Math.floor((o+2)/2);r++){const b=o+2-2*r;if(b<2)continue;
const cs=[];for(let c=o%2?3:2;c<=b;c+=2){
if(r>0&&o<(M[c]||6))continue;
if(c<=5&&28-o>c-2&&28-o<M[c])continue;
if(c===2&&o!==14)continue;
if(c===3&&![1,13,15,27].includes(o))continue;
cs.push(c);
}
if(!cs.length)continue;
const f=b-(r%2?4:2);if(f>4)continue;
P.push({o,r,b,f,cs});}
const bad=[];
function go(o,ds,f,lo,A){if(!o){const X=(ds-6)/2;if(A.length>=2&&f<=0&&X>=A.length-1&&Number.isInteger(X))bad.push({X,A});return;}
for(let i=lo;i<P.length;i++){const x=P[i];if(x.o>o)break;go(o-x.o,ds+x.b,f+x.f,i,[...A,x]);}}
go(28,0,0,0,[]);const plain=bad.map(({X,A})=>[X,A.map(({o,r,b})=>[o,r,b])]);
const expected=[[3,[[1,0,3],[1,0,3],[12,5,4],[14,7,2]]],[2,[[1,0,3],[12,5,4],[15,7,3]]],[2,[[1,0,3],[13,5,5],[14,7,2]]],[2,[[2,0,4],[12,5,4],[14,7,2]]],[1,[[12,5,4],[16,7,4]]],[1,[[13,5,5],[15,7,3]]],[1,[[14,5,6],[14,7,2]]]];
if(JSON.stringify(plain)!==JSON.stringify(expected))throw Error("unexpected bad deficit tuples");
for(const row of plain)console.log(JSON.stringify(row));
// Check the two local saving caps using the same order/rank tokens.
const tok=[[1,6,1],[2,6,1],[2,8,1],[3,10,2],[4,11,2],[5,12,3],[6,13,3]],F=Array.from({length:17},()=>Array(7).fill(-Infinity));
for(let o=0;o<=16;o++){F[o][0]=0;for(let r=1;r<=6;r++)for(const [p,v,c] of tok)if(v<=o&&p<=r)F[o][r]=Math.max(F[o][r],c+F[o-v][r-p]);}
if(F[11][4]!==2||F[16][6]!==3)throw Error("saving caps");console.log("exchange feedback caps",F[11][4],F[16][6]);