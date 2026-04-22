# CREATE THE DATABASE 

create database FactoryManagement ;

# DATABASE USE   

use FactoryManagement ;

# CREATE TABLE machines  

 
create table machines( 
machine_no int primary key ,
machine_name varchar(255) not null,
machine_type varchar(255) not null,
machine_cost DECIMAL(10,4) not null,
manufacture_date DATE ) ; 

# DESCRIBING THE TABLE STRUCTURE  

desc machines ;

# CREATE THE TABLE parts  
 
create table parts(
part_no INT PRIMARY KEY, 
machine_no INT, 
part_name VARCHAR(255), 
part_cost DECIMAL(10,3),
part_desc varchar(255),
FOREIGN KEY (machine_no) REFERENCES machines(machine_no)
) ; 

 # DESCRIBING THE TABLE STRUCTURE  
 
 desc parts ; 
 
 
 # INSERTING RECORDS IN MACHINES TABLE ; 
 
 
insert into machines(machine_no,machine_name, machine_type, 
machine_cost, manufacture_date) 
values (101, 'Lathe', 'CNC', 15000, '2022-10-02') ;

insert into machines(machine_no,  machine_name, machine_type, 
machine_cost, manufacture_date) 
values (102, 'Drill press' , 'Manual', 5000, '2022-12-12') ;  

insert into machines(machine_no, machine_name, machine_type, 
machine_cost, manufacture_date) 
values (103, 'Milling Machine', 'CNC', 25000, '2023-06-10'); 

insert into machines(machine_no, machine_name, machine_type, 
machine_cost, manufacture_date)  
values (104, 'Grinder', 'Manual', 4000, '2023-07-10') ;

insert into machines(machine_no, machine_name, machine_type,
machine_cost, manufacture_date)
values(105, '3D printer', 'Additive', 12000, '2023-08-10') ;

insert into machines(machine_no, machine_name, machine_type,
machine_cost, manufacture_date) 
values (106, 'Laser Cutter','CNC', 30000, '2023-09-12') ; 

insert into machines(machine_no, machine_name, machine_type, 
machine_cost, manufacture_date) 
values(107, 'Injection Molder', 'Automatic', 45000, '2024-01-03') ; 

insert into machines(machine_no, machine_name, machine_type,
machine_cost, manufacture_date) 
values (108, 'Bandasw', 'Manual', 7000, '2024-05-10') ; 

insert into machines(machine_no, machine_name, machine_type,
machine_cost, manufacture_date) 
values (109, 'Hydraulic Press', 'Automatic', 35000, '2024-07-12') ;

insert into machines(machine_no, machine_name, machine_type,
machine_cost, manufacture_date)
values (110, 'Waterject Cutter','CNC', 4000, '2024-12-12') ;


# DISPLAYING THE MACHINE TABLE RECORDS ;

select * from machines ;
 
 #INSERTING RECORDS IN PARTS TABLE ; 

 
 insert into parts(part_no,  machine_no,
 part_name, part_cost,  part_desc)
 values(201, 101,'Tool Holder', 100, 'Holds the cutting tool') ; 
 
 insert into parts(part_no, machine_no, part_name,
 part_cost, part_desc)  
 values (203, 102, 'Drill Bit',50,'Used for drilling holes in  materials') ;  
 
 insert into parts(part_no, machine_no, part_name,
 part_cost, part_desc)
 values(205, 103, 'End Mill', 150, 'Used for cutting, shaping,and milling materials') ; 
 
 insert into parts(part_no, machine_no, part_name, 
 part_cost, part_desc)
 values(202, 104,'Grinding Wheel', 75, 'Used to grind materials') ; 
 
 insert into parts(part_no, machine_no, part_name, 
 part_cost, part_desc)
 values(206, 105, 'Filament', 20, 'Material used for 3D printing') ;
 
 insert into parts(part_no ,machine_no, part_name, 
 part_cost, part_desc)
 values (208, 106, 'Laser Head', 300,'Directs the laser beam for cutting materials ') ;
 
 insert into parts(part_no, machine_no, part_name, 
 part_cost, part_desc) 
 values(209, 107,'Molding Plate', 200, 'Used for molding parts') ;
 
 insert into parts(part_no, machine_no, part_name, 
 part_cost, part_desc) 
 values(207 ,108, 'Saw Blade', 60, 'Used for cutting materials') ;
 
 insert into parts(part_no, machine_no, part_name, 
 part_cost, part_desc) 
 values(210 ,109,'Press Plate', 250, 'Used for pressing materials  ') ; 
 
 insert into parts(part_no, machine_no, part_name, 
 part_cost, part_desc) 
 values(204, 110, 'Water Jet Nozzle', 120, 'Directs the high-pressure water jet ') ;
 
 
# DISPLAYING THE PARTS TABLE RECORDS ;


select * from parts ;


#1.incrase the cost of machine by 

-- I AM USING IT HERE SQL_SAFE_UPDATES MODE


SET SQL_SAFE_UPDATES = 0 ;


-- I AM USING  IT HERE UPDATE COMMAND 



update machines set machine_cost = machine_cost * 1.05 ; 


-- DISPLAYING THE MACHINE_NO, MACHINE_NAME, MACHINE_COST 

select machine_no, machine_name, machine_cost 
FROM machines ;


# 2.delete all machine having particular wheel


-- 1 step Drop the current foreign key constraint


alter table parts drop foreign key parts_ibfk_1;


-- 2 Re-create the foreign key with ON DELETE CASCADE


alter table  parts 
add constraint  parts_ibfk_1  foreign key (machine_no) 
references machines(machine_no)  on delete CASCADE;

-- I AM USING IT HERE DELETE COMMAND 


# 2.DELETE ALL MACHINE HAVING PARTICULAR WHEEL 


delete from machines 
where  machine_no IN
        (select distinct machine_no from  parts where  part_name = 'Tool Holder'); 
        
        


select *  from machines ; 



            
            
#3.list all the machine whose cost greater than 1 lakhs. 

select * from machines WHERE machine_cost > 25000;  


