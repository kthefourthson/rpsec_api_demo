FactoryBot.define do
  factory :order do
    item_name { "Sample Item" }
    cancelled { false }
  end
end



# Factory Notes:
# Instead of doing this:
# # order1 = Order.create(item_name: "Some item", cancelled: true)
# # # # order1.item_name = some item
# # We do this:
# order2 = create(:order)
# orders = create_list(:order, 3) # creates 3 order records
# order3 = create(:order, item_name: "Phone") # allows us to override that specific attribute from the factory
# order2.item_name = sample item