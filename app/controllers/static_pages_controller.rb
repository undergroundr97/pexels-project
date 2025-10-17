class StaticPagesController < ApplicationController
  before_action :set_static_page, only: %i[ show edit update destroy ]
  before_action :set_pexels
  # GET /static_pages or /static_pages.json
  def index
    @static_pages = StaticPage.all
    if params[:static_page].present?
      @id = params[:static_page][:id]
      # @new_collections = @client.collections["#{id}", type: "photos"].media
      new_page = StaticPage.find_or_create_by!(pageid: @id)
      new_page.pageid = @id
      @new_collections = @client.collections["#{@id}", type: "photos"].media
      redirect_to new_page
    end
  end

  # GET /static_pages/1 or /static_pages/1.json
  def show
    page_id = StaticPage.find(params[:id]).pageid
    @new_collections = @client.collections["#{page_id}", type: "photos"].media
  end

  # GET /static_pages/new
  def new
    @static_page = StaticPage.new
  end

  # GET /static_pages/1/edit
  def edit
  end

  # POST /static_pages or /static_pages.json
  def create
    @static_page = StaticPage.new(static_page_params)

    respond_to do |format|
      if @static_page.save
        format.html { redirect_to @static_page, notice: "Static page was successfully created." }
        format.json { render :show, status: :created, location: @static_page }
      else
        format.html { render :new, status: :unprocessable_entity }
        format.json { render json: @static_page.errors, status: :unprocessable_entity }
      end
    end
  end

  # PATCH/PUT /static_pages/1 or /static_pages/1.json
  def update
    respond_to do |format|
      if @static_page.update(static_page_params)
        format.html { redirect_to @static_page, notice: "Static page was successfully updated.", status: :see_other }
        format.json { render :show, status: :ok, location: @static_page }
      else
        format.html { render :edit, status: :unprocessable_entity }
        format.json { render json: @static_page.errors, status: :unprocessable_entity }
      end
    end
  end

  # DELETE /static_pages/1 or /static_pages/1.json
  def destroy
    @static_page.destroy!

    respond_to do |format|
      format.html { redirect_to static_pages_path, notice: "Static page was successfully destroyed.", status: :see_other }
      format.json { head :no_content }
    end
  end

  private
  def set_pexels
     @client = Pexels::Client.new(StaticPage.return_api)

    @collections = @client.collections.all
    @pexels_id = @collections.collections.map { |c| [ c.title, c.id ] }
  end
    # Use callbacks to share common setup or constraints between actions.
    def set_static_page
      @static_page = StaticPage.find(params.expect(:id))
    end

    # Only allow a list of trusted parameters through.
    def static_page_params
      params.fetch(:static_page, {})
    end
end
