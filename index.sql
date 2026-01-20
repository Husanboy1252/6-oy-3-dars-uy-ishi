
create table "Customers"(
    id  serial primary key,
    name varchar not null,
    phone int not null
);

insert into "Customers"(name, phone) values ('husanboy', 881314555), ('hasanboy', 881314555),('bekzod ', 881314556),('ali', 991314555),('jamshid',951314555);

-- DROP TABLE IF EXISTS "products";
 create table "products"(
    id  serial primary key,
    name_id int not null,
    title varchar not null,
    price int not null,
    constraint fk_name_id foreign key(name_id) references "Customers"(id)
);

insert into "products"(title, price, name_id ) values ('olma',1200, 1), ('banan', 25000,2),('behi ', 5500,3),('gilos', 4500,4),('anor',1500,5);


-- DROP TABLE IF EXISTS "orders";
create table "orders"(
    id serial primary key,
    quantity int not null,
    name_id int not null,
    product_id int not null,
     constraint fk_product_id foreign key(product_id) references products(id),
      constraint fk_name_id foreign key(name_id) references "Customers"(id)
);


insert into "orders"(quantity,product_id,name_id) values (12, 1, 1),(5, 2, 2),(6, 3, 3),(15, 4, 4),(14, 5, 5);

SELECT * FROM orders o JOIN products p ON o.product_id = p.id;



SELECT     c.name mijoz,
    p.title mahsulot,
    o.quantity,
    p.price,
    (o.quantity * p.price) umumiy_qiymat
FROM
    "Customers" c
LEFT JOIN
    "orders" o ON c.id = o.name_id
LEFT JOIN
    "products" p ON o.product_id = p.id;


---------------------------------------------------------------------------------
----------------------------2-masala
DROP TABLE IF EXISTS students;
create table students(
    id  serial primary key,
    name varchar(45) not null
);
insert into students(name) values ('Jamol'), ('Jamshid'), ('Usmon'), ('ali'), ('Qodirjon'), ('Qudrat');




DROP TABLE IF EXISTS courses;
create table courses(
    id  serial primary key,
    title varchar(25) not null
);

insert into courses(title) values ('kiber xafsizlik'), ('node.js'),('dizayn_grafka'),('SMM');



----------------
DROP TABLE IF EXISTS Enrollments;
create table Enrollments(
    id serial primary key,
    student_id int not null,
    course_id int not null,
     constraint fk_student_id foreign key(student_id) references students(id),
      constraint fk_course_id foreign key(course_id) references courses(id)
);


insert into Enrollments( course_id, student_id) values (2, 4), (4,1),(3, 4),(2, 2), (4,2),(3, 2),(3, 5), (4,5),(1, 6);


SELECT * from Enrollments; 

select students.name, courses.title as shablon_as
from  Enrollments
join students on  Enrollments.student_id = students.id
join courses on Enrollments.course_id = courses.id;