class LearningRecordsController < ApplicationController
  before_action :authenticate_user!  # ✅ 追加（ログインしてないと見れない）
  before_action :set_learning_record, only: %i[ show edit update destroy ]

  # GET /learning_records or /learning_records.json
  def index
    @learning_records = LearningRecord.all
  end

  # GET /learning_records/1 or /learning_records/1.json
  def show
  end

  # GET /learning_records/new
  def new
    @learning_record = LearningRecord.new
  end

  # GET /learning_records/1/edit
  def edit
  end

  # POST /learning_records or /learning_records.json
  def create
    @learning_record = LearningRecord.new(learning_record_params)

    respond_to do |format|
      if @learning_record.save
        format.html { redirect_to @learning_record, notice: "Learning record was successfully created." }
        format.json { render :show, status: :created, location: @learning_record }
      else
        format.html { render :new, status: :unprocessable_entity }
        format.json { render json: @learning_record.errors, status: :unprocessable_entity }
      end
    end
  end

  # PATCH/PUT /learning_records/1 or /learning_records/1.json
  def update
    respond_to do |format|
      if @learning_record.update(learning_record_params)
        format.html { redirect_to @learning_record, notice: "Learning record was successfully updated." }
        format.json { render :show, status: :ok, location: @learning_record }
      else
        format.html { render :edit, status: :unprocessable_entity }
        format.json { render json: @learning_record.errors, status: :unprocessable_entity }
      end
    end
  end

  # DELETE /learning_records/1 or /learning_records/1.json
  def destroy
    @learning_record.destroy!

    respond_to do |format|
      format.html { redirect_to learning_records_path, status: :see_other, notice: "Learning record was successfully destroyed." }
      format.json { head :no_content }
    end
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_learning_record
      @learning_record = LearningRecord.find(params.require(:id))
    end

    # Only allow a list of trusted parameters through.
    def learning_record_params
      params.require(:learning_record).permit(:title, :content, :learning_time)
    end
end
