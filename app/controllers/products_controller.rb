class ProductsController < ApplicationController
 def index
  @categories = Category.all
  @products = Product.includes(:category).with_attached_image

  if params[:search].present?
    keyword = params[:search].downcase
    @products = @products.where("LOWER(name) LIKE ? OR LOWER(description) LIKE ?", "%#{keyword}%", "%#{keyword}%")
  end

  if params[:category_id].present? && params[:category_id] != ""
    @products = @products.where(category_id: params[:category_id])
  end
end
  def show
    @product = Product.find(params[:id])
  end
end

