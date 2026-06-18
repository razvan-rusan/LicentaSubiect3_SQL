--use pregatire_licenta;
--go;

--drop schema if exists pregatire_cu_david;
create schema pregatire_cu_david;

drop table if exists pregatire_cu_david.pescari;
CREATE TABLE pregatire_cu_david.pescari (
                                            id_pescar int not null primary key identity,
                                            nume nvarchar(30),
                                            prenume nvarchar(30)
)

--drop table if exists pregatire_cu_david.specii_pesti;
CREATE TABLE pregatire_cu_david.specii_pesti (
                                                 id_specie int not null primary key identity,
                                                 denumire nvarchar(30),
                                                 descriere nvarchar(30)
)

--drop table if exists pregatire_cu_david.capturi;
create table pregatire_cu_david.capturi
(
    id_pescar      int not null foreign key references pregatire_cu_david.pescari,
    id_specie      int not null foreign key references pregatire_cu_david.specii_pesti,
    greutate_peste int not null,
    lungime_peste  int not null,
    --constraint capturi_pk primary key (id_pescar, id_specie)
)