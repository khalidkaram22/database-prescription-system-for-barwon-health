create database prescription;
go

use prescription;
go


create table doctor(
doctor_id int primary key,
name varchar(50) ,
phone varchar(20) ,
email varchar(30) ,
specialty varchar(50) ,
experience int

);

create table patient(

ur_number int primary key,
name varchar(50) ,
adress varchar (50) ,
phone varchar(20) ,
email varchar (50) ,
age int ,
medicare_card_num varchar(50) ,
doctor_id int ,

foreign key (doctor_id) references doctor (doctor_id) 

);


create table pharmacy_company (
name varchar(50) primary key ,
adress varchar (50) ,
phone varchar(20) 
);

create table drugs (
drug_id int primary key ,
name varchar(50),
strength varchar(50),
pc_name varchar(50) ,

foreign key (pc_name) references pharmacy_company (name) 
ON DELETE CASCADE

);


create table prescription(
prescription_date date ,
quantity int,
doctor_id int,
ur_number int ,
drug_id int ,

constraint pk_prescription
primary key (
    doctor_id,
    ur_number,
    drug_id,
    prescription_date
),

foreign key (doctor_id) references doctor (doctor_id) ,
foreign key (ur_number) references patient (ur_number) ,
foreign key (drug_id) references drugs (drug_id) 

);