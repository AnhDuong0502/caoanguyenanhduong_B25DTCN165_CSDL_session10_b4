create database pharmacy_mn;
use pharmacy_mn;
create table pharmacy_inventory (
    id int primary key auto_increment,
    drug_name varchar(255),
    batch_number varchar(100),
    expiry_date date,
    quantity int
);

insert into pharmacy_inventory (drug_name, batch_number, expiry_date, quantity) values
('paracetamol', 'b001', '2026-01-10', 500),
('paracetamol', 'b002', '2025-12-01', 300),
('amoxicillin', 'a101', '2025-11-15', 200),
('amoxicillin', 'a102', '2026-03-20', 400),
('ibuprofen', 'i201', '2025-10-05', 150),
('ibuprofen', 'i202', '2026-02-28', 350),
('cefixime', 'c301', '2025-09-30', 180),
('cefixime', 'c302', '2026-04-12', 220),
('metformin', 'm401', '2026-06-18', 600),
('metformin', 'm402', '2025-08-25', 250);

create index idx_drug_name on pharmacy_inventory(drug_name);
create index idx_expiry_date on pharmacy_inventory(expiry_date);

create index idx_drug_expiry on pharmacy_inventory(drug_name, expiry_date);

explain select * from pharmacy_inventory
where drug_name = 'paracetamol'
and expiry_date = '2026-01-10';

explain select * from pharmacy_inventory
where drug_name like '%para%';

select * from pharmacy_inventory
where drug_name = 'paracetamol'
and expiry_date <= '2026-01-10'
order by expiry_date;