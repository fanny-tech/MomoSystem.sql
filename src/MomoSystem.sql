create table users(
                      user_id int primary key,
                      user_name varchar(50) not null,
                      phone_number varchar(60)not null,
                      balance Decimal(12,1) Default 0
);
create table momo_account(
                             account_id int primary key,
                             user_id int References users(user_id),
                             balance Decimal(12,2) Default 0
);
create table momo_transaction(
                                 transaction_id int primary key,
                                 account_id int References momo_account(account_id),
                                 transaction_type varchar(60),
                                 amount Decimal(12,1),
                                 transaction_date TIMESTAMP Default current_TIMESTAMP

);

insert into users values
                      (1,'fanny','0780007759',5000),
                      (2,'eric','0791199693',4000),
                      (3,'yvonne','07923784',2000);


    insert into momo_account values
    (1,1,10000),
    (2,2,20000),
    (3,3,50000);

insert into momo_transaction values
                                 (1,1,'MOMOPAY',40000,'2/5/2026'),
                                 (2,2,'MOMOCASH',20000,'5/6/2025'),
                                 (3,3,'MOMOPAY',10000,'1/1/2021');


select *from momo_transaction where transaction_type='MOMOPAY';

select *from momo_transaction where transaction_type='MOMOCASH';






