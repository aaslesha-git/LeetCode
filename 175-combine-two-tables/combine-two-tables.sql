# Write your MySQL query statement below
select Person.firstName,Person.lastName,Address.city,Address.state 
From Person left JOIN Address
on Person.personId=Address.personId;
