# Documentação: Programação Lógica em Prolog

## 📚 Introdução

Este documento explica os conceitos fundamentais de **Programação Lógica** usando Prolog, baseado na base de conhecimento da **Família Stark** (Game of Thrones).

Prolog é uma linguagem declarativa onde você descreve **fatos** e **regras**, e depois faz **consultas** para obter informações.

---

## 🎯 Conceitos Fundamentais de Programação Lógica

### 1. **Fatos (Facts)**

Um **fato** é uma afirmação verdadeira sobre o domínio.

```prolog
masculino(rickard).
masculino(eddard).
feminino(catelyn).
feminino(arya).

pai(rickard, eddard).
pai(eddard, robb).
mae(catelyn, robb).
```

**O que significa:**

- `masculino(rickard)` = Rickard é do gênero masculino
- `pai(rickard, eddard)` = Rickard é pai de Eddard

---

### 2. **Átomos (Atoms)**

Um **átomo** é a unidade básica de Prolog que representa um identificador, valor ou constante.

**Características:**

- Começa com **letra minúscula** ou está entre **aspas** (`'atom'`)
- Não pode ser decomposto ou mudado
- Representa uma entidade concreta ou um valor fixo

**Exemplos no código:**

```prolog
rickard           % átomo (identificador)
eddard            % átomo
catelyn           % átomo
masculino         % átomo (predicado)
arya              % átomo
robb              % átomo
```

**Diferença entre Variáveis e Átomos:**
| Tipo | Exemplo | Descrição |
|------|---------|----------|
| **Átomo** | `eddard`, `robb`, `true`, `false` | Começa com minúscula, é um valor fixo |
| **Variável** | `X`, `Y`, `Pessoa` | Começa com maiúscula, pode ser ligada a qualquer valor |

**Exemplo:**

```prolog
fato(eddard).           % eddard é um ÁTOMO
?- fato(X).             % X é uma VARIÁVEL que se unifica com eddard
% X = eddard
```

**Átomos Especiais:**

- `true` - sempre verdadeiro
- `false` - sempre falso
- `[]` - lista vazia
- `_` - variável anônima (não importa o valor)

---

### 3. **Regras (Rules)**

Uma **regra** define uma relação lógica entre fatos. Tem a forma: `cabeça :- corpo`

```prolog
% Regra: X é progenitor de Y se X é pai ou mãe de Y
progenitor(X, Y) :- pai(X, Y) ; mae(X, Y).
```

**Lógica:**

- `:-` significa "SE"
- `;` significa "OU"
- `,` significa "E"

**Interpretação:** "X é progenitor de Y SE X é pai de Y OU X é mãe de Y"

---

### 4. **Variáveis**

Variáveis começam com **letra maiúscula** ou `_` (não instanciada).

```prolog
irmao(X, Y) :- progenitor(Z, X), progenitor(Z, Y), X \= Y.
```

**O que significa:**

- `X`, `Y`, `Z` são variáveis
- `X \= Y` significa "X é diferente de Y"
- **Interpretação:** "X e Y são irmãos SE compartilham um progenitor comum Z E X é diferente de Y"

---

### 5. **Unificação**

Unificação é o processo de fazer duas expressões idênticas através da substituição de variáveis.

**Exemplos:**

- `progenitor(eddard, robb)` unifica com `progenitor(X, Y)` atribuindo `X=eddard` e `Y=robb`
- `progenitor(eddard, robb)` unifica com `progenitor(eddard, Z)` atribuindo `Z=robb`

---

### 6. **Backtracking**

Quando uma consulta tem múltiplas soluções, Prolog as encontra através de **backtracking** (retrocesso).

**Exemplo:**

```prolog
?- pai(rickard, X).
```

Prolog encontra todas as pessoas cujo pai é Rickard:

- `X = eddard`
- `X = benjen`
- `X = lyanna`

---

### 7. **Recursão**

Regras podem ser **recursivas**, referenciando a si mesmas.

```prolog
stark_de_sangue(rickard).
stark_de_sangue(X) :- pai(Pai, X), stark_de_sangue(Pai).
```

**O que significa:**

- Rickard é Stark de sangue (base)
- X é Stark de sangue SE seu pai é Stark de sangue (recursão)

---

### 8. **Resolução e Prova**

