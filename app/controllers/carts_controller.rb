class CartsController < ApplicationController
  def show
    @cart = session[:cart] || {}
    @cart_items = Product.find(@cart.keys).map do |product|
      quantity = @cart[product.id.to_s].to_i
      [product, quantity]
    end
  end

  def add
  puts "ADDING PRODUCT #{params[:product_id]}"
  session[:cart] ||= {}
  product_id = params[:product_id].to_s
  session[:cart][product_id] = (session[:cart][product_id] || 0) + 1
  redirect_to cart_path, notice: "Product added to cart!"
end

# remove 
  def remove
    product_id = params[:product_id].to_s
    session[:cart]&.delete(product_id)
    redirect_to cart_path, notice: "Product removed from cart."
  end
end
