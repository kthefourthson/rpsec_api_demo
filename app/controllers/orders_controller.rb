class OrdersController < ApplicationController
  

  def index 
    orders = Order.all
    render json: orders 
  end

    def show 
      order = Order.find( 
        params[:id] 
      )
      render json: order 
    end

    def create 
      order = Order.new( 
        item_name: params[:item_name],
        cancelled: params[:cancelled]

      )
        if order.save 
          render json: order, status: :created   
        else 
          render json: {errors: order.errors.full_messages}, 
          status: :unprocessable_entity 
        end 
      end   
end
