# Banco de dados de personagens de videogame

Oficina guiada *Build a Database of Video Game Characters*, da trilha Relational Databases da freeCodeCamp.

## O que pratiquei

- Criar e alterar tabelas no PostgreSQL, inserir dados e consultar registros com `JOIN`.
- Usar chaves primárias, chaves estrangeiras e restrições `UNIQUE` para modelar relações.
- Exportar a estrutura e os dados do banco com `pg_dump`.

| Relacionamento | Como aparece no banco |
| --- | --- |
| Um para um | `more_info.character_id` é uma chave estrangeira com `UNIQUE`. Cada personagem pode ter até um registro de informações extras. |
| Um para muitos | `sounds.character_id` liga cada som a um personagem. Um personagem pode ter vários sons. |
| Muitos para muitos | `character_actions` liga personagens a ações. Sua chave primária composta impede repetir o mesmo par. |

## Como restaurar o banco

O arquivo [mario_database.sql](mario_database.sql) contém a estrutura e os dados exportados do PostgreSQL 12.22. Execute os comandos no terminal, a partir desta pasta, com um usuário PostgreSQL que tenha permissão para criar bancos. Use um nome novo para o banco de teste.

```bash
createdb mario_database_estudo
psql -X -v ON_ERROR_STOP=1 -d mario_database_estudo -f mario_database.sql
```

[Oficina original da freeCodeCamp](https://github.com/freeCodeCamp/learn-relational-databases-by-building-a-database-of-video-game-characters)