Prolog funciona por **resolução**: para provar uma meta, encontra uma cláusula que unifica e prova o corpo da cláusula.

**Exemplo de prova:**

```
Consulta: ?- irmao(robb, sansa).

1. Procura regra: irmao(X, Y) :- progenitor(Z, X), progenitor(Z, Y), X \= Y.
2. Unifica: X=robb, Y=sansa
3. Prova: progenitor(Z, robb), progenitor(Z, sansa), robb \= sansa
4. Encontra Z=eddard (comum)
5. Sucesso! ✓
```

---

### 9. **Predicados como Funções (Transformadores)**

Em Prolog, você pode usar predicados para calcular resultados, similar a funções em linguagens imperativas.

**Padrão: `predicado(entrada1, entrada2, ..., saída)`**

O argumento final é geralmente usado para a **saída/resultado**. Você pode:

- **Calcular**: conhecer as entradas e obter a saída
- **Verificar**: conhecer entrada e saída, confirmar se é válido
- **Gerar**: buscar diferentes combinações

**Exemplos Práticos:**

#### **Exemplo 1: Contagem de Filhos**

```prolog
% Regra: contar_filhos(Pai, Quantidade)
contar_filhos(eddard, 5) :-
    findall(X, pai(eddard, X), Filhos),
    length(Filhos, 5).

% Consulta para calcular:
?- contar_filhos(eddard, N).
% N = 5
```

#### **Exemplo 2: Diferença de Idade**

```prolog
% Fatos de nascimento
nasc_ano(rickard, 240).
nasc_ano(eddard, 263).
nasc_ano(robb, 283).

% Regra: diferenca_idade(Pessoa1, Pessoa2, Diferenca)
diferenca_idade(P1, P2, Diff) :-
    nasc_ano(P1, Ano1),
    nasc_ano(P2, Ano2),
    Diff is Ano2 - Ano1.  % 'is' executa cálculo aritmético

% Consultas:
?- diferenca_idade(rickard, eddard, D).
% D = 23  (nascimento de Eddard menos nascimento de Rickard)

?- diferenca_idade(eddard, robb, D).
% D = 20  (nascimento de Robb menos nascimento de Eddard)

% Buscar relações:
?- diferenca_idade(rickard, X, 20).  % Quem nasceu 20 anos após Rickard?
% X = robb
```

#### **Exemplo 3: Grau de Parentesco**

```prolog
% Regra: parentesco(Pessoa1, Pessoa2, Grau)
parentesco(X, X, 0) :- !.  % Mesmo indivíduo tem grau 0 (cut para evitar recursão)

parentesco(X, Y, 1) :-
    (pai(X, Y) ; mae(X, Y) ; pai(Y, X) ; mae(Y, X)).  % Pais e filhos

parentesco(X, Y, 1) :-
    irmao(X, Y).  % Irmãos são próximos

parentesco(X, Y, 2) :-
    (avo(X, Y) ; avo(Y, X) ; tio(X, Y) ; tio(Y, X)).  % Avós e tios

% Consultas:
?- parentesco(eddard, robb, G).
% G = 1  (pai e filho)

?- parentesco(robb, sansa, G).
% G = 1  (irmãos)

?- parentesco(rickard, robb, G).
% G = 2  (avô e neto)
```

#### **Exemplo 4: Contar Descendentes**

```prolog
% Regra: contar_descendentes(Pessoa, Quantidade)
contar_descendentes(Pessoa, Total) :-
    findall(D, progenitor(Pessoa, D), Filhos1),
    findall(N, (progenitor(Pessoa, F), progenitor(F, N)), Filhos2),
    append(Filhos1, Filhos2, Todos),
    length(Todos, Total).

% Consulta:
?- contar_descendentes(rickard, Total).
% Total = 11  (filhos + netos de Rickard)
```

#### **Exemplo 5: Verificar e Calcular (Bi-direcional)**

```prolog
% Regra: membro_familia(Pessoa, Casa, EhMembro)
membro_familia(X, stark, true) :- casa_stark(X), !.
membro_familia(_, _, false).

% Calcula:
?- membro_familia(arya, stark, Resultado).
% Resultado = true

?- membro_familia(rhaegar, stark, Resultado).
% Resultado = false

% Verifica:
?- membro_familia(arya, stark, true).
% true
```

**Operadores Aritméticos Úteis:**

