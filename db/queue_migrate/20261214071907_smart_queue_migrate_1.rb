class SmartQueueMigrate1 < ActiveRecord::Migration[8.2]

  def change

    create_table :solid_queue_batches do |t|
      t.string :on_finish
      t.string :on_success
      t.string :on_failure
      t.string :metadata
      t.timestamps
    end unless table_exists? :solid_queue_batches    

    create_table :solid_queue_batch_executions do |t|
      t.belongs_to :job
      t.belongs_to :batch
      t.timestamps
    end unless table_exists? :solid_queue_batch_executions    

    create_table :solid_queue_claimed_executions do |t|
      t.belongs_to :job
      t.belongs_to :process
      t.timestamps
    end unless table_exists? :solid_queue_claimed_executions    

    create_table :solid_queue_failed_executions do |t|
      t.belongs_to :job
      t.string :error
      t.timestamps
    end unless table_exists? :solid_queue_failed_executions    
  end

end
