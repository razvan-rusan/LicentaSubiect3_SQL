-- top in functie de cantitatea de peste prinsa ✅
select nume, prenume, count(capturi.id_specie) as nr_prinsi from pregatire_cu_david.capturi
inner join pregatire_cu_david.pescari on capturi.id_pescar = pescari.id_pescar
inner join pregatire_cu_david.specii_pesti on capturi.id_specie = specii_pesti.id_specie
group by nume, prenume
order by nr_prinsi desc

-- top 3 pescari in functie de cate specii diferite de pesti au prins ✅
select top 3 pescari.nume, count(distinct capturi.id_specie) as nr_specii_prinse from pregatire_cu_david.pescari
join pregatire_cu_david.capturi on pescari.id_pescar = pregatire_cu_david.capturi.id_pescar
group by pescari.nume
order by count(capturi.id_specie) DESC

-- primii 3 dupa cel mai greu peste

-- razvan: ❌
select top 3 nume, prenume, sum(greutate_peste) as greutate from pregatire_cu_david.capturi
inner join pregatire_cu_david.pescari
on capturi.id_pescar = pescari.id_pescar
inner join pregatire_cu_david.specii_pesti
on capturi.id_specie = specii_pesti.id_specie
group by nume, prenume
order by sum(capturi.greutate_peste) desc

-- david: ✅
select top 3 pescari.nume, max(greutate_peste) as greutate from pregatire_cu_david.pescari
join pregatire_cu_david.capturi c on pescari.id_pescar = c.id_pescar
group by pescari.nume
order by max(greutate_peste) desc

select top 3 pescari.nume, max(lungime_peste) as lungime from pregatire_cu_david.pescari
                                                                    join pregatire_cu_david.capturi c on pescari.id_pescar = c.id_pescar
group by pescari.nume
order by max(lungime_peste) desc

-- pescarii care n-au prins niciun peste

-- razvan ✅
select nume, prenume from pregatire_cu_david.pescari left join
pregatire_cu_david.capturi on pescari.id_pescar = capturi.id_pescar
where capturi.id_pescar is null

-- david ✅
select nume from pregatire_cu_david.pescari left join
pregatire_cu_david.capturi on pescari.id_pescar = capturi.id_pescar
group by pescari.nume
having count(pregatire_cu_david.capturi.id_pescar) = 0

-- specia de peste din care s-a prins cel mai mare nr de exemplare

-- razvan: ❌
select top 1 count(capturi.id_specie) as nr, capturi.id_specie, denumire
from pregatire_cu_david.capturi
inner join pregatire_cu_david.specii_pesti
on capturi.id_specie = specii_pesti.id_specie
group by capturi.id_specie, specii_pesti.denumire

-- david: ✅
select top 1 pregatire_cu_david.specii_pesti.denumire, count(capturi.id_specie) from pregatire_cu_david.specii_pesti
join pregatire_cu_david.capturi
on specii_pesti.id_specie = capturi.id_specie
group by denumire
order by count(capturi.id_specie) desc

-- specia de peste din care s-a prins cea mai mare cantitate

-- razvan si david: ✅
select top 1 pregatire_cu_david.specii_pesti.denumire, sum(greutate_peste) from pregatire_cu_david.specii_pesti
 join pregatire_cu_david.capturi
on specii_pesti.id_specie = capturi.id_specie
group by denumire
order by sum(greutate_peste) desc