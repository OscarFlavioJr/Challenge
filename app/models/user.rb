class User < ApplicationRecord
    validates :name, presence: true, uniqueness: true
    validates :score, :games, :wins, :loss, presence: true
end
