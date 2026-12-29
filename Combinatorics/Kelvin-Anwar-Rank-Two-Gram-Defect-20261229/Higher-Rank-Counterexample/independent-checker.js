"use strict";
const rowStrings=["00101010000110101110111","00010101001001011110111","01110110101101100100010","10111001011110010100010","01101110011011011000100","10011101100111101000100","10101011101001110010001","01010111010110110010001","00011010111010101111000","00100101110101011111000","10110110010001100101101","01111001100010010101101","01101101011000101001011","10011110100100011001011","10100111101010000011110","01011011010101000011110","11001100110011000110011","11110000111100001010101","11000011110000111100110","00000000111111110001111","11001100001100110111100","11110000000011111011010","11000011001111001101001"],signStrings=["+++-+-+-++-++-+-++++++++","++-+-+-++++--+-+++++++++","+-++-++--+++-++-+-+-+-+-","-++++--++-+++--++-+-+-+-","+-+-+++-+-+-++-+++--++--","-+-+++-+-+-++++-++--++--","-++-+-++-++--++++--++--+","+--+-++++--++-+++--++--+","++-++-+---+-+-+-++++----","+++--+-+---+-+-+++++----","-+++-++-+----++-+-+--+-+","+-+++--+-+--+--++-+--+-+","+-+-++-++-+---+-++----++","-+-++++--+-+---+++----++","-++--+++-++-+---+--+-++-","+--++-+++--+-+--+--+-++-","--++++++--++++++-+++-+++","----++------++--+-+++-++","--++------++----++-+++-+","------++------+++++-+++-","--++++++++-------++++---","----++--++++--+++-++-+--","--++----++--++++++-+--+-","------++++++++--+++----+"];
const M=rowStrings.map(r=>[...r].map(Number)),givenH=signStrings.map(r=>[...r].map(c=>c==="+"?1:-1));
const n=23,k=12,lambda=6,mu=6;
const tr=A=>A[0].map((_,j)=>A.map(r=>r[j]));
const dot=(a,b)=>a.reduce((s,x,i)=>s+x*b[i],0), gram=A=>A.map(r=>A.map(s=>dot(r,s)));
const sum=a=>a.reduce((s,x)=>s+x,0);
function assert(b,msg){if(!b)throw Error(msg)}
for(const A of [M,tr(M)])for(const r of A)assert(sum(r)===k,"margin");
let E=gram(M).map((r,i)=>r.map((x,j)=>x-(i===j?mu:0)-lambda)),F=gram(tr(M)).map((r,i)=>r.map((x,j)=>x-(i===j?mu:0)-lambda));
function rank(A){A=A.map(r=>r.map(BigInt));let k=0;for(let j=0;j<A[0].length;j++){let p=A.findIndex((r,i)=>i>=k&&r[j]!==0n);if(p<0)continue;[A[p],A[k]]=[A[k],A[p]];for(let i=k+1;i<A.length;i++){let a=A[i][j],b=A[k][j];if(a)for(let v=j;v<A[i].length;v++)A[i][v]=b*A[i][v]-a*A[k][v];}k++;}return k;}
let s=E.flat().reduce((s,x)=>s+x*x,0),sf=F.flat().reduce((s,x)=>s+x*x,0),re=rank(E),rf=rank(F);assert(s===32&&sf===32&&re===8&&rf===8,"defect");
let parity=x=>{let p=0;while(x){p^=x&1;x>>=1;}return p};
let w=[[0,0,1,1],[0,0,-1,1],[1,1,0,0],[-1,1,0,0]];
let H8=Array.from({length:8},(_,i)=>Array.from({length:8},(_,j)=>1-2*parity(i&j)));
let F0=H8.map(r=>r.map((x,j)=>j%4===0?-x:x));
let D=Array.from({length:8},(_,i)=>Array.from({length:8},(_,j)=>i%4===j%4?(i>=4&&j>=4?-1:1):0));
let C=Array.from({length:8},(_,i)=>Array.from({length:8},(_,j)=>w[i%4][j%4]+(i%4===(j%4^1)?(i>>2)===(j>>2)?1:-1:0)));
let G=Array.from({length:8},(_,i)=>Array.from({length:8},(_,j)=>-sum(Array.from({length:8},(_,u)=>sum(Array.from({length:8},(_,v)=>H8[v][j]*D[v][u]*F0[i][u]))))/4));
let H=Array.from({length:24},(_,i)=>Array.from({length:24},(_,j)=>i<16&&j<16?D[i>>1][j>>1]+C[i>>1][j>>1]*(1-2*((i^j)&1)):i<16?H8[i>>1][j-16]:j<16?F0[i-16][j>>1]:G[i-16][j-16]));
let eqH=H.flat().every((x,i)=>x===givenH.flat()[i]);assert(eqH,"H match");
let perm=[16,...Array.from({length:24},(_,i)=>i).filter(i=>i!==16)];let P=perm.map(i=>perm.map(j=>H[i][j]));let dephase=P.map((r,i)=>r.map((x,j)=>x*P[0][j]*P[i][0]*P[0][0]));let MM=dephase.slice(1).map(r=>r.slice(1).map(x=>(1-x)/2));assert(MM.flat().every((x,i)=>x===M.flat()[i]),"M match");
let hg=gram(H).map((r,i)=>r.map((x,j)=>x-(i===j?24:0))),hfg=gram(tr(H)).map((r,i)=>r.map((x,j)=>x-(i===j?24:0)));
let rowNorm=hg.flat().reduce((s,x)=>s+x*x,0),colNorm=hfg.flat().reduce((s,x)=>s+x*x,0);assert(rowNorm===512&&colNorm===512,"H Gram norm");assert(rank(hg)===8&&rank(hfg)===8,"H Gram rank");
console.log(JSON.stringify({rowMargins:M.map(sum),colMargins:tr(M).map(sum),s,sf,re,rf,signRowNorm:rowNorm,signColNorm:colNorm,signMatches:576,binaryMatches:529,gramEntries:2*23**2+2*24**2,defectEntryCounts:E.flat().reduce((x,v)=>(x[v]=(x[v]||0)+1,x),{})}));
