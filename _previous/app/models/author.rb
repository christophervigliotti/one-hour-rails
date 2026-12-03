class Author < ApplicationRecord
  has_many :articles, dependent: :destroy

    def full_name
      "#{first_name} #{last_name}"
    end
end
