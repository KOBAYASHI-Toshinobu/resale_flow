class ItemKindsController < ApplicationController
  before_action :set_item_category
  before_action :set_item_kind, only: %i[ show edit update destroy ]

  # GET /item_kinds
  def index
    if @item_category
      @item_kinds = @item_category.item_kinds.active.order(:order_num)
    else
      @item_kinds = ItemKind.active.includes(:item_category).order(:order_num)
    end
  end

  # GET /item_kinds/1
  def show
  end

  # GET /item_kinds/new
  def new
    @item_kind = @item_category ? @item_category.item_kinds.new : ItemKind.new
  end

  # GET /item_kinds/1/edit
  def edit
  end

  # POST /item_kinds
  def create
    @item_kind = @item_category ? @item_category.item_kinds.new(item_kind_params) : ItemKind.new(item_kind_params)

    if @item_kind.save
      redirect_to item_category_item_kind_path(@item_kind.item_category, @item_kind), notice: "Item kind was successfully created."
    else
      render :new, status: :unprocessable_content
    end
  end

  # PATCH/PUT /item_kinds/1
  def update
    if @item_kind.update(item_kind_params)
      redirect_to item_category_item_kind_path(@item_kind.item_category, @item_kind), notice: "Item kind was successfully updated.", status: :see_other
    else
      render :edit, status: :unprocessable_content
    end
  end

  # DELETE /item_kinds/1
  def destroy
    @item_kind.soft_delete
    redirect_to item_category_item_kinds_path(@item_kind.item_category), notice: "Item kind was successfully destroyed.", status: :see_other
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_item_kind
      if @item_category
        @item_kind = @item_category.item_kinds.find(params.expect(:id))
      else
        @item_kind = ItemKind.find(params.expect(:id))
      end
    end

    def set_item_category
      @item_category = ItemCategory.find_by(id: params[:item_category_id]) if params[:item_category_id].present?
    end

    # Only allow a list of trusted parameters through.
    def item_kind_params
      params.expect(item_kind: [ :item_category_id, :name, :note, :order_num ])
    end
end
