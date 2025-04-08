class TodoItemsController < ApplicationController
  before_action :authenticate_account!
  before_action :set_todo_item, only: %i[show edit update destroy]

  # GET /todo_items or /todo_items.json
  def index
    # Start with all todo items for the current account
    @todo_items = TodoItem.by_account(current_account)

    # Filter by title if the parameter is present
    if params[:title].present?
      @todo_items = @todo_items.where('title LIKE ?', "%#{params[:title]}%")
    end

    # Filter by priority if the parameter is present
    if params[:priority].present? && params[:priority] != ""
      @todo_items = @todo_items.where(priority: params[:priority])
    end

    # Optional: Add pagination
    @todo_items = @todo_items.page(params[:page]).per(10) # Adjust the number per page as needed
  end

  # GET /todo_items/1 or /todo_items/1.json
  def show
    @task_level = @todo_item.level
  end

  # GET /todo_items/new
  def new
    @todo_item = TodoItem.new
  end

  # GET /todo_items/1/edit
  def edit
  end

  # POST /todo_items or /todo_items.json
  def create
    @todo_item = TodoItem.new(todo_item_params)
    @todo_item.account = current_account

    respond_to do |format|
      if @todo_item.save
        format.html { redirect_to todo_item_url(@todo_item), notice: "Todo item was successfully created." }
        format.json { render :show, status: :created, location: @todo_item }
      else
        format.html { render :new, status: :unprocessable_entity }
        format.json { render json: @todo_item.errors, status: :unprocessable_entity }
      end
    end
  end

  # PATCH/PUT /todo_items/1 or /todo_items/1.json
  def update
    respond_to do |format|
      if @todo_item.update(todo_item_params)
        format.html { redirect_to todo_item_url(@todo_item), notice: "Todo item was successfully updated." }
        format.json { render :show, status: :ok, location: @todo_item }
      else
        format.html { render :edit, status: :unprocessable_entity }
        format.json { render json: @todo_item.errors, status: :unprocessable_entity }
      end
    end
  end

  # DELETE /todo_items/1 or /todo_items/1.json
  def destroy
    @todo_item.destroy

    respond_to do |format|
      format.html { redirect_to todo_items_url, notice: "Todo item was successfully destroyed." }
      format.json { head :no_content }
    end
  end

  private

  # Use callbacks to share common setup or constraints between actions.
  def set_todo_item
    @todo_item = TodoItem.by_account(current_account).find(params[:id])
  end

  # Only allow a list of trusted parameters through.
  def todo_item_params
    params.require(:todo_item).permit(:title, :is_completed, :priority, :deadline)
  end
end
