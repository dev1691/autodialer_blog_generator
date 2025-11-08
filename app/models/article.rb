class Article < ApplicationRecord
  validates :title, presence: true
  validates :slug, presence: true, uniqueness: true
  
  before_validation :generate_slug, on: :create
  
  scope :published, -> { where(published: true) }
  
  private
  
  def generate_slug
    self.slug = title.parameterize if title.present?
  end
end