package com.arman.entity_manager;

import com.arman.entity_manager.entity.Book;
import com.arman.entity_manager.repository.BookRepository;
import com.arman.entity_manager.service.BookService;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.extension.ExtendWith;
import org.mockito.InjectMocks;
import org.mockito.Mock;
import org.mockito.junit.jupiter.MockitoExtension;

import java.util.Arrays;
import java.util.List;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.mockito.Mockito.*;

// This annotation makes it a pure unit test (Fast and ignores Tomcat)
@ExtendWith(MockitoExtension.class)
class EntityManagerApplicationTests {

    @Mock
    private BookRepository bookRepository;

    @InjectMocks
    private BookService bookService;

    @Test
    void testGetAllBooks() {
        // Arrange
        Book book1 = new Book();
        book1.setTitle("Test Book 1");
        Book book2 = new Book();
        book2.setTitle("Test Book 2");

        when(bookRepository.findAll()).thenReturn(Arrays.asList(book1, book2));

        // Act
        List<Book> result = bookService.getAllBooks();

        // Assert
        assertEquals(2, result.size());
        assertEquals("Test Book 1", result.get(0).getTitle());
        verify(bookRepository, times(1)).findAll();
    }
}