```prolog
X is Y + Z      % Adição
X is Y - Z      % Subtração
X is Y * Z      % Multiplicação
X is Y / Z      % Divisão
X is Y mod Z    % Resto
X is Y // Z     % Divisão inteira
X is sqrt(Y)    % Raiz quadrada
X is abs(Y)     % Valor absoluto
X is max(Y, Z)  % Máximo
X is min(Y, Z)  % Mínimo
```

**Comparações:**

```prolog
X =:= Y    % Igualdade aritmética
X \=:= Y   % Desigualdade aritmética
X < Y      % Menor que
X > Y      % Maior que
X =< Y     % Menor ou igual
X >= Y     % Maior ou igual
```

---

## 🔍 Exemplos de Consultas

Abra o SWI-Prolog e teste estas consultas. Use `Enter` para a primeira resposta e `;` para próximas.

### **Consultas Simples (Verificação)**

```prolog
?- masculino(robb).
% true

?- feminino(arya).
% true

?- pai(eddard, rickon).
% true

?- pai(rickard, sansa).
% false (Rickard não é pai de Sansa)
```

---

### **Consultas com Variáveis (Busca)**

```prolog
% Todos os filhos de Eddard?
?- pai(eddard, X).
% X = robb;
% X = sansa;
% X = arya;
% X = bran;
% X = rickon.

% Todos os pais de Robb?
?- pai(X, robb).
% X = eddard;
% X = rhaegar. (? Verifica se rhaegar é pai de robb - provavelmente false)

% Todos os progenitores de Arya?
?- progenitor(X, arya).
% X = eddard;
% X = catelyn.
```

---

### **Consultas de Relacionamento**

```prolog
% Irmãos de Robb?
?- irmao(robb, X).
% X = sansa;
% X = arya;
% X = bran;
% X = rickon.

% Avós de Bran?
?- avo(X, bran).
% X = rickard. (pai de Eddard, que é pai de Bran)

% Tios de Arya?
?- tio(X, arya).
% X = benjen. (irmão de Eddard, masculino)

% Primos de Robb?
?- primo(X, robb).
% (Depende se há primos definidos na árvore)

% Quem namora com quem?
?- namora(jon, X).
% X = ygritte.

% Amigos de Arya?
?- amizade(arya, X).
% X = gendry.
```

---

### **Consultas de Casa Stark**

```prolog
% Quem pertence à Casa Stark?
?- casa_stark(X).
% X = rickard;
% X = eddard;
% X = benjen;
% X = lyanna;
% ... (todos os Starks de sangue e casados com Starks)

% Catelyn pertence à Casa Stark?
?- casa_stark(catelyn).
% true (porque é casada com Eddard, que é Stark)

% Jon pertence à Casa Stark?
?- casa_stark(jon).
% false (? Depende da implementação - Jon é tecnicamente Targaryen de sangue)
```

---

### **Consultas Complexas (Combinadas)**

```prolog
% Todos os filhos de Rickard?
?- pai(rickard, X).
% X = eddard;
% X = benjen;
% X = lyanna.

% Todos os descendentes de Rickard (até 2 gerações)?
?- progenitor(rickard, P1), progenitor(P1, X).
% P1 = eddard, X = robb;
% P1 = eddard, X = sansa;
% ... (netos de Rickard)

% Mulheres da Casa Stark?
?- casa_stark(X), feminino(X).
% X = lyanna;
% X = sansa;
% X = arya.

% Homens que namoram mulheres amigas de Arya?
?- amizade(arya, Y), masculino(X), namora(X, Y).
% (tenta encontrar correlações)
```

---

## 💻 Como Instalar e Rodar Prolog no VS Code

### **Passo 1: Instalar SWI-Prolog**

#### **Windows:**

1. Acesse: https://www.swi-prolog.org/download/stable
2. Baixe o instalador para Windows (`.exe`)
3. Execute e instale com as opções padrão
4. Verifique a instalação no PowerShell:
   ```powershell
   swipl --version
   ```

#### **macOS:**

```bash
brew install swi-prolog
```

#### **Linux (Ubuntu/Debian):**

```bash
sudo apt-get install swi-prolog
```

---

### **Passo 2: Instalar Extensão no VS Code**

