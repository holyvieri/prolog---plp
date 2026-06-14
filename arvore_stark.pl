% =================================================================
% BASE DE CONHECIMENTO: FAMÍLIA STARK (GAME OF THRONES)
% =================================================================

% Fato Base: O Rickard é o patriarca e a raiz da Casa Stark.
stark_de_sangue(rickard).

% --- FATOS DE GÊNERO ---
masculino(rhaegar).    % pai biológico do Jon Snow (Aegon Targaryen)
masculino(rickard).
masculino(eddard).      % Ned Stark
masculino(benjen).      % tio Benjen (Patrulha da Noite)
masculino(robb).
masculino(bran).
masculino(rickon).
masculino(jon).         % Jon Snow
masculino(samwell).     % amigo do Jon
masculino(gendry).      % amigo da Arya

feminino(catelyn).
feminino(lyanna).       % irmã do Ned (Mãe biológica do Jon)
feminino(sansa).
feminino(arya).
feminino(ygritte).      %  mulé do Jon

% --- FATOS DE PARENTESCO DIRETO ---
% Filhos de Rickard Stark (Geração dos Pais)
pai(rickard, eddard).
pai(rickard, benjen).
pai(rickard, lyanna).

% Filhos de Eddard (Ned) Stark e Catelyn Stark
pai(eddard, robb).
pai(eddard, sansa).
pai(eddard, arya).
pai(eddard, bran).
pai(eddard, rickon).

mae(catelyn, robb).
mae(catelyn, sansa).
mae(catelyn, arya).
mae(catelyn, bran).
mae(catelyn, rickon).

% O Segredo de Jon Snow (Filho de Lyanna Stark, o que o torna primo dos filhos do Ned)
mae(lyanna, jon).
pai(rhaegar, jon).     % (Aegon Targaryen)

% --- FATOS DE RELACIONAMENTO E AMIZADE (Relações Base) ---
casal(eddard, catelyn).
casal(jon, ygritte).

amigo(jon, samwell).
amigo(arya, gendry).

% =================================================================
% REGRAS DE RELACIONAMENTO
% =================================================================

% X é progenitor de Y se X for pai de Y ou se X for mãe de Y
progenitor(X, Y) :- pai(X, Y) ; mae(X, Y).

% X e Y são irmãos se compartilham pelo menos um progenitor comum e X não é Y
irmao(X, Y) :- progenitor(Z, X), progenitor(Z, Y), X \= Y.

% X é avô de Y se X for pai de um indivíduo Z, e esse Z for progenitor de Y
avo(X, Y) :- pai(X, Z), progenitor(Z, Y).

% X é avó de Y se X for mãe de um indivíduo Z, e esse Z for progenitor de Y
ava(X, Y) :- mae(X, Z), progenitor(Z, Y).

% X é tio de Y se X for irmão de um progenitor Z, e X for do gênero masculino
tio(X, Y) :- irmao(X, Z), progenitor(Z, Y), masculino(X).

% X é tia de Y se X for irmã de um progenitor Z, e X for do gênero feminino
tia(X, Y) :- irmao(X, Z), progenitor(Z, Y), feminino(X).

% X é primo de Y se o progenitor de X (P1) for irmão do progenitor de Y (P2), e X for masculino
primo(X, Y) :- progenitor(P1, X), progenitor(P2, Y), irmao(P1, P2), masculino(X).

% X é prima de Y se o progenitor de X (P1) for irmão do progenitor de Y (P2), e X for feminino
prima(X, Y) :- progenitor(P1, X), progenitor(P2, Y), irmao(P1, P2), feminino(X).

% --- REGRAS DE NAMORO E AMIZADE ---
% X namora Y se eles são um casal, independente da ordem 
namora(X, Y) :- casal(X, Y); casal(Y, X).

% X é amigo de Y se a amizade foi declarada entre eles em qualquer ordem
amizade(X, Y) :- amigo(X, Y).
amizade(X, Y) :- amigo(Y, X).

% =================================================================
% REGRA: PERTENCE À CASA STARK 
% =================================================================

% Regra Recursiva: Alguém é Stark de sangue se o seu pai for um Stark de sangue
stark_de_sangue(X) :- pai(Pai, X), stark_de_sangue(Pai).

%Regras Inclusivas:
% Condição A: É Stark de sangue (nasceu na casa).
casa_stark(X) :- stark_de_sangue(X).

% Condição B: Pertence à casa se for casado(a) com um Stark de sangue.
casa_stark(X) :- casal_base(Y, X), stark_de_sangue(Y).
casa_stark(X) :- casal_base(X, Y), stark_de_sangue(Y).