<?php
// app/controllers/HomeController.php
require_once ROOT_PATH . '/App/core/Database.php';
require_once ROOT_PATH . '/App/models/Book.php';
require_once ROOT_PATH . '/App/models/Genre.php';
require_once ROOT_PATH . '/App/models/Author.php'; 
require_once ROOT_PATH . '/App/models/Review.php'; 

class HomeController {
    
    public function index() {
        $database = new Database();
        $db_conn = $database->getConnection();
        
        
        $bookModel = new Book($db_conn);
        $genreModel = new Genre($db_conn);
        $authorModel = new Author($db_conn); 
        $reviewModel = new Review($db_conn);
        
       
        $data = [
            'books' => $bookModel->getAll(),
            'genres' => $genreModel->getAll(),
            'authors' => $authorModel->getFeatured(),
            'reviews' => $reviewModel->getLatest()   
        ];

        require_once ROOT_PATH . '/App/views/home.view.php';
    }
}