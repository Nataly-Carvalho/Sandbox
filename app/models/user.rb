class User < ApplicationRecord
 include DeviseTokenAuth::Concerns::User

  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable,
         :omniauthable, omniauth_providers: [ :facebook ]

  has_many :posts, dependent: :destroy

  validates_presence_of :email, :password
end
