create table engenheiro(
    id_eng number(5) constraint
    eng_id_eng_pk primary key,
    nome_eng varchar2(20));

    create table projeto(
        id_proj number(7) constraint
        proj_id_proj_pk primary key,
        nome_proj varchar(20), 
        valor_proj number(11,2),
        id_eng NUMBER(5) REFERENCES engenheiro);

        desc engenheiro; --mostra como ficou a tabela antes de colocarmos os dados nela 
        desc projeto;
--
        alter table engenheiro modify nome_eng varchar2(15); --modificar uma propriedade 
        alter table engenheiro add valor_hora number(9,2); --adicionar uma propriedade 


     --colocando dados nas tabelas de formas diferentes 
    insert into engenheiro values(1, 'jose silva', 80.00);
    insert into engenheiro (id_eng, nome_eng, valor_hora) values(2,'eduardo santos', 67);
    insert into engenheiro (id_eng, nome_eng, valor_hora) values (3, 'carlos rocha', 77);

    insert into projeto values (1000, 'concretagem x', 200000, 1);
    insert into projeto values (1001, 'concretagem y', 280000, 1);
    insert into projeto values (1002, 'concretagem z', 500000, 2);
    insert into projeto values (1004, 'concretagem s', 300000, 2);

--mostrar toda a tabela com os dados 
select *from engenheiro; 
select *from projeto;

select id_eng,nome_eng from ENGENHEIRO; --nome de todos os engenheiros
select id_eng codigo_engenheiro, nome_eng nome_engenheiro from engenheiro; --pedimos o id e o nome, mudando o nome de aparição na coluna 

--diferentes tipos de formas de mostrar tabelas 
select UPPER(nome_eng) nome, id_eng codigo, valor_hora from ENGENHEIRO;
select SUBSTR(nome_eng, 2,6) from ENGENHEIRO;
select id_eng, nome_eng, valor_hora*1.20 from ENGENHEIRO;
select id_eng, nome_eng, power(valor_hora,2) FROM ENGENHEIRO;--elevamos ao quadrado os valores dessa coluna 


select avg(valor_proj) media_valores_projeto from PROJETO;--media dos valores de projeto e mudando o nome de aparição na coluna 

select *from ENGENHEIRO where id_eng=3; --aqui estamos pedidndo somente o engenheiro que tenha o id numero 3
select *from ENGENHEIRO where nome_eng like '%i%'; --todos que tiverem a letra i 
select *from PROJETO where valor_proj>200000 and valor_proj<=600000 --aparecer os valores entre esses parametros
order BY valor_proj;--DETALHE ISSO AQUI É UMA LINHA SO COM O DE CIMA, PARA MOSTRAR DE FORMA ORDENADA 

    SELECT ID_ENG codigo_engenheiro, sum (valor_proj) soma from PROJETO group by id_eng; --soma dos valores do projeto do engenheiro 
    --atenção!!! não apareceu o engenheiro com id 3 aqui porque não tem projetos nele. 
--outra coisa, pra mudar o nome da coluna de exibição, não coloca virgula com o nome original 
    select id_eng, sum(valor_proj) FROM PROJETO group by id_eng having id_eng=1;


--subselct   sub queries                                               esse simbolo é a aparte que fala dos projetos a cima da media  
    select id_proj, nome_proj, valor_proj from projeto where valor_proj > (select avg(valor_proj) from projeto);
--todos projetos que estão acima do valor da media         avg é media de valores da coluna 



--aplicando o join (mesclar duas tabelas)         inner join  aqui só vai mostrar engenheiros que tenham projetos              
select *from ENGENHEIRO INNER JOIN PROJETO ON engenheiro.id_eng=projeto.id_eng;

select *from engenheiro INNER JOIN PROJETO on engenheiro.id_eng=projeto.id_eng 
where engenheiro.id_eng=1; --where é como um filtro, aqui só vai mostrar o eng 1

select *from ENGENHEIRO LEFT join projeto on engenheiro.id_eng=projeto.id_eng; --mostra todos da tabela, no lado esquerdo até os que não tem projetos 

select *from ENGENHEIRO RIGHT join projeto on engenheiro.id_eng=projeto.id_eng; 

select *from ENGENHEIRO full outer join projeto on engenheiro.id_eng=projeto.id_eng;--mostra projetos sem engenheiro e engenheiro sem projeto 

--operadores de conjunto 
select *from projeto where id_eng=1
union    --devolve os engenheiros com id 1 e 2 da tabela projetos 
select *from projeto where id_eng=2;








