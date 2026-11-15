PROLOG DYNAMIC DATABASE - 10 EXAM-STYLE PRACTICE PROGRAMS
==========================================================

এই ZIP-এ লেকচার “Dynamic Database in Prolog” থেকে নেওয়া ধারণার ওপর
ভিত্তি করে ১০টি একটু পরিবর্তিত / পরীক্ষার অনুশীলন প্রোগ্রাম রাখা হয়েছে।
প্রতিটি .pl ফাইলের একদম উপরে ছোট বাংলা/ইংরেজি RUN নির্দেশনা Comment
হিসেবে দেওয়া আছে। কোডের মূল অংশে আলাদা Comment রাখা হয়নি।

A. কী Software লাগবে?
--------------------
SWI-Prolog ব্যবহার করবে: https://www.swi-prolog.org/

B. কীভাবে একটি ফাইল চালাবে?
---------------------------
1. ZIP Extract করো।
2. SWI-Prolog খুলে Console-এ ?- Prompt দেখো।
3. নিচের মতো ফাইল Load করো (ফাইলের নাম/path নিজের মতো ঠিক করবে):

   ?- consult('01_Student_Record_Manager.pl').

   যদি current folder-এ ফাইল না থাকে, সম্পূর্ণ Windows path দাও।
   উদাহরণ:
   ?- consult('F:/4.1/Artificial Intelligence/Prolog_Practice/01_Student_Record_Manager.pl').

4. consult সফল হলে true. দেখাবে।
5. ওই ফাইলের উপরের RUN Comment-এ দেওয়া Start Query চালাও। উদাহরণ:

   ?- start_student_manager.

6. এরপর Menu এলে শুধু 1, 2, 3 ইত্যাদি লিখে Enter দেবে।
   Menu-র প্রশ্নের উত্তর ?- Prompt-এ লিখবে না। Program যখন নাম/ফোন/পরিমাণ
   চাইবে, তখন সেই Input দেবে। Menu Input-এর শেষে Period (.) দেবে না।
7. Exit Option দিলে আবার ?- Prompt-এ ফিরে আসবে।

C. কোন ফাইলের জন্য কোন Start Query?
-----------------------------------
01_Student_Record_Manager.pl       -> start_student_manager.
02_Library_Book_Catalog.pl         -> start_library_catalog.
03_Contact_Book_Manager.pl        -> start_contact_book.
04_Inventory_Stock_Manager.pl     -> start_inventory_manager.
05_Attendance_Register.pl         -> start_attendance_register.
06_Dynamic_Counter_Menu.pl        -> start_counter_menu.
07_Color_Database_Operations.pl   -> start_color_database.
08_Course_Registration_System.pl  -> start_course_registration.
09_Employee_Salary_Database.pl    -> start_employee_salary_database.
10_Task_Status_Manager.pl         -> start_task_status_manager.

D. ১০টি প্রোগ্রামের মূল ধারণা
-----------------------------
01 Student Record: dynamic student_record/2; assertz, search, update,
   retract, retractall, forall.
02 Library Catalog: dynamic library_book/2; add, search, remove, list, clear.
03 Contact Book: dynamic phone_contact/2; add, update, search, delete, list.
04 Inventory: dynamic inventory_item/2; stock বাড়ানো/কমানো, quantity check.
05 Attendance: dynamic attendance_record/1; duplicate mark আটকানো, cancel, check.
06 Counter: dynamic lab_counter/1; increment, decrement, reset.
07 Color Database: dynamic color_fact/2; assertz বনাম asserta এবং retract.
08 Course Registration: dynamic course_registration/2; register/drop/list.
09 Employee Salary: dynamic employee_salary/2; add/update/search/delete.
10 Task Status: dynamic task_status/2; pending থেকে completed update.

E. Input দেওয়ার নিয়ম
--------------------
- নাম, বই, কোর্স, Task: সাধারণ Text লিখবে; যেমন Study AI।
- ফোন নম্বর: Text হিসেবে লিখবে; যেমন 01712345678।
- Marks, Salary, Quantity: পূর্ণসংখ্যা লিখবে; যেমন 85 বা 25000।
- Menu-তে শুধু Option নম্বর লিখবে; যেমন 1, তারপর Enter।
- প্রোগ্রামে Task/Name exact match করে; Capital/Small letter এবং Space
  একদম আগের মতো রাখতে হবে। উদাহরণ: “Study AI” এবং “study ai” এক নয়।

F. Example Run (Student Record)
-------------------------------
?- consult('01_Student_Record_Manager.pl').
true.
?- start_student_manager.
Choose option: 1
Enter student name: Asha
Enter marks: 85
Added Asha with marks 85.
Choose option: 5
Student records:
- Asha: 85
Choose option: 7
Goodbye!

G. গুরুত্বপূর্ণ সতর্কতা
----------------------
- একই সময়ে আলাদা আলাদা প্রোগ্রাম শেখার সময় একটি ফাইল Load করাই সহজ।
- SWI-Prolog Console-এ ?- হলো Query Prompt। এখানে consult(...) বা
  start predicate লিখবে। Menu দেখানোর পরকার Input Program নিজে চাইবে।
- প্রতিটি Program-এর ডেটা সাধারণত বর্তমান Prolog session-এর Dynamic
  Database-এ থাকে; Prolog বন্ধ করলে সাধারণত এই runtime data স্থায়ীভাবে
  ফাইলে save হয় না।
- Counter program start হলে Counter 0 থেকে শুরু হয়। Color Database program
  start হলে sample fact apple-red দিয়ে নতুন করে শুরু হয়।
- এই অনুশীলনগুলো মূল লেকচারের Dynamic Predicate, assertz/1, asserta/1,
  retract/1, retractall/1, forall/2 এবং update pattern ব্যবহার করে বানানো।
