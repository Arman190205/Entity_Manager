package com.arman.entity_manager.repository;

import com.arman.entity_manager.entity.Book;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.stereotype.Repository;
import java.util.List;
import java.util.Map;

@Repository
public interface BookRepository extends JpaRepository<Book,Long>{
    @Query("SELECT new map(b.title as bookTitle, b.genre as genre , a.name as authorName) FROM Book b JOIN b.author a")
    List<Map<String,Object>> getAuthorDetails();
}
