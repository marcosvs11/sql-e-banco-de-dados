# Banco de Dados de Corpos Celestes

Projeto prático da certificação **Relational Databases**, da freeCodeCamp.
O banco `universe`, desenvolvido em PostgreSQL, representa galáxias,
estrelas, planetas, luas e cometas.

## O que pratiquei

- Modelar relações de um para muitos com chaves estrangeiras.
- Definir chaves primárias para identificar os registros de cada tabela.
- Aplicar a restrição `UNIQUE` à coluna `name` de cada tabela.
- Exportar a estrutura e os dados do PostgreSQL com `pg_dump`.

## Modelo de dados

| Tabela | O que armazena | Relacionamento |
| --- | --- | --- |
| `galaxy` | Galáxias | Uma galáxia pode estar associada a várias estrelas. |
| `star` | Estrelas | `galaxy_id` referencia `galaxy`. |
| `planet` | Planetas | `star_id` referencia `star`. |
| `moon` | Luas | `planet_id` referencia `planet`. |
| `comet` | Cometas | Tabela independente no modelo atual. |

Este conjunto de dados é didático. Os vínculos e as quantidades representam os registros do exercício.

```mermaid
erDiagram
    galaxy ||--o{ star : contem
    star ||--o{ planet : tem
    planet ||--o{ moon : tem
    comet {
        int comet_id PK
        varchar name UK
    }
```

## Consultas e resultados

[Ver as quatro consultas em SQL](queries.sql)

| Pergunta | Como cheguei ao resultado |
| --- | --- |
| A qual planeta pertence cada lua? | Relacionei `moon.planet_id` com a chave primária de `planet`. |
| Como chegar à estrela? | Usei o planeta como intermediário, pois é ele que guarda `star_id`. |
| Em qual galáxia está cada lua cadastrada? | Acrescentei a galáxia e ordenei por galáxia, estrela, planeta e lua. O terminal retornou **20 linhas**, uma por lua. |
| Quais planetas estão sem luas cadastradas? | Parti de `planet` com `LEFT JOIN` e filtrei por `m.planet_id IS NULL`. Encontrei **6 planetas**. |

### Como uma lua chega à galáxia?

Na terceira consulta, cada linha começa em uma lua. Este é um exemplo de resultado esperado a partir dos registros do [dump](universe.sql).

| lua | planeta | estrela | galaxia |
| --- | --- | --- | --- |
| Moon | Earth | Sun | Milky Way |

A lua Moon aponta para o planeta 3 (Earth). Esse planeta aponta para a estrela 1 (Sun), que pertence à galáxia 1 (Milky Way). Como cada passo procura uma única chave primária e todas as 20 luas têm o caminho completo neste conjunto, a consulta retorna 20 linhas. O `ORDER BY` só muda a ordem de exibição.

### Por que o último filtro funciona?

Cada lua precisa ter um `planet_id`. Quando o planeta não tem lua cadastrada, o `LEFT JOIN` preserva o planeta e preenche as colunas de `moon` com `NULL`. Antes do filtro, espero 26 linhas neste banco — 20 correspondências e 6 planetas sem correspondência.

Na execução, o filtro retornou Mercury, Venus, Proxima b, Proxima c, Kepler-186f e HD 209458 b. Mantive a coluna `lua` na saída para observar os valores nulos.

### Como pratiquei

A consulta de quatro tabelas apareceu primeiro na documentação preparada com apoio de IA. Em exercícios guiados, reconstruí a consulta por etapas no terminal. No desafio dos planetas sem luas, a pista sugeria verificar `moon_id`. Escolhi verificar `m.planet_id` e conferi os seis resultados no PostgreSQL.

## Como restaurar o banco

O arquivo [universe.sql](universe.sql) é o dump original, exportado do
PostgreSQL 12.22. Ele contém as tabelas, os dados e as restrições.

**Use uma instância PostgreSQL de teste.** O script começa excluindo o
banco `universe` e depois o recria. A instância precisa ter o usuário
`freecodecamp` com permissão para criar bancos e disponibilizar a
configuração regional `C.UTF-8` usada pelo dump.

Em uma instância de teste nova, com o usuário já configurado, crie um
banco `universe` vazio para que o `DROP DATABASE` inicial encontre o banco.
Execute os comandos a partir da pasta do projeto:

```bash
createdb -U freecodecamp universe
psql -X -v ON_ERROR_STOP=1 -U freecodecamp -d postgres -f universe.sql
```

Para conferir as tabelas após a importação:

```bash
psql -X -U freecodecamp -d universe -c '\dt public.*'
```

Na mesma pasta, execute as quatro consultas após a restauração:

```bash
psql -X -v ON_ERROR_STOP=1 -U freecodecamp -d universe -f queries.sql
```

## Referência

- [Build a Celestial Bodies Database — freeCodeCamp](https://github.com/freeCodeCamp/learn-celestial-bodies-database)
