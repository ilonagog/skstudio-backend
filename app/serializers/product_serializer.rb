class ProductSerializer < ActiveModel::Serializer
  attributes :id, :name, :description, :price, :image_url, :stock_quantity, :color, :material, :category

  def image_url
    if object.images.attached?
      Rails.application.routes.url_helpers.rails_blob_url(
        object.images.first,
        host: "localhost:8000",
        protocol:"http"
      )
    else 
      object.image_url
    end
  end
end
