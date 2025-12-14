class ItemAttributeDefinitionsController < ApplicationController
  before_action :set_item_category
  before_action :set_item_kind
  before_action :set_item_attribute_definition, only: %i[show edit update destroy]

  def show
  end

  # def new
  #   @item_attribute_definition = @item_kind.build_item_attribute_definition
  #   # Initialize with one empty property if needed, or let the view handle it
  #   @item_attribute_definition.properties = []
  # end

  def edit
  end

  # def create
  #   @item_attribute_definition = @item_kind.build_item_attribute_definition(item_attribute_definition_params)

  #   if @item_attribute_definition.save
  #     redirect_to item_category_item_kind_item_attribute_definition_path(@item_category, @item_kind), notice: "商品属性定義を作成しました。"
  #   else
  #     render :new, status: :unprocessable_content
  #   end
  # end

  def update
    if @item_attribute_definition.update(item_attribute_definition_params)
      redirect_to item_category_item_kind_item_attribute_definition_path(@item_category, @item_kind), notice: "商品属性定義を更新しました。"
    else
      render :edit, status: :unprocessable_content
    end
  end

  def destroy
    @item_attribute_definition.destroy
    redirect_to item_category_item_kind_path(@item_category, @item_kind), notice: "商品属性定義を削除しました。", status: :see_other
  end

  private

  def set_item_category
    @item_category = ItemCategory.find(params[:item_category_id])
  end

  def set_item_kind
    @item_kind = @item_category.item_kinds.find(params[:item_kind_id])
  end

  def set_item_attribute_definition
    @item_attribute_definition = @item_kind.item_attribute_definition
  end

  def item_attribute_definition_params
    # Process properties to ensure correct format
    # We expect params like:
    # { properties: [ { name: "...", type: "...", options_text: "A,B,C" } ] }

    permitted = params.require(:item_attribute_definition).permit(properties: [:name, :type, :options_text])

    if permitted[:properties].present?
      permitted[:properties] = permitted[:properties].values if permitted[:properties].is_a?(Hash)
      permitted[:properties].reject! { |p| p[:name].blank? }

      permitted[:properties].each do |prop|
        if prop[:type] == 'select' && prop[:options_text].present?
          prop[:options] = prop[:options_text].split(',').map(&:strip).reject(&:blank?)
        end
        prop.delete(:options_text)
      end
    end

    permitted
  end
end
