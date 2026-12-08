create database if not exists destiny;

use destiny;

create table if not exists usuario (
    id_usuario bigint primary key auto_increment,
    ativo bit(1),
    criado_em datetime(6),
    data_nascimento date,
    email varchar(150),
    senha varchar(100)
);

create table if not exists hobby (
    id_hobby bigint primary key auto_increment,
    categoria varchar(100),
    descricao varchar(500),
    nome varchar(150)
);

create table if not exists perfil (
    id_perfil bigint primary key auto_increment,
    altura_cm int,
    bio varchar(500),
    criado_em datetime(6),
    escolaridade varchar(100),
    estado_profissional varchar(100),
    fotos varchar(255),
    genero enum('homem', 'mulher', 'nao_binario'),
    id_hobbies bigint,
    id_usuario bigint,
    identidade_genero varchar(100),
    cidade varchar(255),
    estado varchar(255),
    latitude double,
    longitude double,
    mostrar_identidade_genero bit(1),
    mostrar_orientacao bit(1),
    nome varchar(150),
    orientacao_sexual varchar(100),
    signo varchar(100),
    tipo_relacionamento varchar(100),

    foreign key (id_usuario) references usuario(id_usuario),
    foreign key (id_hobbies) references hobby(id_hobby)
);

create table if not exists denuncia (
    id_denuncia bigint primary key auto_increment,
    criado_em datetime(6),
    descricao varchar(500),
    id_denunciado bigint not null,
    id_denunciante bigint not null,
    motivo enum(
        'assedio',
        'conteudo_improprio',
        'menor_de_idade',
        'outro',
        'perfil_falso',
        'spam'
    ),
    status enum(
        'em_analise',
        'improcedente',
        'pendente',
        'procedente'
    ),

    foreign key (id_denunciado) references usuario(id_usuario),
    foreign key (id_denunciante) references usuario(id_usuario)
);

create table if not exists bloqueio (
    id_bloqueio bigint primary key auto_increment,
    criado_em datetime(6),
    id_bloqueado bigint,
    id_bloqueador bigint,

    foreign key (id_bloqueado) references usuario(id_usuario),
    foreign key (id_bloqueador) references usuario(id_usuario)
);

create table if not exists matches (
    id_match bigint primary key auto_increment,
    ativo bit(1),
    criado_em datetime(6),
    id_usuario1 bigint,
    id_usuario2 bigint,

    foreign key (id_usuario1) references usuario(id_usuario),
    foreign key (id_usuario2) references usuario(id_usuario)
);

create table if not exists mensagem (
    id_mensagem bigint primary key auto_increment,
    conteudo varchar(1000),
    enviada_em datetime(6),
    id_match bigint,
    id_remetente bigint,
    visualizada_em datetime(6),

    foreign key (id_match) references matches(id_match),
    foreign key (id_remetente) references usuario(id_usuario)
);

create table if not exists foto (
    id_foto bigint primary key auto_increment,
    criado_em datetime(6),
    url varchar(500),
    id_usuario bigint,

    foreign key (id_usuario) references usuario(id_usuario)
);

create table if not exists preferencia_genero (
    id_preferencia bigint primary key auto_increment,
    genero enum('homem', 'mulher', 'nao_binario')
);

create table if not exists preferencia_busca (
    id_preferencia bigint primary key auto_increment,
    altura_maxima_cm int,
    altura_minima_cm int,
    distancia_maxima_km double,
    escolaridade varchar(100),
    estado_profissional varchar(100),
    id_usuario bigint,
    idade_maxima int,
    idade_minima int,
    signo varchar(100),
    tipo_relacionamento varchar(100),

    foreign key (id_usuario) references usuario(id_usuario)
);

create table if not exists interacao (
    id_interacao bigint primary key auto_increment,
    criado_em datetime(6),
    id_destino bigint,
    id_origem bigint,
    tipo varchar(50),

    foreign key (id_destino) references usuario(id_usuario),
    foreign key (id_origem) references usuario(id_usuario)
);