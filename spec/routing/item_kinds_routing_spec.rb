require "rails_helper"

RSpec.describe ItemKindsController, type: :routing do
  describe "routing" do
    it "routes to #index" do
      expect(get: "/item_categories/1/item_kinds").to route_to("item_kinds#index", item_category_id: "1")
    end

    it "routes to #new" do
      expect(get: "/item_categories/1/item_kinds/new").to route_to("item_kinds#new", item_category_id: "1")
    end

    it "routes to #show" do
      expect(get: "/item_categories/1/item_kinds/1").to route_to("item_kinds#show", item_category_id: "1", id: "1")
    end

    it "routes to #edit" do
      expect(get: "/item_categories/1/item_kinds/1/edit").to route_to("item_kinds#edit", item_category_id: "1", id: "1")
    end

    it "routes to #create" do
      expect(post: "/item_categories/1/item_kinds").to route_to("item_kinds#create", item_category_id: "1")
    end

    it "routes to #update via PUT" do
      expect(put: "/item_categories/1/item_kinds/1").to route_to("item_kinds#update", item_category_id: "1", id: "1")
    end

    it "routes to #update via PATCH" do
      expect(patch: "/item_categories/1/item_kinds/1").to route_to("item_kinds#update", item_category_id: "1", id: "1")
    end

    it "routes to #destroy" do
      expect(delete: "/item_categories/1/item_kinds/1").to route_to("item_kinds#destroy", item_category_id: "1", id: "1")
    end
  end
end
