class Product < ApplicationRecord
    belongs_to :category, optional: true #FK -> categoria_id
    has_many :item_pedidos, dependent: :destroy #FK -> produto_id
    has_many :pedidos, through: :item_pedidos #FK -> produto_id

    validates :name, presence: true
    validates :price, presence: true, numericality: { greater_than_or_equal_to: 0 }
end
