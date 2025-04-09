class User < ApplicationRecord
  # Include default devise modules.
  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable

  # Custom validations (optional because Devise already validates most)
  validates :email, presence: true, uniqueness: true
  validates :password, presence: true, length: { minimum: 6 }, if: :password_required?
  validates :password_confirmation, presence: true, if: :password_required?
  validate :password_match, if: :password_required?

  private

  def password_match
    if password != password_confirmation
      errors.add(:password_confirmation, "doesn't match Password")
    end
  end

  # Devise requires this check for some flows (e.g., editing account)
  def password_required?
    !persisted? || !password.nil? || !password_confirmation.nil?
  end
end
