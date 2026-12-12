"""Exact coefficient/exponent majorants for the Anchor104 transfer only."""
from fractions import Fraction as F

def require(ok):
    if not ok:
        raise ArithmeticError("failed numerical comparison")

def covered(a,b):
    require(a<=258368 and b<=2418)

def anchors(b_k,q_2,q_k,a,e):
    require(864+q_2*104==a and b_k*48+q_k*104==e)
    covered(a,e)

covered(7,1)
require(2**16+1==65537<=2**17)
require(12<=2**4 and 40+4+17+23*105==2476)
require(F(1,4)+23==F(93,4))
covered(2476,F(93,4))
anchors(0,2476,F(93,4),258368,2418)
print("core witnesses: 2^258368 K^2418")
require(8+2==10 and 24<=2**5 and 5+17+105==127)
covered(127,F(9,4))
anchors(2,127,F(9,4),14072,330)
require(8+3<=2**4 and 2*2**210+3<=2**212)
covered(212,2)
print("pooled chains: 2^14072 K^330")

N=8748
require(max(2*(4*N+1),8)<=2**17 and 17+2*105==227)
require(64+8*227==1880)
covered(1880,16)
require(2*(32*N**2+1)*43<=2**39 and 39+17*105==1824)
anchors(0,1824,17,190560,1768)
require(5<=256*N*N+1<=2**35 and 35+2*105==245)
covered(245,2)
print("circle and pinned blocks: 2^1880 K^16; 2^190560 K^1768")
require(2**258368<10**78000)
print("n >= 2^258368 K^2418 suffices; K=1 below 10^78000")
