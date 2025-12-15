require 'rails_helper'

RSpec.describe "/item_attribute_definitions", type: :request do
  let!(:tenant) { create(:tenant) }
  let(:category) { create(:item_category, tenant: tenant, name: 'テストカテゴリ', order_num: 1) }
  let(:item_kind) { create(:item_kind, tenant: tenant, name: 'テスト種別', item_category: category, order_num: 1) }

  let(:valid_attributes) {
    {
      tenant: tenant,
      properties: [
        { name: '色', type: 'string' },
        { name: 'サイズ', type: 'select', options_text: 'S,M,L,XL' },
        { name: '在庫数', type: 'integer' }
      ]
    }
  }

  let(:invalid_attributes) {
    {
      tenant: tenant,
      properties: [
        { name: '', type: 'invalid_type' },
        { name: 'test', type: 'select', options_text: '' }  # select without options
      ]
    }
  }

  describe "GET /show" do
    it "renders a successful response" do
      definition = item_kind.item_attribute_definition.tap { |definition| definition.update!(
        properties: [{ name: '色', type: 'string' }]
      )}
      get item_category_item_kind_item_attribute_definition_url(category, item_kind), headers: { 'X-Subdomain' => tenant.subdomain }
      expect(response).to be_successful
    end
  end

  describe "GET /edit" do
    it "renders a successful response" do
      definition = item_kind.item_attribute_definition.tap { |definition| definition.update!(
        properties: [{ name: '色', type: 'string' }]
      )}
      get edit_item_category_item_kind_item_attribute_definition_url(category, item_kind),
          headers: { 'X-Subdomain' => tenant.subdomain }
      expect(response).to be_successful
    end
  end

  describe "PATCH /update" do
    let!(:definition) {
      item_kind.item_attribute_definition.tap { |definition| definition.update!(
        properties: [{ name: '色', type: 'string' }]
      )}
    }

    context "with valid parameters" do
      let(:new_attributes) {
        {
          properties: [
            { name: '色', type: 'select', options_text: '赤,青,緑' },
            { name: '重量', type: 'integer' }
          ]
        }
      }

      it "updates the requested item_attribute_definition" do
        patch item_category_item_kind_item_attribute_definition_url(category, item_kind),
              params: { item_attribute_definition: new_attributes },
              headers: { 'X-Subdomain' => tenant.subdomain }
        definition.reload
        expect(definition.properties.length).to eq(2)
        expect(definition.properties.first['name']).to eq('色')
        expect(definition.properties.first['type']).to eq('select')
        expect(definition.properties.first['options']).to eq(['赤', '青', '緑'])
      end

      it "redirects to the item_attribute_definition" do
        patch item_category_item_kind_item_attribute_definition_url(category, item_kind),
              params: { item_attribute_definition: new_attributes },
              headers: { 'X-Subdomain' => tenant.subdomain }
        expect(response).to redirect_to(item_category_item_kind_item_attribute_definition_url(category, item_kind))
      end
    end

    context "with invalid parameters" do
      it "renders a response with 422 status" do
        patch item_category_item_kind_item_attribute_definition_url(category, item_kind),
              params: { item_attribute_definition: invalid_attributes },
              headers: { 'X-Subdomain' => tenant.subdomain }
        expect(response).to have_http_status(:unprocessable_content)
      end
    end
  end

  describe "DELETE /destroy" do
    let!(:definition) {
      definition = item_kind.item_attribute_definition.tap { |definition| definition.update!(
        properties: [{ name: '色', type: 'string' }]
      )}
    }

    it "destroys the requested item_attribute_definition" do
      expect {
        delete item_category_item_kind_item_attribute_definition_url(category, item_kind),
               headers: { 'X-Subdomain' => tenant.subdomain }
      }.to change(ItemAttributeDefinition, :count).by(-1)
    end

    it "redirects to the item_kind" do
      delete item_category_item_kind_item_attribute_definition_url(category, item_kind),
             headers: { 'X-Subdomain' => tenant.subdomain }
      expect(response).to redirect_to(item_category_item_kind_url(category, item_kind))
    end
  end
end