1. Abra VS Code
2. Vá em **Extensions** (Ctrl+Shift+X)
3. Procure por: `Prolog` ou `SWI-Prolog`
4. Recomendados:
   - **Prolog** (by arthurwang)
   - **Prolog Language Support** (melhor suporte)

---

### **Passo 3: Configurar VS Code para Prolog**

1. Abra as **Configurações** (Ctrl+,)
2. Procure por `Prolog`
3. Configure o caminho do executável:
   - **Windows:** `C:\\Program Files\\swipl\\bin\\swipl.exe`
   - **Linux/macOS:** `/usr/bin/swipl`

---

### **Passo 4: Rodar o Código Prolog**

#### **Opção A: Executar Arquivo Diretamente**

```powershell
# No terminal VS Code
swipl arvore_stark.pl
```

Isso abre o Prolog com o arquivo carregado. Você pode fazer consultas:

```prolog
?- pai(eddard, X).
```

#### **Opção B: Usar Extensão (Recomendado)**

1. Abra o arquivo `.pl`
2. Clique com botão direito → **Run Prolog**
3. Ou use o atalho: **Ctrl+Alt+E**
4. A janela do Prolog abre automaticamente

#### **Opção C: Carregar arquivo dentro do Prolog**

```prolog
% Se já estiver no Prolog
?- consult('arvore_stark.pl').
% true

% Agora faça suas consultas
?- pai(eddard, X).
```

---

### **Passo 5: Exemplos de Uso no Terminal**

```powershell
# Abrir Prolog interativo
swipl

# No prompt Prolog (|?- )
[arvore_stark].           % Carrega o arquivo

?- pai(eddard, X).        % Consulta
X = robb ;                % Pressione ; para próximo
X = sansa ;
X = arya ;
...

?- irmao(robb, sansa).    % Verifica
true

?- halt.                  % Sair do Prolog
```

---

### **Passo 6: Adicionar Atalhos Úteis**

No VS Code, adicione atalhos customizados em **Keyboard Shortcuts** (Ctrl+K Ctrl+S):

```json
{
  "key": "ctrl+alt+r",
  "command": "workbench.action.terminal.sendSequence",
  "args": { "text": "swipl arvore_stark.pl\n" },
  "when": "resourceExtname == .pl"
}
```

---

## 🎓 Exercícios Práticos

Tente modificar o código e fazer novas consultas:

1. **Adicione novos familiares** à base de dados
2. **Crie uma regra para "neto"**: X é neto de Y
3. **Crie uma regra para "avô"**: já existe! Estude como funciona
4. **Consulte primos**: descubra os primos de alguém
5. **Liste todos os Starks**: use `casa_stark(X)`

---

## 📖 Recursos Adicionais

- **SWI-Prolog Docs:** https://www.swi-prolog.org/
- **Tutorial Online:** https://www.swi-prolog.org/pldoc/doc_for?object=tutorial/index
- **Try Prolog (Online):** https://www.swi-prolog.org/prolog/gpl/swish/

---

## 📝 Resumo dos Conceitos

| Conceito                    | Exemplo                                                    | Significado                                          |
| --------------------------- | ---------------------------------------------------------- | ---------------------------------------------------- |
| **Fato**                    | `pai(eddard, robb).`                                       | Eddard é pai de Robb                                 |
| **Átomo**                   | `eddard`, `robb`, `true`, `false`                          | Identificador ou valor fixo (começa com minúscula)   |
| **Variável**                | `X`, `Y`, `_`                                              | Incógnitas a serem resolvidas (começa com maiúscula) |
| **Regra**                   | `progenitor(X,Y) :- pai(X,Y); mae(X,Y).`                   | Definição de progenitor                              |
| **Unificação**              | `pai(eddard, X) = pai(eddard, robb)`                       | X = robb                                             |
| **Backtracking**            | Múltiplas respostas com `;`                                | Encontra todas as soluções                           |
| **Recursão**                | `stark_de_sangue(X) :- pai(Pai, X), stark_de_sangue(Pai).` | Descende recursivamente                              |
| **Predicados como Funções** | `diferenca_idade(eddard, robb, D)`                         | Calcula ou verifica relações com saída               |

---

**Prolog em 3 passos:**

1. 📌 **Defina fatos** (verdades básicas)
2. 📋 **Escreva regras** (relacionamentos lógicos)
3. ❓ **Faça consultas** (procure respostas)

Bom aprendizado! 🎉
