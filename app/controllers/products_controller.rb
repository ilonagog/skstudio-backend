class ProductsController < ApplicationController
    skip_before_action :authorize, only: [:index, :show]
    def index
        render json: Product.all
    end

    def show
        product = Product.find_by(id: params[:id])
        if product 
            render json: product, status: :ok
        else
            render json:{error: "Product not found"}, status: :not_found
        end
    end

    def create
        product = Product.new(product_params)
        if product.save   
            render json: product, status: :created
        else 
            render json: {errors: product.errors.full_messages} ,
            status: :uprocessable_entiry
        end
    end

    def update
        product = Product.find_by(id: params[:id])
        unless product
            return render json: {error: "Product not found"},
            status: :not_found
        end
        if product.update(product_params)
            render json: product, status: :ok
        else
            render json: {errors: product.errors.full_messages},
                    status: :uprocessable_entiry
        end
    end

    private

    def product_params
        params.require(:product).permit(:name, :description, :category, :price, :material, :color, :stock_quantity, images: [])
    end
end
