# app/controllers/orders_controller.rb
class OrdersController < ApplicationController
  def create
  customer = Customer.create!(customer_params)

    cart = session[:cart] || {}
    products = Product.find(cart.keys)
    total = 0

    products.each do |product|
      quantity = cart[product.id.to_s].to_i
      total += product.price * quantity
    end

    # Tax calculation
    gst = total * 0.05
    pst = customer.province == "Manitoba" ? total * 0.07 : 0
    hst = customer.province == "Ontario" ? total * 0.13 : 0

    total_with_tax = total + gst + pst + hst

    order = Order.create!(
      customer_id: customer.id,
      total: total_with_tax,
      gst: gst,
      pst: pst,
      hst: hst
    )

    # Save order items
    cart.each do |product_id, quantity|
      product = Product.find(product_id)
      OrderItem.create!(
        order_id: order.id,
        product_id: product.id,
        quantity: quantity,
        price: product.price
      )
    end

    session[:cart] = {}
    redirect_to order_path(order), notice: "Order placed successfully!"
  end

 def show
  @order = Order.find(params[:id])
  @customer = @order.customer
  @cart_items = @order.order_items.includes(:product)
end

private

def customer_params
  params.require(:customer).permit(:name, :address, :province)
end
end

#test 