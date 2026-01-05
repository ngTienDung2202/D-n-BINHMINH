CREATE DATABASE BINHMINH
GO
USE BINHMINH
GO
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
	numberPhone int unique,
	address nvarchar(50),
	status nvarchar(50) check(status in('active','suspended')) default 'active',
	accumulated_Balance decimal(5,3) default 0.000,
	createAt datetime default Getdate(),
	updateAt datetime default Getdate(),
	admin_id int,
	foreign key (admin_id) references admins(admin_id),
	);
CREATE table stores(
	store_id int primary key,
	store_name nvarchar(50),
	email nvarchar(50) unique,
	numberPhone int unique,
	address nvarchar(50),
	status nvarchar(50) check(status in('active','suspended')) default 'active',
	accumulated_Balance decimal(5,3) default 0.000,
	createAt datetime default getdate(),
	updateAt datetime default getdate(),
	agent_id int,
	foreign key (agent_id)references agents (agent_id)
	);

CREATE TABLE draws (
    draw_id nvarchar(20) PRIMARY KEY,
    draw_name NVARCHAR(100) NOT NULL,
    draw_date DATE NOT NULL,
    status NVARCHAR(20) CHECK (status IN ( 'OPEN', 'CLOSED', 'COMPLETED')) DEFAULT 'OPEN',
    created_at DATETIME DEFAULT GETDATE()
);

CREATE TABLE prizes (
    prize_id INT PRIMARY KEY IDENTITY(1,1),
    prize_name NVARCHAR(100) NOT NULL,
    prize_value DECIMAL(15,3),
    prize_quantity INT NOT NULL,
    created_at DATETIME DEFAULT GETDATE()
);

CREATE TABLE notifications(
    notification_ID BIGINT PRIMARY KEY IDENTITY(1,1),
    title NVARCHAR(255) NOT NULL,
    content NVARCHAR(MAX),
    notification_type NVARCHAR(20) CHECK (notification_type IN ('SYSTEM','INVOICE','WINNING')) DEFAULT 'SYSTEM',
    created_at DATETIME DEFAULT GETDATE()
);

CREATE TABLE notification_recipients (
    ID BIGINT PRIMARY KEY IDENTITY(1,1),
    notification_ID BIGINT,
    recipient_type NVARCHAR(20) CHECK (recipient_type IN ('Admin','Agent','Store')) NOT NULL,
    recipient_id INT NOT NULL,
    is_read BIT DEFAULT 0,
    read_at DATETIME NULL,
    created_at DATETIME DEFAULT GETDATE(),
    FOREIGN KEY (notification_ID) REFERENCES notifications(notification_ID)
);

CREATE TABLE invoices_admin_agent(
    invoice_code NVARCHAR(20) PRIMARY KEY,
    total_amount DECIMAL(15,3) NOT NULL,
    created_at DATETIME DEFAULT GETDATE(),
);
CREATE TABLE invoices_agent_store(
    invoice_code NVARCHAR(20) PRIMARY KEY,
    total_amount DECIMAL(15,3) NOT NULL,
    created_at DATETIME DEFAULT GETDATE(),
);

CREATE TABLE tickets (
    ticket_id NVARCHAR(50) PRIMARY KEY,
    invoice_code_admin NVARCHAR(20),
    invoice_code_agent NVARCHAR(20),
    draw_id nvarchar(20),
	agent_id int,
    store_id INT,
    status NVARCHAR(20) CHECK (status IN ('ACTIVE', 'WINNER', 'CLAIMED', 'EXPIRED')) DEFAULT 'ACTIVE',
    created_at DATETIME DEFAULT GETDATE(),
	expiration_at DATE,
    FOREIGN KEY (invoice_code_admin) REFERENCES invoices_admin_agent(invoice_code),
    FOREIGN KEY (invoice_code_agent) REFERENCES invoices_agent_store(invoice_code),
    FOREIGN KEY (draw_id) REFERENCES draws(draw_id),
    FOREIGN KEY (agent_id) REFERENCES agents(agent_id),
    FOREIGN KEY (store_id) REFERENCES stores(store_id)
);

CREATE TABLE draw_results (
    result_id BIGINT PRIMARY KEY IDENTITY(1,1),
    draw_id nvarchar(20) not null,
    prize_id INT NOT NULL,
    ticket_id NVARCHAR(50) NOT NULL,
    created_at DATETIME DEFAULT GETDATE(),
    FOREIGN KEY (draw_id) REFERENCES draws(draw_id),
    FOREIGN KEY (prize_id) REFERENCES prizes(prize_id),
    FOREIGN KEY (ticket_id) REFERENCES tickets(ticket_id)
);

INSERT INTO admins (username, password_hash) VALUES
('admin01', 'hashed_password_1');

