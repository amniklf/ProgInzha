marka(sport). marka(fauna). marka(flora). marka(cosmos).
pos(1). pos(2). pos(3). pos(4).

left(1, 2). left(2, 3). left(3, 4). left(4, 1).
right(X, Y):- left(Y, X).
opp(1, 3). opp(2, 4). opp(3, 1). opp(4, 2).

otvet(Table):-
    Table = [p(volk, VolkPos, VolkMark), p(naf, NafPos, NafMark), p(nuf, NufPos, NufMark), p(nif, NifPos, NifMark)],
    VolkPos = 1,
	VolkMark = fauna,
    
    pos(NafPos), pos(NufPos), pos(NifPos),
    VolkPos \= NafPos, NafPos \= NufPos, NafPos \= NifPos,
    VolkPos \= NufPos, VolkPos \= NifPos, NufPos \= NifPos,
    
    marka(NafMark), marka(NufMark), marka(NifMark),
    VolkMark \= NafMark, NafMark \= NufMark, NafMark \= NifMark,
    VolkMark \= NufMark, VolkMark \= NifMark, NufMark \= NifMark,
    
    left(NafPos, VolkPos),
    opp(NufPos, NafPos),
    NufMark \= sport,
    
    member(p(_, CosmosPos, cosmos), Table),
    right(CosmosPos, NifPos).