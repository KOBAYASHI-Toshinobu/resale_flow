class ItemCategoriesController < ApplicationController
  before_action :set_item_category, only: %i[ show edit update destroy ]

  # GET /item_categories
  def index
    @item_categories = Current.tenant.item_categories.active.order(:order_num)
  end

  # GET /item_categories/1
  def show
  end

  # GET /item_categories/new
  def new
    @item_category = ItemCategory.new
  end

  # GET /item_categories/1/edit
  def edit
  end

  # POST /item_categories
  def create
    @item_category = ItemCategory.new(item_category_params)

    if @item_category.save
      redirect_to @item_category, notice: "Item category was successfully created."
    else
      render :new, status: :unprocessable_content
    end
  end

  # PATCH/PUT /item_categories/1
  def update
    if @item_category.update(item_category_params)
      redirect_to @item_category, notice: "Item category was successfully updated.", status: :see_other
    else
      render :edit, status: :unprocessable_content
    end
  end

  # DELETE /item_categories/1
  def destroy
    @item_category.soft_delete
    redirect_to item_categories_path, notice: "Item category was successfully destroyed.", status: :see_other
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_item_category
      @item_category = ItemCategory.find(params.expect(:id))
    end

    # Only allow a list of trusted parameters through.
    def item_category_params
      params.expect(item_category: [ :name, :note, :order_num ])
    end
end
