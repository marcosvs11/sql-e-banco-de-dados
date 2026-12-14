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

As chaves estrangeiras permitem percorrer a cadeia de uma lua até sua
galáxia. Por exemplo, a consulta abaixo combina quatro tabelas e retorna
as luas com seus respectivos planetas, estrelas e galáxias.

```sql
SELECT
    m.name AS lua,
    p.name AS planeta,
    s.name AS estrela,
    g.name AS galaxia
FROM public.moon AS m
JOIN public.planet AS p ON p.planet_id = m.planet_id
JOIN public.star AS s ON s.star_id = p.star_id
JOIN public.galaxy AS g ON g.galaxy_id = s.galaxy_id
ORDER BY g.name, s.name, p.name, m.name;
```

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

## Referência

- [Build a Celestial Bodies Database — freeCodeCamp](https://github.com/freeCodeCamp/learn-celestial-bodies-database)   