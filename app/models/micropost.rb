class Micropost < ApplicationRecord::Base
    attr_accessible :content, :user_id # что содержит
    belongs_to :user # привязка к конкретному пользователю
    validates :content, length: { maximum: 140 } # ограничение размера
end
