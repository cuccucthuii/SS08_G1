create table employees (
    emp_id serial primary key,
    emp_name varchar(100),
    job_level int,
    salary numeric
);

INSERT INTO employees (emp_name, job_level, salary)
VALUES
    ('Nguyen Van A', 1, 800),
    ('Tran Thi B', 2, 1200),
    ('Le Van C', 3, 1800),
    ('Pham Thi D', 2, 2500),
    ('Hoang Van E', 1, 3200);

create or replace procedure adjust_salary (
    p_emp_id INT,
    OUT p_new_salary NUMERIC
) language plpgsql
AS $$
DECLARE
    d_job_level INT;
    d_salary NUMERIC;
BEGIN
    select job_level, salary
    into d_job_level, d_salary
    from employees
    where emp_id = p_emp_id;

    IF d_job_level = 1 THEN
        p_new_salary := d_salary * 1.05;
    ELSIF d_job_level = 2 THEN
        p_new_salary := d_salary * 1.10;
    ELSIF d_job_level = 3 THEN
        p_new_salary := d_salary * 1.15;
    ELSE
        p_new_salary := d_salary;
    END IF;

    update employees
    set salary = p_new_salary
    where emp_id = p_emp_id;

    raise notice 'Luong moi cua emp_id % la: %', p_emp_id, p_new_salary;

end;
$$;

call adjust_salary(1,p_new_salary := null);

select *
    from employees;