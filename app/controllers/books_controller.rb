class BooksController < ApplicationController
  
  # GET /books - List all books
  def index
    @books = Book.all
  end

  # GET /books/new - Show form to create new book
  def new
    @book = Book.new
  end

  # POST /books - Save new book to database
  def create
    @book = Book.new(book_params)

    if @book.save
      redirect_to @book, notice: 'Book created successfully!'
    else
      render :new
    end
  end

  # GET /books/:id - Show one book
  def show
    @book = Book.find(params[:id])
  end

  # GET /books/:id/edit - Show form to edit book
  def edit
    @book = Book.find(params[:id])
  end

  # PATCH /books/:id - Update book
  def update
    @book = Book.find(params[:id])

    if @book.update(book_params)
      redirect_to @book, notice: 'Book updated successfully!'
    else
      render :edit
    end
  end

  # DELETE /books/:id - Delete book
  def destroy
    @book = Book.find(params[:id])
    @book.destroy
    redirect_to books_url, notice: 'Book deleted successfully!'
  end

  private

  # Whitelist params (security purposes)
  def book_params
    params.require(:book).permit(:title, :author, :genre, :year_published, :read)
  end
end
