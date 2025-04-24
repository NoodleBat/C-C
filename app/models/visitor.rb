class Visitor < ApplicationRecord::Base
  attr_accessor :lastname, :firstname, :post, :company, :email # что сожержит
  attributes :id, :lastname, :firstname, :post, :company, :email
  validates :lastname,  presence: true, length: { maximum: 30 }

  def new
    @visitor = Visitor.new
    Visitor.save
  end
end
