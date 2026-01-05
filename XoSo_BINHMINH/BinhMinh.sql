CREATE DATABASE BINHMINH
USE BINHMINH
DROP DATABASE BINHMINH
CREATE TABLE admins(
	admin_id INT PRIMARY KEY IDENTITY(1,1),
	username VARCHAR(50) UNIQUE NOT NULL,
	password_hash VARCHAR(50) NOT NULL,
	);
CREATE TABLE agents(
	agent_id int primary key,
	agent_name nvarchar(50),
	email nvarchar(50) unique,
	numberPhone int,
	address nvarchar(50),
	status nvarchar(50) check(status in('avtive','suspended')) default 'active',
	accumulated_Balance int,
	createAt datetime default Getdate(),
	updateAt datetime default Getdate(),
	
	);