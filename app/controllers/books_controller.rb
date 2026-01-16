class BooksController < ApplicationController
  #before_action :authenticate_user!

  def index
    @books=Book.all
    if params[:search_by_title] && params[:search_by_title] !=""
      @books = @books.where("title like ?","%#{params[:search_by_title]}%")
    end
  end


  def show
    @book=Book.find(params[:id])
  end

  def new
    @book=Book.new
  end

  def create
    @book=Book.new(book_params)
    if @book.save
      redirect_to books_path
    else
      render :new
    end
  end

  def edit
    @book=Book.find(params[:id])
  end

  def update
    @book=Book.find(params[:id])
    if @book.update(book_params)
      redirect_to book_path
    else
      render :edit
    end
  end

  def destroy
    @book=Book.find(params[:id])
    @book.destroy
    redirect_to book_path
  end


  private
  def book_params
    params.require(:book).permit!
  end
end
