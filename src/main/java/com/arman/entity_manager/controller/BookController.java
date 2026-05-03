package com.arman.entity_manager.controller;

import com.arman.entity_manager.entity.Book;
import com.arman.entity_manager.service.AuthorService;
import com.arman.entity_manager.service.BookService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

@Controller
public class BookController {
    @Autowired
    private BookService bookService;

    @Autowired
    private AuthorService authorService;

    @GetMapping("/")
    public String viewHomePage(Model model){
        model.addAttribute("booksList" , bookService.getBooksWithAuthorDetails());;
        return "list-books";
    }

    @GetMapping("/add")
    public String showNewBookForm(Model model) {
        model.addAttribute("book", new Book());
        // We need the authors list to populate a dropdown menu in the form
        model.addAttribute("authors", authorService.getAllAuthors());
        return "add-book"; // Matches add-book.jsp
    }

    // CREATE (Save Data): Handle the form submission
    @PostMapping("/save")
    public String saveBook(@ModelAttribute("book") Book book, Model model) {
        try {
            bookService.saveBook(book);
            return "redirect:/"; // Go back to home page after saving
        } catch (Exception e) {
            // Fulfills the "Handle exceptions" requirement
            model.addAttribute("error", "An integrity violation occurred while saving the book.");
            model.addAttribute("authors", authorService.getAllAuthors());
            return "add-book";
        }
    }

    // UPDATE (Show Form): Display the update form with existing data
    @GetMapping("/edit/{id}")
    public String showUpdateForm(@PathVariable("id") Long id, Model model) {
        model.addAttribute("book", bookService.getBookById(id));
        model.addAttribute("authors", authorService.getAllAuthors());
        return "update-book"; // Matches update-book.jsp
    }

    // UPDATE (Save Data): Save the modified book
    @PostMapping("/update/{id}")
    public String updateBook(@PathVariable("id") Long id, @ModelAttribute("book") Book book) {
        book.setId(id); // Ensure we are updating the existing ID, not creating a new one
        bookService.saveBook(book);
        return "redirect:/";
    }
}
