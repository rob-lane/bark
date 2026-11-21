class User < ApplicationRecord
  # Include default devise modules. Others available are:
  # :confirmable, :lockable, :timeoutable, :trackable and :omniauthable
  devise :database_authenticatable, :registerable, :confirmable,
         :recoverable, :rememberable, :validatable, :trackable

  enum :role, { standard: 0, admin: 1 }, default: :standard

  has_one :user_profile, dependent: :destroy
end
