#!/usr/bin/env python3
"""Integer-coordinate witness Q from Adam Henriksson, Hexagon 2612.07622v1,
Appendix A, CC BY 4.0. Attribution retained; original coordinates unaltered.
This standalone check does not verify the universal upper bound.
"""
from itertools import combinations
Q = [[387681678,837215129],[213895655,1342564097],[232278465,1230963233],[1094903336,631016955],[214881513,1338032129],[240326393,1304067595],[-15537544,1676694082],[-19554696,1682589705],[496210384,522885660],[172740348,459232569],[-38071127,77897739],[-18949230,1681705401],[-590294206,-1067751738],[-864759151,-1403870280],[-949235394,-1511858095],[-1755191872,-2921440780],[-3893924657,-6569011013],[-5170244677,-8760686337],[-3089903111,-5188304876],[659905413,762534361],[745702343,568109804],[789281519,595554016],[-16218297,1677726344],[1080589436,671297299],[1035716110,657501849],[1221940360,645761755],[9639406828,1615628784],[1248429450,648794106],[1222027907,645751937],[466111004,975266951]]
def det(a,b,c):
    return (b[0]-a[0])*(c[1]-a[1])-(b[1]-a[1])*(c[0]-a[0])
assert len(Q)==len({tuple(p) for p in Q})==30
dets = [det(a,b,c) for a,b,c in combinations(Q,3)]
assert len(dets)==4060 and all(dets)
deg=[0]*30
for i,j in combinations(range(30),2):
    s=[det(Q[i],Q[j],Q[k]) for k in range(30) if k not in (i,j)]
    assert len(s)==28 and all(s)
    if sum(v>0 for v in s)==sum(v<0 for v in s)==14:
        deg[i]+=1
        deg[j]+=1
assert sum(deg)==140
print(f"points=30 triples={len(dets)} min_abs_det={min(map(abs,dets))}")
print(f"halving_lines={sum(deg)//2} ordered_pairs={sum(deg)}")

