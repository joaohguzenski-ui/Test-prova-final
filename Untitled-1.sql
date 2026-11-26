
create table jogadores (
    id SERIAL primary key,
    nickname VARCHAR(40) not null ,
    email VARCHAR(120) not null unique,
    senha VARCHAR(100) not null,
    status VARCHAR(15) not null default 'ativo',
    constraint chk_jogadores_status
        CHECK (status IN ('ativo', 'inativo', 'banido'))
);
create modalidades (
    id SERIAL primary key,
    nome VARCHAR(60) not null unique,
    descricao VARCHAR(200)
);

create table torneios (
    id SERIAL primary key,
    nome VARCHAR(100) not null unique,
    data_inicio DATE not null,
    data_fim DATE not null,
    status VARCHAR(15) not null default 'inscricoes',
   constraint chk_torneios_datas
        check (data_fim >= data_inicio),
    constraint chk_torneios_status
        check (status in ('inscricoes', 'andamento', 'encerrado', 'cancelado'))
);

create table partidas (
    id SERIAL primary key,
    jogador_responsavel_id int not null ,
    modalidade_id INT not null,
    torneio_id in not null,
    titulo_confronto VARCHAR(120) not null,
    data_agendada TIMESTAMP not null,
    data_criacao TIMESTAMP not null default current timestamp,
    status varchar(20) not null default 'agendada',

   constraint fk_partidas_jogador
        foreign key (jogador_responsavel_id)
        references jogadores(id)
        on update cascade
        on delete cascade,

    constraint fk_partidas_modalidade
        foreign key (modalidade_id)
        references modalidades(id)
        on update cascade
        on delete restrict,

    constraint fk_partidas_torneio
        foreign key (torneio_id)
        references torneios(id)
        on update cascade
        on delete restrict

    constraint chk_partidas_status
        check (status IN ('agendada', 'em_andamento', 'concluida', 'cancelada'))
);

create table historico_partidas (
    id SERIAL primary key,
    partida_id INT not null,
    observacao VARCHAR(250) no null,
    data_alteracao TIMESTAMP not null default current_timestamp,

    constraint fk_historico_partida
        foreign key (partida_id)
        references partidas(id)
        on update cascade
        on delete cascade
);

insert into jogadores (nickname, email, senha, status) values
('PixelMaster', 'pixelmaster@email.com', 'senha123', 'ativo'),
('NinjaGamer', 'ninjagamer@email.com', 'senha456', 'ativo'),
('ShadowX', 'shadowx@email.com', 'senha789', 'inativo'),
('ProPlayer', 'proplayer@email.com', 'senha000', 'banido');








