-- USE negozio;
-- SELECT * FROM prodotti;

drop database if exists viaggi_matti;
create database viaggi_matti;
use viaggi_matti;

create table viaggi
(
	id int primary key auto_increment,
    destinazione varchar(50),
    nScali int,
    prezzo double,
    intercontinentale boolean
);

insert into viaggi
(destinazione,nScali,prezzo,intercontinentale)
values
("Palermo",0,46.4,0),
("Pechino",2,894.60,1),
("Lisbona",0,89.34,0),
("New Delhi",1,674.66,1),
("La Paz",2,822.99,1),
("Tallin",1,95.75,0);



drop function if exists costo_totale_viaggi;
delimiter $$
create function costo_totale_viaggi()
returns double
reads sql data
begin
	return (SELECT SUM(prezzo) FROM viaggi);
end $$
delimiter ;

SELECT costo_totale_viaggi() FROM dual;





delimiter $$
create procedure statistica()
begin
	select marca, count(*) num_prodotti, avg(prezzo) prezzo_medio,
			min(prezzo) prezzo_min, max(prezzo) prezzo_max
	from prodotti
	group by marca;
end $$
delimiter ;


call statistica();


select * from prodotti;
drop procedure if exists verifica_prodotto;
delimiter $$
create procedure verifica_prodotto(nome varchar(40), marca varchar(20),
								categoria varchar(20), prezzo double)
begin
	if (nome is null or nome = '') then
    signal sqlstate value '45000'
    set message_text = "nome non valido";
	end if;		 -- fine dell'if
    
	if (marca is null or marca = '') then
    signal sqlstate value '45000'
    set message_text = "marca non valida";
	end if;
    
    if (categoria not in('abbigliamento','alimentari')) then
    signal sqlstate value '45000'
    set message_text = "categoria inesistente";
	end if;
    
    if (prezzo < 0) then
    signal sqlstate value '45000'
    set MYSQL_ERRNO = 1694, message_text = "prezzo errato"; 

    end if;
end $$
delimiter ;

call verifica_prodotto(' ',"ciccio",'alimentari',34.3);

