/* Part 1: Delete tables if they exist */
proc datasets lib=sasora nowarn nolist nodetails;
    delete prod_grocery electronics grocery_update new_grocery;
    run;
quit;

/* Part 2: Create practice tables */
proc sql;
    create table sasora.prod_grocery (ID num, Prod_Line char(20), Prod_Type
        char(20), Quantity num);
    insert into sasora.prod_grocery (ID, Prod_Line, Prod_Type, Quantity)
        values(101, "Grocery", "Bakery & Bread", 10000) values(102,    "Grocery",
        "Beverages", 15000) values(103, "Grocery", "Candy", 12500) values   (104,
        "Grocery", "Dairy", 17500);

    create table sasora.electronics (ID num, Department char(20), Category
        char(20), Quantity num);
    insert into sasora.electronics (ID, Department, Category, Quantity)
        values(201, "Electronics", "TVs", 500) values(202, "Electronics",
        "Computers", 750) values(203, "Electronics", "Smart Home", 1000)
        values(204, "Electronics", "Headphones", 2500);

    create table sasora.grocery_update (ID num, Department char(20),    Prod_Type
        char(20), Quantity num);
    insert into sasora.grocery_update (ID, Department, Prod_Type, Quantity)
        values(101, "G-GROCERY", "Bakery & Bread", 7821) values(102,
        "G-GROCERY", "Beverages", 15000) values(103, "G-GROCERY", "Candy",    9942)
        values(104, "G-GROCERY", "Dairy", 7500);

    create table sasora.new_grocery (ID num, Prod_Line char(20), Prod_Type
        char(20), Quantity num);
    insert into sasora.new_grocery (ID, Prod_Line, Prod_Type, Quantity)
        values(102, "Grocery", "Beverages", 12683) values(110, "Grocery",
        "Food Gifts", .) values(111, "Grocery", "Gluten Free", .) values(112,
        "Grocery", "Meal Kits", .);
quit;

/* Part 3: Print tables */
proc sql;
    title 'PROD_GROCERY (Target Table)';
    select * from sasora.prod_grocery;
    title 'ELECTRONICS (Source Table 1)';
    select * from sasora.electronics;
    title 'GROCERY_UPDATE (Source Table 2)';
    select * from sasora.grocery_update;
    title 'NEW_GROCERY (Source Table 3)';
    select * from sasora.new_grocery;
quit;
title;

proc sql;
create table algebra_H as
select *
     from sashelp.class
     where age between 13 and 14 and length(name) < 7;
create table cross_country as
select *
     from sashelp.class
     where height > 64;
create table art as
select *
     from sashelp.class
     where length(name) < 5 or height < 60;
create table calculus_H as
select *
     from sashelp.class
     where age > 14;
create table zoology as
select *
     from sashelp.class
     where sex = "F" and age between 13 and 15 or sex = "M" and weight    between 95 and 115;
quit;