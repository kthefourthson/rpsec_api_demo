require 'rails_helper'

RSpec.describe Product, type: :model do
  it "can create product with the default factory" do
    product = create(:product)
    # product = Product.create!(available: true) #This should fail bc of the validation in model

    expect(product).to be_valid
    expect(product.name).to eq("MyString")
  end


  describe "scope" do 
    describe ".available" do 
      it "returns only available orders" do 
        available_product = create(:product, available: true)
        not_available = create(:product, available: false)

        result = Product.available
        expect(result).to include(available_product)
        expect(result).not_to include(not_available)
      end 
    end

    describe ".not_available" do 
      it "returns only not_available products" do 
        create(:product, available: true)
        not_available_product = create(:product, available: false)
        result = Product.not_available
        expect(result).to eq([not_available_product]) 
      end
    end
        
  end









end

