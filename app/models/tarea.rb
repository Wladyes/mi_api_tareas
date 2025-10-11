class Tarea < ApplicationRecord
  validates :titulo, presence: true, uniqueness: { case_sensitive: false }
end
