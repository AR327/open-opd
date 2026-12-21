CREATE TABLE Users (
  phone_number varchar(11) primary key
  , first_name varchar(50) not null
  , last_name varchar(50) not null
  , nid varchar(20) not null unique
  , age int
  , gender varchar(10) not null check (gender IN('male', 'female', 'other'))
  , passcode varchar(50) not null check (LEN(passcode) > 6)
  , joining_date date default (getdate())
  , user_type varchar(20) not null check (user_type IN('receptionist', 'doctor', 'manager'))
  , user_key int not null
);

create unique index idx_phone
on Users(phone_number);

ALTER TABLE Users
ADD CONSTRAINT uq_user UNIQUE(user_type, user_key)
INSERT INTO
  Users
VALUES
  (
    '01700000000'
    , 'Demo'
    , 'Manager'
    , '0000000000'
    , 30
    , 'male'
    , 'demo1234'
    , GETDATE()
    , 'manager'
    , 1
  ) create table Manager (
    m_id int primary key identity(1, 1)
    , designation varchar(50)
  )