class Account < ApplicationRecord
  enum role: { user: 0, admin: 1 }

  # Devise modules
  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable

  has_many :todo_items, dependent: :destroy

  # ✅ Allowlist attributes for Ransack (used by ActiveAdmin)
  def self.ransackable_attributes(auth_object = nil)
    %w[id email created_at updated_at role]
  end

  def self.ransackable_associations(auth_object = nil)
    %w[todo_items]
  end
end
