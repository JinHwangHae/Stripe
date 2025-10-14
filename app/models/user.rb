class User < ApplicationRecord
  has_secure_password
  
  validates :name, presence: true, length: { minimum: 2, maximum: 50 }
  validates :email, presence: true, 
            format: { with: URI::MailTo::EMAIL_REGEXP },
            uniqueness: { case_sensitive: false }
  validates :password, presence: true, length: { minimum: 6 }, on: :create
  validates :password_confirmation, presence: true, on: :create
  
  before_save :downcase_email
  
  private
  
  def downcase_email
    self.email = email.downcase
  end
end
