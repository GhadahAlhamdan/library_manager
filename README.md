[![Review Assignment Due Date](https://classroom.github.com/assets/deadline-readme-button-22041afd0340ce965d47ae6ef1cefeee28c7c493a6346c4f15d667ab976d596c.svg)](https://classroom.github.com/a/UphXOHXN)
# **🧑‍💻 Dart Assignment: Library Manager with Models**

# **🎯 Objective**

* Create a console-based Dart application to manage library items.  
* Define models for books and magazines.  
* Use asynchronous programming with `async/await` and `Futures`.  
* Collect and process user input dynamically.  
  ---

  ### **📝 General Structure**

1. **Model Classes:**  
   * **Base Class (LibraryItem):** Contains common properties like title and year.  
   * **Book:** Inherits from the base class, adds an author property.  
   * **Magazine:** Inherits from the base class, adds an issue number property.  
2. **Asynchronous User Input:**  
   * Wrap input handling (`stdin.readLineSync()`) inside asynchronous functions to simulate async behavior.  
   * Ask the user how many items they want to enter.  
   * For each item:  
     * Prompt for the type (book or magazine).  
     * Collect necessary details (title, year, plus author or issue number).  
3. **Data Storage:**  
   * Maintain one list for books.  
   * Maintain another list for magazines.  
   * Store objects into the correct list depending on the type.  
4. **Display Results:**  
   * After input is complete, display all stored books and magazines.  
   * Ensure each item shows its specific details (e.g., author for books, issue number for magazines).  
5. **Async Programming Concepts:**  
   * Use `Future` functions to handle input operations.  
   * Apply `async/await` when reading and processing user entries.  
   * Ensure flow is non-blocking and handles invalid input gracefully.

   

✅ Expected Output Example:

<img width="596" height="507" alt="Screenshot 1447-03-17 at 8 40 07 PM" src="https://github.com/user-attachments/assets/7cfd6d6e-4b44-434a-9572-97830d957d0c" />
