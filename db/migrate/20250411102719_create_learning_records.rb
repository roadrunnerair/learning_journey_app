class CreateLearningRecords < ActiveRecord::Migration[8.0]
  def change
    create_table :learning_records do |t|
      t.string :title
      t.text :content
      t.integer :learning_time

      t.timestamps
    end
  end
end
