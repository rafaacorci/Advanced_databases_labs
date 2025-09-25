/*. what is the maximum and minimum salary   */

SELECT MAX (SAL), MIN (SAL) FROM EMP;

/*  What is the difference between the maximum and the average salary   */

SELECT MAX (SAL) - AVG (SAL) AS result FROM EMP  ;

/* Count the number of employees per grade */
SELECT count(CASE WHEN SAL <= 1200 AND SAL >= 700 THEN 1 END ) AS GRADE1,
count(CASE WHEN SAL > 1200 AND SAL <= 1400 THEN 1 END ) AS GRADE2, 
count(CASE WHEN SAL >1400 AND SAL <= 2000 THEN 1 END ) AS GRADE3,
count(CASE WHEN SAL > 2000 AND SAL <= 3000 THEN 1 END ) AS GRADE4,
count(CASE WHEN SAL > 3000 AND SAL <= 9999 THEN 1 END ) AS GRADE5
FROM EMP;


/*  What is the average salary per department  */
SELECT AVG (employee.SAL), department.DNAME FROM EMP employee 
JOIN DEPT department ON employee.DEPTNO = department.DEPTNO
GROUP BY department.DNAME;

/* Select the department and number of employees,  who have a department count greater than 2*/

SELECT COUNT(employee.EMPNO), department.DNAME FROM EMP employee
JOIN DEPT department ON employee.DEPTNO = department.DEPTNO
HAVING COUNT(*) > 2
GROUP BY department.DNAME;

/* List the employees who have a salary greater than the average salary */

SELECT ENAME FROM EMP
WHERE SAL > (SELECT AVG(SAL) FROM EMP);


