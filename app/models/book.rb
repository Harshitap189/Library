class Book < ApplicationRecord
  validates :title, :author, :content, presence: true
  #validates :email, uniqueness: true
  has_one_attached :image
  has_rich_text :content
end
