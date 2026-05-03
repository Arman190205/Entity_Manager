package com.arman.entity_manager.service;

import com.arman.entity_manager.entity.Book;
import com.arman.entity_manager.repository.BookRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;
import java.util.Map;


@Service
public class BookService {
    @Autowired
    private BookRepository bookRepository;

    public void saveBook(Book book){
        bookRepository.save(book);
    }

    public List<Book> getAllBooks(){
        return bookRepository.findAll();
    }

    public Book getBookById(Long id){
        return bookRepository.findById(id).orElse(null);
    }

    public List<Map<String,Object>> getBooksWithAuthorDetails(){
        return bookRepository.getAuthorDetails();
    }
}
