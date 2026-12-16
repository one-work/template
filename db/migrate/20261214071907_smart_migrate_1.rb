class SmartMigrate1 < ActiveRecord::Migration[8.2]

  def change

    create_table :auth_oauth_users do |t|
      t.belongs_to :user
      t.belongs_to :organ
      t.string :provider
      t.string :session_key
      t.string :remark
      t.string :name
      t.string :avatar_url
      t.string :appid
      t.string :app_name
      t.string :scene_tag
      t.string :uid
      t.string :unionid
      t.string :access_token
      t.datetime :expires_at
      t.string :refresh_token
      t.boolean :agency_oauth
      t.datetime :unsubscribe_at
      t.string :scope
      t.string :type
      t.string :state
      t.json :extra
      t.string :identity
      t.datetime :online_at
      t.datetime :offline_at
      t.boolean :confirmed
      t.string :source
      t.timestamps
      t.index [:type, :uid, :identity], unique: true
    end unless table_exists? :auth_oauth_users    

    create_table :auth_verify_tokens do |t|
      t.string :type
      t.string :token
      t.datetime :expires_at
      t.string :identity
      t.integer :access_counter
      t.string :uuid
      t.timestamps
    end unless table_exists? :auth_verify_tokens    

    create_table :auth_sessions, id: :string do |t|
      t.belongs_to :from_organ
      t.belongs_to :user
      t.belongs_to :member
      t.string :host
      t.string :ip_address
      t.string :user_agent
      t.string :identity
      t.datetime :expires_at
      t.integer :access_counter
      t.boolean :mock_user
      t.string :business
      t.string :appid
      t.string :uid
      t.string :session_id
      t.datetime :online_at
      t.datetime :offline_at
      t.string :encrypted_token
      t.string :auth_appid
      t.string :suite_id
      t.string :corp_userid
      t.boolean :mock_member
      t.timestamps
    end unless table_exists? :auth_sessions    

    create_table :auth_users do |t|
      t.belongs_to :cache
      t.belongs_to :mock_cache
      t.string :name
      t.string :password_digest
      t.string :locale
      t.string :timezone
      t.datetime :last_login_at
      t.string :last_login_ip
      t.boolean :disabled
      t.string :source
      t.string :invite_code
      t.boolean :admin
      t.string :notifiable_types
      t.json :counters
      t.integer :showtime
      t.boolean :accept_email
      t.integer :promote_goods_count
      t.integer :pomodoro
      t.timestamps
    end unless table_exists? :auth_users    

    create_table :auth_app_views do |t|
      t.belongs_to :app
      t.string :session_id
      t.datetime :view_at
      t.boolean :starred
      t.boolean :official
      t.integer :position
      t.timestamps
    end unless table_exists? :auth_app_views    

    create_table :auth_user_invites do |t|
      t.belongs_to :user
      t.belongs_to :inviter
      t.string :code
      t.string :scene
      t.timestamps
    end unless table_exists? :auth_user_invites    

    create_table :auth_apps do |t|
      t.belongs_to :creator
      t.string :name
      t.string :appid
      t.string :key
      t.string :host
      t.string :note
      t.boolean :enabled
      t.boolean :official
      t.timestamps
    end unless table_exists? :auth_apps    

    create_table :auth_user_tags do |t|
      t.belongs_to :organ
      t.belongs_to :user_tagging, polymorphic: true
      t.string :name
      t.integer :user_taggeds_count
      t.timestamps
    end unless table_exists? :auth_user_tags    

    create_table :auth_user_taggeds do |t|
      t.belongs_to :user
      t.belongs_to :user_tag
      t.timestamps
    end unless table_exists? :auth_user_taggeds    

    create_table :detail_posts do |t|
      t.belongs_to :organ
      t.string :thumb_media_id
      t.string :title
      t.string :content
      t.string :link
      t.string :code
      t.timestamps
    end unless table_exists? :detail_posts    

    create_table :detail_contents do |t|
      t.belongs_to :detail, polymorphic: true
      t.belongs_to :author
      t.string :type
      t.string :title
      t.text :body
      t.integer :position
      t.string :list
      t.timestamps
    end unless table_exists? :detail_contents    

    create_table :detail_knowings do |t|
      t.belongs_to :knowable, polymorphic: true
      t.belongs_to :knowledge
      t.boolean :primary
      t.timestamps
    end unless table_exists? :detail_knowings    

    create_table :detail_knowledges do |t|
      t.belongs_to :parent
      t.string :title
      t.text :body
      t.integer :position
      t.json :parent_ancestors
      t.timestamps
    end unless table_exists? :detail_knowledges    

    create_table :detail_knowledge_hierarchies, id: false do |t|
      t.belongs_to :ancestor, null: false
      t.belongs_to :descendant, null: false
      t.integer :generations, null: false
      t.datetime :created_at, null: true
      t.datetime :updated_at, null: true
      t.index [:ancestor_id, :descendant_id, :generations], unique: true, name: "detail/knowledge_anc_desc_idx"
    end unless table_exists? :detail_knowledge_hierarchies    

    create_table :detail_entity_items do |t|
      t.belongs_to :entity, polymorphic: true
      t.belongs_to :taxon_item
      t.belongs_to :item
      t.belongs_to :list
      t.string :value
      t.timestamps
    end unless table_exists? :detail_entity_items    

    create_table :detail_items do |t|
      t.belongs_to :list
      t.string :name
      t.string :type
      t.string :key
      t.string :description
      t.timestamps
    end unless table_exists? :detail_items    

    create_table :detail_lists do |t|
      t.belongs_to :organ
      t.string :name
      t.string :status
      t.integer :position
      t.integer :items_count
      t.timestamps
    end unless table_exists? :detail_lists    

    create_table :detail_post_syncs do |t|
      t.belongs_to :post
      t.belongs_to :synced, polymorphic: true
      t.string :source_id
      t.datetime :synced_at
      t.timestamps
    end unless table_exists? :detail_post_syncs    

    create_table :detail_taxon_items do |t|
      t.belongs_to :taxon, polymorphic: true
      t.belongs_to :item
      t.belongs_to :list
      t.string :default_value
      t.timestamps
    end unless table_exists? :detail_taxon_items    

    create_table :eventual_places do |t|
      t.belongs_to :organ
      t.belongs_to :area
      t.belongs_to :place_taxon
      t.string :name
      t.string :description
      t.string :address
      t.string :tel
      t.string :color
      t.integer :seats_count
      t.integer :halls_count
      t.integer :plans_count
      t.string :ref_ident
      t.json :place_taxon_ancestors
      t.timestamps
    end unless table_exists? :eventual_places    

    create_table :eventual_place_taxons do |t|
      t.belongs_to :parent
      t.belongs_to :organ
      t.json :parent_ancestors
      t.string :name
      t.integer :position
      t.decimal :profit_margin
      t.integer :places_count
      t.timestamps
    end unless table_exists? :eventual_place_taxons    

    create_table :eventual_place_taxon_hierarchies, id: false do |t|
      t.belongs_to :ancestor, null: false
      t.belongs_to :descendant, null: false
      t.integer :generations, null: false
      t.datetime :created_at, null: true
      t.datetime :updated_at, null: true
      t.index [:ancestor_id, :descendant_id, :generations], unique: true, name: "eventual/place_taxon_anc_desc_idx"
    end unless table_exists? :eventual_place_taxon_hierarchies    

    create_table :eventual_plan_joins do |t|
      t.belongs_to :user
      t.belongs_to :plan
      t.belongs_to :place
      t.belongs_to :hall
      t.belongs_to :event_join
      t.string :type
      t.string :status, comment: "默认 event_participant 有效"
      t.datetime :plan_at
      t.string :name
      t.decimal :price
      t.decimal :advance_price
      t.json :card_price
      t.json :wallet_price
      t.json :extra
      t.string :unit
      t.decimal :quantity
      t.decimal :unified_quantity
      t.decimal :invest_ratio, comment: "抽成比例"
      t.string :good_type
      t.decimal :step, comment: "Item Number Step"
      t.string :seat_no
      t.json :res
      t.timestamps
    end unless table_exists? :eventual_plan_joins    

    create_table :eventual_events do |t|
      t.belongs_to :organ
      t.belongs_to :event_taxon
      t.belongs_to :time_list
      t.belongs_to :place
      t.string :name
      t.string :description
      t.integer :position
      t.integer :event_joins_count
      t.integer :event_items_count
      t.integer :members_count
      t.integer :duration_mins
      t.string :ref_ident, comment: "外部资源关联 ID"
      t.date :begin_on
      t.date :end_on
      t.date :produced_begin_on
      t.date :produced_end_on
      t.boolean :produce_done
      t.string :repeat_type
      t.integer :repeat_count, comment: "每几周/天"
      t.json :repeat_days
      t.json :extra
      t.datetime :synced_at
      t.timestamps
    end unless table_exists? :eventual_events    

    create_table :eventual_halls do |t|
      t.belongs_to :place
      t.string :name
      t.integer :rows
      t.integer :cols
      t.integer :min_members
      t.integer :max_members
      t.integer :seats_count
      t.timestamps
    end unless table_exists? :eventual_halls    

    create_table :eventual_apps do |t|
      t.belongs_to :organ
      t.string :agentid
      t.string :type
      t.string :name
      t.string :appid
      t.string :secret
      t.string :base_url
      t.boolean :default
      t.boolean :missed_event
      t.json :extra
      t.timestamps
    end unless table_exists? :eventual_apps    

    create_table :eventual_plans do |t|
      t.belongs_to :planned, polymorphic: true
      t.belongs_to :time_item
      t.belongs_to :time_list
      t.belongs_to :place
      t.belongs_to :hall
      t.belongs_to :event
      t.belongs_to :event_item
      t.date :plan_on
      t.datetime :plan_at
      t.integer :bookings_count
      t.integer :plan_participants_count
      t.string :repeat_index
      t.json :extra
      t.decimal :price_min
      t.decimal :price_max
      t.string :ref_ident
      t.datetime :synced_at
      t.json :seats
      t.timestamps
    end unless table_exists? :eventual_plans    

    create_table :eventual_seats do |t|
      t.belongs_to :place
      t.belongs_to :hall
      t.string :name
      t.integer :row
      t.integer :col
      t.integer :min_members
      t.integer :max_members
      t.string :ref_ident
      t.string :area
      t.timestamps
    end unless table_exists? :eventual_seats    

    create_table :eventual_bookings do |t|
      t.belongs_to :booker, polymorphic: true
      t.belongs_to :booked, polymorphic: true
      t.belongs_to :plan_item
      t.belongs_to :time_item
      t.belongs_to :place
      t.belongs_to :seat
      t.date :booking_on
      t.timestamps
    end unless table_exists? :eventual_bookings    

    create_table :eventual_crowds do |t|
      t.belongs_to :organ
      t.string :name
      t.string :member_type
      t.integer :crowd_members_count
      t.timestamps
    end unless table_exists? :eventual_crowds    

    create_table :eventual_crowd_members do |t|
      t.belongs_to :crowd
      t.belongs_to :member, polymorphic: true
      t.belongs_to :agency
      t.string :state
      t.timestamps
    end unless table_exists? :eventual_crowd_members    

    create_table :eventual_event_crowds do |t|
      t.belongs_to :event
      t.belongs_to :crowd
      t.integer :present_number
      t.timestamps
    end unless table_exists? :eventual_event_crowds    

    create_table :eventual_event_grants do |t|
      t.belongs_to :event
      t.string :grant_kind
      t.string :grant_column
      t.json :filter
      t.timestamps
    end unless table_exists? :eventual_event_grants    

    create_table :eventual_event_items do |t|
      t.belongs_to :event
      t.belongs_to :author
      t.string :name
      t.timestamps
    end unless table_exists? :eventual_event_items    

    create_table :eventual_event_joins do |t|
      t.belongs_to :event_crowd
      t.belongs_to :event
      t.belongs_to :crowd_member
      t.belongs_to :participant, polymorphic: true
      t.integer :score
      t.string :comment
      t.string :quit_note
      t.string :assigned_status
      t.string :job_id
      t.string :state
      t.timestamps
    end unless table_exists? :eventual_event_joins    

    create_table :eventual_event_taxons do |t|
      t.belongs_to :organ
      t.string :name
      t.timestamps
    end unless table_exists? :eventual_event_taxons    

    create_table :eventual_place_plans do |t|
      t.belongs_to :place
      t.belongs_to :event
      t.date :plan_on
      t.integer :plans_count
      t.timestamps
    end unless table_exists? :eventual_place_plans    

    create_table :eventual_plan_attenders do |t|
      t.belongs_to :plan_participant
      t.belongs_to :attender, polymorphic: true
      t.belongs_to :plan_item
      t.belongs_to :plan
      t.belongs_to :place
      t.boolean :attended
      t.string :state
      t.json :extra
      t.timestamps
    end unless table_exists? :eventual_plan_attenders    

    create_table :eventual_time_items do |t|
      t.belongs_to :time_list
      t.integer :position
      t.time :start_at
      t.time :finish_at
      t.timestamps
    end unless table_exists? :eventual_time_items    

    create_table :eventual_time_lists do |t|
      t.belongs_to :organ
      t.string :name
      t.string :code
      t.string :kind
      t.integer :item_minutes
      t.integer :interval_minutes
      t.boolean :default
      t.timestamps
    end unless table_exists? :eventual_time_lists    

    create_table :markdown_posts do |t|
      t.belongs_to :git
      t.belongs_to :organ
      t.string :markdown
      t.string :title
      t.string :html
      t.string :layout
      t.string :path
      t.string :slug
      t.string :catalog_path
      t.string :oid
      t.integer :position
      t.boolean :published
      t.boolean :shared
      t.boolean :nav, comment: "是否导航菜单"
      t.datetime :last_commit_at
      t.string :target
      t.timestamps
    end unless table_exists? :markdown_posts    

    create_table :notice_notifications do |t|
      t.belongs_to :organ
      t.belongs_to :sender, polymorphic: true
      t.belongs_to :notifiable, polymorphic: true
      t.belongs_to :linked, polymorphic: true
      t.string :type
      t.string :state
      t.string :title
      t.string :body
      t.string :link
      t.datetime :sending_at
      t.datetime :read_at
      t.string :code
      t.boolean :official
      t.boolean :archived
      t.datetime :created_at, null: false
      t.integer :receiver_id
    end unless table_exists? :notice_notifications    

    create_table :notice_announcements do |t|
      t.belongs_to :organ
      t.belongs_to :publisher, polymorphic: true
      t.string :type
      t.string :title
      t.string :body
      t.string :link
      t.integer :notifications_count
      t.integer :readed_count
      t.timestamps
    end unless table_exists? :notice_announcements    

    create_table :notice_announcement_departments do |t|
      t.belongs_to :announcement
      t.belongs_to :department
      t.belongs_to :organ
      t.integer :notifications_count
      t.string :state
      t.datetime :announce_at
      t.timestamps
    end unless table_exists? :notice_announcement_departments    

    create_table :notice_announcement_job_titles do |t|
      t.belongs_to :announcement
      t.belongs_to :job_title
      t.belongs_to :department
      t.belongs_to :organ
      t.integer :notifications_count
      t.string :state
      t.datetime :announce_at
      t.timestamps
    end unless table_exists? :notice_announcement_job_titles    

    create_table :notice_announcement_organs do |t|
      t.belongs_to :announcement
      t.belongs_to :organ
      t.integer :notifications_count
      t.string :state
      t.datetime :announce_at
      t.timestamps
    end unless table_exists? :notice_announcement_organs    

    create_table :notice_announcement_user_tags do |t|
      t.belongs_to :announcement
      t.belongs_to :user_tag
      t.integer :notifications_count
      t.string :state
      t.datetime :announce_at
      t.timestamps
    end unless table_exists? :notice_announcement_user_tags    

    create_table :notice_notification_sendings do |t|
      t.belongs_to :notification
      t.string :way
      t.string :sent_to
      t.datetime :sent_at
      t.string :sent_result
      t.timestamps
    end unless table_exists? :notice_notification_sendings    

    create_table :org_members do |t|
      t.belongs_to :organ
      t.belongs_to :cache
      t.belongs_to :mock_cache
      t.belongs_to :member_inviter
      t.string :identity
      t.string :experience
      t.string :attendance_number
      t.integer :organ_root_id
      t.string :name
      t.string :number
      t.date :join_on
      t.boolean :enabled
      t.boolean :inviter
      t.boolean :owned
      t.string :state
      t.json :department_ancestors
      t.integer :pomodoro
      t.integer :maintains_count
      t.integer :promote_goods_count
      t.string :notifiable_types
      t.json :counters
      t.integer :showtime
      t.boolean :accept_email
      t.string :corp_userid
      t.timestamps
    end unless table_exists? :org_members    

    create_table :org_organs do |t|
      t.belongs_to :area
      t.belongs_to :provider
      t.belongs_to :parent
      t.belongs_to :cache
      t.belongs_to :mock_cache
      t.belongs_to :corp_user
      t.string :name
      t.string :name_short
      t.string :address
      t.string :address_short
      t.boolean :official, comment: "是否官方"
      t.boolean :joinable, comment: "是否可搜索并加入"
      t.boolean :partnership
      t.string :code
      t.string :license
      t.string :service_url, comment: "客服 url"
      t.string :provider_token
      t.json :theme_settings
      t.integer :members_count
      t.integer :children_count
      t.json :area_ancestors
      t.json :parent_ancestors
      t.json :counters
      t.string :dispatches
      t.string :dispatch
      t.string :print_note
      t.boolean :auto_purchase
      t.boolean :admin
      t.boolean :production_enabled
      t.boolean :debug_enabled
      t.integer :limit_wechat
      t.integer :limit_wechat_menu
      t.string :appid
      t.integer :desks_count
      t.time :start_at
      t.time :finish_at
      t.integer :printer_aims_count
      t.boolean :printer_online
      t.boolean :auto_prepare
      t.timestamps
    end unless table_exists? :org_organs    

    create_table :org_organ_hierarchies, id: false do |t|
      t.belongs_to :ancestor, null: false
      t.belongs_to :descendant, null: false
      t.integer :generations, null: false
      t.datetime :created_at, null: true
      t.datetime :updated_at, null: true
      t.index [:ancestor_id, :descendant_id, :generations], unique: true, name: "org/organ_anc_desc_idx"
    end unless table_exists? :org_organ_hierarchies    

    create_table :org_organ_domains do |t|
      t.belongs_to :organ
      t.string :subdomain
      t.string :domain
      t.string :host
      t.boolean :default
      t.string :beian, comment: "备案号"
      t.string :redirect_controller
      t.string :redirect_action, comment: "默认跳转"
      t.string :scheme
      t.string :kind
      t.timestamps
    end unless table_exists? :org_organ_domains    

    create_table :org_job_titles do |t|
      t.belongs_to :department
      t.belongs_to :department_root
      t.belongs_to :super_job_title
      t.integer :grade
      t.integer :super_grade
      t.string :name
      t.string :description
      t.integer :limit_member
      t.timestamps
    end unless table_exists? :org_job_titles    

    create_table :org_shortcuts do |t|
      t.belongs_to :member
      t.string :controller
      t.string :action
      t.string :business
      t.string :namespace
      t.timestamps
    end unless table_exists? :org_shortcuts    

    create_table :org_departments do |t|
      t.belongs_to :parent
      t.belongs_to :organ
      t.belongs_to :superior
      t.json :parent_ancestors
      t.string :name
      t.integer :needed_number
      t.integer :member_departments_count
      t.integer :all_member_departments_count
      t.json :superior_ancestors
      t.timestamps
    end unless table_exists? :org_departments    

    create_table :org_department_hierarchies, id: false do |t|
      t.belongs_to :ancestor, null: false
      t.belongs_to :descendant, null: false
      t.integer :generations, null: false
      t.datetime :created_at, null: true
      t.datetime :updated_at, null: true
      t.index [:ancestor_id, :descendant_id, :generations], unique: true, name: "org/department_anc_desc_idx"
    end unless table_exists? :org_department_hierarchies    

    create_table :org_department_grants do |t|
      t.belongs_to :organ
      t.belongs_to :organ_handle
      t.belongs_to :department
      t.belongs_to :job_title
      t.timestamps
    end unless table_exists? :org_department_grants    

    create_table :org_job_transfers do |t|
      t.belongs_to :member
      t.belongs_to :to_department
      t.belongs_to :to_job_title
      t.belongs_to :from_department
      t.belongs_to :from_job_title
      t.string :state
      t.date :transfer_on
      t.string :reason_note
      t.timestamps
    end unless table_exists? :org_job_transfers    

    create_table :org_member_departments do |t|
      t.belongs_to :member
      t.belongs_to :department
      t.belongs_to :job_title
      t.json :department_ancestors
      t.integer :department_root_id
      t.integer :superior_id
      t.integer :grade
      t.timestamps
    end unless table_exists? :org_member_departments    

    create_table :org_organ_handles do |t|
      t.string :record_class
      t.string :record_column
      t.string :name
      t.string :description
      t.timestamps
    end unless table_exists? :org_organ_handles    

    create_table :org_resigns do |t|
      t.belongs_to :member
      t.date :leave_on
      t.string :reason_note
      t.string :handover_note
      t.string :comment
      t.string :state
      t.timestamps
    end unless table_exists? :org_resigns    

    create_table :org_resign_reasons do |t|
      t.string :name
      t.integer :position
      t.integer :resigns_count
      t.timestamps
    end unless table_exists? :org_resign_reasons    

    create_table :org_resign_references do |t|
      t.belongs_to :resign
      t.belongs_to :resign_reason
      t.timestamps
    end unless table_exists? :org_resign_references    

    create_table :org_super_job_titles do |t|
      t.belongs_to :organ
      t.integer :grade
      t.string :name
      t.string :description
      t.timestamps
    end unless table_exists? :org_super_job_titles    

    create_table :org_supports do |t|
      t.belongs_to :member
      t.belongs_to :department
      t.belongs_to :organ
      t.belongs_to :supporter
      t.string :name
      t.integer :grade
      t.string :code
      t.json :department_ancestors
      t.timestamps
    end unless table_exists? :org_supports    

    create_table :org_tutorials do |t|
      t.belongs_to :member
      t.belongs_to :tutor
      t.string :state
      t.string :accepted_status
      t.string :verified
      t.string :kind
      t.date :start_on
      t.date :finish_on
      t.string :performance
      t.integer :allowance
      t.string :note
      t.string :comment
      t.timestamps
    end unless table_exists? :org_tutorials    

    create_table :trade_items do |t|
      t.belongs_to :organ
      t.belongs_to :user
      t.belongs_to :member
      t.belongs_to :member_organ
      t.belongs_to :address
      t.belongs_to :operator
      t.belongs_to :from_station
      t.belongs_to :from_address
      t.belongs_to :provide
      t.belongs_to :good, polymorphic: true
      t.belongs_to :current_cart
      t.belongs_to :order
      t.belongs_to :source
      t.belongs_to :unit
      t.belongs_to :scene
      t.belongs_to :purchase, polymorphic: true
      t.belongs_to :desk
      t.belongs_to :station
      t.belongs_to :client
      t.belongs_to :contact
      t.belongs_to :agent
      t.string :uuid
      t.integer :collect_id
      t.string :good_name
      t.decimal :number, comment: "数量"
      t.decimal :done_number, comment: "已达成交易数量"
      t.virtual :rest_number, type: :decimal, as: "number - done_number", stored: true
      t.integer :weight, comment: "重量"
      t.integer :volume, comment: "体积"
      t.string :vip_code
      t.decimal :single_price, comment: "一份产品的价格"
      t.decimal :additional_amount, comment: "附加服务价格汇总"
      t.decimal :reduced_amount, comment: "已优惠的价格"
      t.decimal :amount, comment: "合计份数之后的价格，商品原价"
      t.json :wallet_amount
      t.decimal :advance_amount, comment: "预付款"
      t.datetime :expire_at
      t.string :note
      t.json :extra
      t.json :purchase_res
      t.integer :holds_count
      t.integer :purchase_items_count
      t.string :scope, comment: "用于 cart 关联"
      t.string :status
      t.string :delivery_status
      t.string :dispatch
      t.string :aim
      t.string :job_id
      t.date :produce_on, comment: "对接生产管理"
      t.string :purchase_status
      t.timestamps
    end unless table_exists? :trade_items    

    create_table :trade_orders do |t|
      t.belongs_to :organ
      t.belongs_to :user
      t.belongs_to :member
      t.belongs_to :member_organ
      t.belongs_to :address
      t.belongs_to :operator
      t.belongs_to :from_user
      t.belongs_to :from_member
      t.belongs_to :from_member_organ
      t.belongs_to :from_address
      t.belongs_to :from_station
      t.belongs_to :produce_plan
      t.belongs_to :provide
      t.belongs_to :current_cart
      t.belongs_to :payment_strategy
      t.belongs_to :client
      t.belongs_to :contact
      t.belongs_to :agent
      t.belongs_to :desk
      t.belongs_to :station
      t.decimal :item_amount
      t.decimal :overall_additional_amount
      t.decimal :overall_reduced_amount
      t.decimal :original_amount, comment: "原价，应用优惠之前的价格"
      t.decimal :amount
      t.decimal :advance_amount
      t.json :extra
      t.integer :lock_version
      t.string :uuid
      t.string :note
      t.datetime :expire_at
      t.integer :serial_number
      t.string :currency
      t.integer :deposit_ratio, comment: "最小预付比例"
      t.integer :items_count
      t.integer :payment_orders_count
      t.datetime :pay_deadline_at
      t.boolean :pay_auto
      t.decimal :adjust_amount
      t.decimal :received_amount
      t.decimal :refunded_amount
      t.decimal :unreceived_amount
      t.decimal :payable_amount
      t.decimal :verifying_amount, comment: "待核销金额"
      t.datetime :paid_at
      t.datetime :created_at
      t.string :aim
      t.string :generate_mode
      t.string :state
      t.string :payment_status
      t.json :print_info
    end unless table_exists? :trade_orders    

    create_table :trade_payments do |t|
      t.belongs_to :organ
      t.belongs_to :user
      t.belongs_to :operator, polymorphic: true
      t.belongs_to :payment_method
      t.belongs_to :wallet
      t.string :appid
      t.integer :payment_id, comment: "for paypal"
      t.string :type
      t.string :payment_uuid
      t.string :pay_status, comment: "记录来自服务商的状态"
      t.string :currency
      t.decimal :total_amount
      t.decimal :orders_amount, comment: "订单金额汇总"
      t.decimal :checked_amount, comment: "实际支付汇总"
      t.decimal :adjust_amount
      t.decimal :fee_amount
      t.decimal :refunded_amount
      t.decimal :income_amount, comment: "实际到账"
      t.string :notify_type
      t.datetime :notified_at
      t.string :seller_identifier
      t.string :buyer_identifier
      t.string :buyer_name
      t.string :buyer_bank
      t.string :comment
      t.boolean :verified, comment: "是否已确认收款"
      t.integer :lock_version
      t.json :extra
      t.json :extra_params
      t.integer :payment_orders_count
      t.integer :refunds_count
      t.string :state
      t.string :pay_state
      t.json :print_info
      t.timestamps
    end unless table_exists? :trade_payments    

    create_table :trade_payment_methods do |t|
      t.belongs_to :creator
      t.string :type
      t.string :account_name
      t.string :account_num
      t.string :bank
      t.boolean :verified
      t.boolean :myself
      t.json :extra
      t.timestamps
    end unless table_exists? :trade_payment_methods    

    create_table :trade_payouts do |t|
      t.belongs_to :wallet
      t.belongs_to :operator
      t.belongs_to :payable, polymorphic: true
      t.string :payout_uuid
      t.string :type
      t.decimal :requested_amount
      t.decimal :actual_amount
      t.datetime :paid_at
      t.boolean :advance
      t.string :account_bank
      t.string :account_name
      t.string :account_num
      t.string :state
      t.timestamps
    end unless table_exists? :trade_payouts    

    create_table :trade_promote_charges do |t|
      t.belongs_to :promote
      t.decimal :min
      t.decimal :max
      t.decimal :filter_min
      t.decimal :filter_max
      t.boolean :contain_min
      t.boolean :contain_max
      t.decimal :parameter
      t.json :wallet_price
      t.decimal :base_price
      t.json :wallet_base_price
      t.json :extra
      t.string :type
      t.timestamps
    end unless table_exists? :trade_promote_charges    

    create_table :trade_refunds do |t|
      t.belongs_to :operator
      t.belongs_to :payment
      t.belongs_to :wallet
      t.string :type
      t.string :currency
      t.decimal :total_amount
      t.string :buyer_identifier
      t.string :comment
      t.datetime :refunded_at
      t.string :reason
      t.string :refund_uuid
      t.json :response
      t.string :state
      t.timestamps
    end unless table_exists? :trade_refunds    

    create_table :trade_wallets do |t|
      t.belongs_to :organ
      t.belongs_to :user
      t.belongs_to :member
      t.belongs_to :member_organ
      t.belongs_to :wallet_template
      t.belongs_to :client
      t.belongs_to :contact
      t.belongs_to :agent
      t.decimal :withdrawable_amount, comment: "可提现的额度"
      t.string :account_bank
      t.string :account_name
      t.string :account_number
      t.string :type
      t.string :name
      t.string :code
      t.decimal :amount
      t.decimal :limit, comment: "支付限额"
      t.decimal :adjust_amount, comment: "用于矫正计算"
      t.decimal :frozen_amount, comment: "支出：冻结金额"
      t.decimal :payout_amount, comment: "支出：提现"
      t.decimal :payment_amount, comment: "支出：钱包支付"
      t.decimal :refunded_amount, comment: "收入：退款"
      t.decimal :advances_amount, comment: "收入：主动充值"
      t.decimal :sells_amount, comment: "收入：交易入账"
      t.decimal :income_amount
      t.decimal :expense_amount
      t.boolean :enabled
      t.integer :lock_version
      t.timestamps
    end unless table_exists? :trade_wallets    

    create_table :trade_wallet_templates do |t|
      t.belongs_to :organ
      t.string :name
      t.string :description
      t.string :unit_name
      t.string :rate, comment: "相对于默认货币的比率"
      t.string :code
      t.string :platform
      t.boolean :enabled
      t.boolean :hot
      t.string :unit
      t.integer :digit, comment: "精确到小数点后几位"
      t.decimal :limit
      t.decimal :prepay_min
      t.decimal :prepay_max
      t.datetime :expire_min
      t.datetime :expire_max
      t.integer :wallets_count
      t.integer :wallet_prepayments_count
      t.timestamps
    end unless table_exists? :trade_wallet_templates    

    create_table :trade_cards do |t|
      t.belongs_to :organ
      t.belongs_to :user
      t.belongs_to :member
      t.belongs_to :member_organ
      t.belongs_to :card_template
      t.belongs_to :agency
      t.belongs_to :client
      t.belongs_to :contact
      t.belongs_to :agent
      t.string :card_uuid
      t.datetime :effect_at
      t.datetime :expire_at
      t.boolean :temporary, comment: "在购物车勾选临时生效"
      t.integer :lock_version
      t.timestamps
    end unless table_exists? :trade_cards    

    create_table :trade_card_templates do |t|
      t.belongs_to :organ
      t.belongs_to :promote
      t.belongs_to :parent
      t.string :name
      t.string :description
      t.string :text_color
      t.integer :cards_count
      t.string :code
      t.integer :grade, comment: "会员级别"
      t.boolean :enabled
      t.timestamps
    end unless table_exists? :trade_card_templates    

    create_table :trade_card_prepayments do |t|
      t.belongs_to :organ
      t.belongs_to :user
      t.belongs_to :member
      t.belongs_to :member_organ
      t.belongs_to :card_template
      t.string :token
      t.integer :days
      t.integer :months
      t.integer :years
      t.datetime :expire_at
      t.datetime :used_at
      t.boolean :activated
      t.timestamps
    end unless table_exists? :trade_card_prepayments    

    create_table :trade_carts do |t|
      t.belongs_to :organ
      t.belongs_to :user
      t.belongs_to :member
      t.belongs_to :member_organ
      t.belongs_to :address
      t.belongs_to :payment_strategy
      t.belongs_to :client
      t.belongs_to :contact
      t.belongs_to :agent
      t.belongs_to :desk
      t.belongs_to :station
      t.decimal :item_amount
      t.decimal :overall_additional_amount
      t.decimal :overall_reduced_amount
      t.decimal :original_amount, comment: "原价，应用优惠之前的价格"
      t.decimal :amount
      t.decimal :advance_amount
      t.json :extra
      t.integer :lock_version
      t.string :good_type
      t.decimal :retail_price, comment: "汇总：原价"
      t.decimal :discount_price, comment: "汇总：优惠"
      t.decimal :bulk_price
      t.decimal :total_quantity
      t.integer :deposit_ratio, comment: "最小预付比例"
      t.boolean :auto, comment: "自动下单"
      t.boolean :fresh
      t.boolean :purchasable
      t.integer :items_count
      t.string :scope
      t.string :aim
      t.timestamps
    end unless table_exists? :trade_carts    

    create_table :trade_item_counter_caches do |t|
      t.belongs_to :organ
      t.date :begin_on
      t.date :end_on
      t.string :note
      t.integer :count
      t.json :values
      t.date :today
      t.string :today_begin_id
      t.integer :version
      t.integer :counter_years_count
      t.integer :counter_months_count
      t.integer :counter_days_count
      t.string :status
      t.timestamps
    end unless table_exists? :trade_item_counter_caches    

    create_table :trade_order_counter_caches do |t|
      t.belongs_to :organ
      t.date :begin_on
      t.date :end_on
      t.string :note
      t.integer :count
      t.json :values
      t.date :today
      t.string :today_begin_id
      t.integer :version
      t.integer :counter_years_count
      t.integer :counter_months_count
      t.integer :counter_days_count
      t.json :state
      t.string :payment_status
      t.integer :agent_id
      t.timestamps
    end unless table_exists? :trade_order_counter_caches    

    create_table :trade_payment_orders do |t|
      t.belongs_to :order
      t.belongs_to :payment
      t.belongs_to :wallet
      t.decimal :payment_amount
      t.decimal :order_amount
      t.string :batch_no
      t.string :kind
      t.string :state
      t.timestamps
    end unless table_exists? :trade_payment_orders    

    create_table :trade_promotes do |t|
      t.belongs_to :organ
      t.belongs_to :deal, polymorphic: true
      t.string :name
      t.string :short_name
      t.string :code
      t.string :unit_code
      t.string :description
      t.string :metering
      t.boolean :editable, comment: "是否可更改价格"
      t.json :extra
      t.integer :sequence
      t.timestamps
    end unless table_exists? :trade_promotes    

    create_table :trade_promote_goods do |t|
      t.belongs_to :organ
      t.belongs_to :user
      t.belongs_to :member
      t.belongs_to :member_organ
      t.belongs_to :card_template
      t.belongs_to :card
      t.belongs_to :promote
      t.belongs_to :taxon
      t.belongs_to :part
      t.belongs_to :good, polymorphic: true
      t.belongs_to :client
      t.belongs_to :contact
      t.belongs_to :agent
      t.string :status
      t.datetime :effect_at
      t.datetime :expire_at
      t.integer :item_promotes_count
      t.string :identity
      t.integer :use_limit
      t.virtual :over_limit, type: :boolean, as: "item_promotes_count >= use_limit", stored: true
      t.integer :blacklists_count
      t.string :aim
      t.timestamps
    end unless table_exists? :trade_promote_goods    

    create_table :trade_refund_orders do |t|
      t.belongs_to :order
      t.belongs_to :payment
      t.belongs_to :refund
      t.decimal :payment_amount
      t.decimal :order_amount, comment: "对应的订单金额"
      t.string :state
      t.timestamps
    end unless table_exists? :trade_refund_orders    

    create_table :trade_wallet_advances do |t|
      t.belongs_to :wallet
      t.belongs_to :advance
      t.belongs_to :item
      t.belongs_to :wallet_prepayment
      t.decimal :price
      t.decimal :amount
      t.decimal :used_amount
      t.decimal :remaining_amount
      t.string :note
      t.datetime :expire_at
      t.string :kind
      t.string :state
      t.decimal :total
      t.timestamps
    end unless table_exists? :trade_wallet_advances    

    create_table :trade_wallet_goods do |t|
      t.belongs_to :wallet_template
      t.string :wallet_code
      t.string :good_type
      t.decimal :ratio
      t.timestamps
    end unless table_exists? :trade_wallet_goods    

    create_table :trade_wallet_logs do |t|
      t.belongs_to :operator
      t.belongs_to :wallet
      t.belongs_to :wallet_advance
      t.belongs_to :wallet_payment
      t.belongs_to :source, polymorphic: true
      t.string :title
      t.string :tag_str
      t.decimal :amount
      t.timestamps
    end unless table_exists? :trade_wallet_logs    

    create_table :trade_wallet_prepayments do |t|
      t.belongs_to :wallet_template
      t.string :token
      t.string :secret
      t.decimal :amount
      t.datetime :expire_at
      t.datetime :used_at
      t.boolean :lawful
      t.timestamps
    end unless table_exists? :trade_wallet_prepayments    

    create_table :trade_additions do |t|
      t.belongs_to :organ
      t.belongs_to :deal, polymorphic: true
      t.string :name
      t.string :short_name
      t.string :code
      t.string :unit_code
      t.string :description
      t.string :metering
      t.boolean :editable, comment: "是否可更改价格"
      t.boolean :verified
      t.json :extra
      t.timestamps
    end unless table_exists? :trade_additions    

    create_table :trade_addition_charges do |t|
      t.belongs_to :addition
      t.decimal :min
      t.decimal :max
      t.decimal :filter_min
      t.decimal :filter_max
      t.boolean :contain_min
      t.boolean :contain_max
      t.decimal :parameter
      t.json :wallet_price
      t.decimal :base_price
      t.json :wallet_base_price
      t.json :extra
      t.timestamps
    end unless table_exists? :trade_addition_charges    

    create_table :trade_advances do |t|
      t.belongs_to :organ
      t.belongs_to :wallet_template
      t.belongs_to :card_template
      t.string :name
      t.decimal :price
      t.decimal :advance_price
      t.json :card_price
      t.json :wallet_price
      t.json :extra
      t.string :unit
      t.decimal :quantity
      t.decimal :unified_quantity
      t.decimal :invest_ratio, comment: "抽成比例"
      t.string :good_type
      t.decimal :step, comment: "Item Number Step"
      t.decimal :amount
      t.string :apple_product_id, comment: "For 苹果应用内支付"
      t.boolean :open, comment: "是否开卡充值（首充）"
      t.boolean :lawful, comment: "是否法币"
      t.boolean :enabled
      t.timestamps
    end unless table_exists? :trade_advances    

    create_table :trade_card_purchases do |t|
      t.belongs_to :card
      t.belongs_to :purchase
      t.belongs_to :item
      t.belongs_to :card_prepayment
      t.decimal :price
      t.integer :days
      t.integer :months
      t.integer :years
      t.string :note
      t.datetime :last_expire_at
      t.string :kind
      t.string :state
      t.timestamps
    end unless table_exists? :trade_card_purchases    

    create_table :trade_cart_promotes do |t|
      t.belongs_to :organ
      t.belongs_to :cart
      t.belongs_to :order
      t.belongs_to :promote
      t.belongs_to :promote_charge
      t.string :promote_name
      t.integer :sequence
      t.decimal :value
      t.decimal :original_amount, comment: "初始价格"
      t.decimal :based_amount, comment: "基于此价格计算，默认为 item 的 amount，与sequence有关"
      t.decimal :computed_amount, comment: "计算出的价格"
      t.json :unit_prices
      t.decimal :amount, comment: "默认等于 computed_amount，如果客服人员修改过价格后，则 amount 会发生变化"
      t.string :note, comment: "备注"
      t.boolean :edited, comment: "是否被客服改过价"
      t.string :status
      t.timestamps
    end unless table_exists? :trade_cart_promotes    

    create_table :trade_deliveries do |t|
      t.belongs_to :user
      t.belongs_to :member
      t.belongs_to :member_organ
      t.belongs_to :organ
      t.belongs_to :scene
      t.belongs_to :order
      t.belongs_to :client
      t.belongs_to :contact
      t.belongs_to :agent
      t.boolean :fetch_oneself, comment: "自取"
      t.datetime :fetch_start_at
      t.datetime :fetch_finish_at
      t.date :produce_on, comment: "对接生产管理"
      t.string :state
      t.timestamps
    end unless table_exists? :trade_deliveries    

    create_table :trade_exchange_rates do |t|
      t.string :from
      t.string :to
      t.decimal :rate
      t.timestamps
    end unless table_exists? :trade_exchange_rates    

    create_table :trade_holds do |t|
      t.belongs_to :user
      t.belongs_to :member
      t.belongs_to :member_organ
      t.belongs_to :item
      t.belongs_to :rentable, polymorphic: true
      t.decimal :number
      t.date :produce_on
      t.datetime :rent_start_at
      t.datetime :rent_finish_at, comment: "实际结束时间"
      t.datetime :rent_present_finish_at, comment: "周期性计费时间"
      t.datetime :rent_estimate_finish_at, comment: "预估结束时间"
      t.integer :rent_duration
      t.integer :rent_estimate_duration
      t.decimal :amount, comment: "价格小计"
      t.json :wallet_amount
      t.decimal :estimate_amount
      t.json :estimate_wallet_amount
      t.decimal :invest_amount, comment: "投资分成"
      t.json :extra
      t.string :job_id
      t.string :status
      t.timestamps
    end unless table_exists? :trade_holds    

    create_table :trade_item_promotes do |t|
      t.belongs_to :item
      t.belongs_to :promote_good
      t.belongs_to :promote
      t.belongs_to :promote_charge
      t.string :promote_name
      t.decimal :value
      t.decimal :amount
      t.decimal :original_amount
      t.decimal :unit_price
      t.string :status
      t.timestamps
    end unless table_exists? :trade_item_promotes    

    create_table :trade_payment_counter_caches do |t|
      t.belongs_to :organ
      t.date :begin_on
      t.date :end_on
      t.string :note
      t.integer :count
      t.json :values
      t.date :today
      t.string :today_begin_id
      t.integer :version
      t.integer :counter_years_count
      t.integer :counter_months_count
      t.integer :counter_days_count
      t.string :state
      t.string :pay_state
      t.timestamps
    end unless table_exists? :trade_payment_counter_caches    

    create_table :trade_payment_references do |t|
      t.belongs_to :organ
      t.belongs_to :user
      t.belongs_to :member
      t.belongs_to :member_organ
      t.belongs_to :payment_method
      t.string :state
      t.timestamps
    end unless table_exists? :trade_payment_references    

    create_table :trade_payment_strategies do |t|
      t.belongs_to :organ
      t.string :name
      t.integer :period, comment: "可延期时间，单位天"
      t.boolean :from_pay
      t.string :strategy
      t.timestamps
    end unless table_exists? :trade_payment_strategies    

    create_table :trade_privileges do |t|
      t.belongs_to :card_template
      t.belongs_to :promote
      t.string :name
      t.integer :amount, comment: "额度"
      t.decimal :price, comment: "价格"
      t.string :code
      t.integer :position
      t.timestamps
    end unless table_exists? :trade_privileges    

    create_table :trade_promote_extras do |t|
      t.belongs_to :promote
      t.string :extra_name
      t.string :column_name
      t.timestamps
    end unless table_exists? :trade_promote_extras    

    create_table :trade_purchases do |t|
      t.belongs_to :card_template
      t.string :name
      t.decimal :price
      t.decimal :advance_price
      t.json :card_price
      t.json :wallet_price
      t.json :extra
      t.string :unit
      t.decimal :quantity
      t.decimal :unified_quantity
      t.decimal :invest_ratio, comment: "抽成比例"
      t.string :good_type
      t.decimal :step, comment: "Item Number Step"
      t.string :title
      t.string :note
      t.integer :years
      t.integer :months
      t.integer :days
      t.boolean :default
      t.timestamps
    end unless table_exists? :trade_purchases    

    create_table :trade_rent_charges do |t|
      t.belongs_to :rentable, polymorphic: true
      t.integer :min
      t.integer :max
      t.integer :filter_min
      t.integer :filter_max
      t.boolean :contain_min
      t.boolean :contain_max
      t.decimal :parameter
      t.json :wallet_price
      t.decimal :base_price
      t.json :wallet_base_price
      t.json :extra
      t.timestamps
    end unless table_exists? :trade_rent_charges    

    create_table :trade_units do |t|
      t.boolean :default
      t.decimal :rate, comment: "相对于默认单位的计算比率"
      t.string :name
      t.string :code
      t.string :metering
      t.timestamps
    end unless table_exists? :trade_units    

    create_table :trade_wallet_frozens do |t|
      t.belongs_to :operator
      t.belongs_to :wallet
      t.belongs_to :wallet_advance
      t.belongs_to :item
      t.decimal :amount
      t.string :note
      t.string :state
      t.timestamps
    end unless table_exists? :trade_wallet_frozens    

    create_table :trade_wallet_sells do |t|
      t.belongs_to :operator
      t.belongs_to :wallet
      t.belongs_to :item
      t.belongs_to :selled, polymorphic: true
      t.decimal :amount
      t.string :note
      t.string :state
      t.timestamps
    end unless table_exists? :trade_wallet_sells    

    create_table :ship_addresses do |t|
      t.belongs_to :area
      t.belongs_to :organ
      t.belongs_to :user
      t.belongs_to :member
      t.belongs_to :member_organ
      t.belongs_to :station
      t.belongs_to :client
      t.belongs_to :contact
      t.belongs_to :agent
      t.string :name
      t.string :detail
      t.string :contact_person
      t.string :tel
      t.string :post_code
      t.string :source
      t.string :cached_key
      t.boolean :principal
      t.integer :pending_count, comment: "待发货"
      t.json :area_ancestors
      t.string :floor, comment: "楼层"
      t.string :room, comment: "房间号"
      t.timestamps
    end unless table_exists? :ship_addresses    

    create_table :crm_clients do |t|
      t.belongs_to :parent
      t.belongs_to :organ
      t.belongs_to :client_organ
      t.json :parent_ancestors
      t.string :name
      t.json :settings
      t.integer :wallets_count
      t.integer :cards_count
      t.integer :orders_count
      t.integer :addresses_count
      t.integer :items_count
      t.integer :carts_count
      t.timestamps
    end unless table_exists? :crm_clients    

    create_table :crm_client_hierarchies, id: false do |t|
      t.belongs_to :ancestor, null: false
      t.belongs_to :descendant, null: false
      t.integer :generations, null: false
      t.datetime :created_at, null: true
      t.datetime :updated_at, null: true
      t.index [:ancestor_id, :descendant_id, :generations], unique: true, name: "crm/client_anc_desc_idx"
    end unless table_exists? :crm_client_hierarchies    

    create_table :crm_contacts do |t|
      t.belongs_to :organ
      t.belongs_to :client_member
      t.belongs_to :client_user
      t.belongs_to :client
      t.string :name
      t.string :identity
      t.json :extra
      t.boolean :default
      t.integer :wallets_count
      t.integer :cards_count
      t.integer :orders_count
      t.integer :addresses_count
      t.integer :items_count
      t.integer :carts_count
      t.string :corpid
      t.string :external_userid
      t.string :position
      t.string :avatar_url
      t.string :corp_name
      t.string :corp_full_name
      t.string :external_type
      t.string :unionid
      t.string :wechat_openid
      t.timestamps
    end unless table_exists? :crm_contacts    

    create_table :crm_maintains do |t|
      t.belongs_to :organ
      t.belongs_to :member
      t.belongs_to :task_template
      t.belongs_to :client
      t.belongs_to :contact
      t.belongs_to :agent, polymorphic: true
      t.belongs_to :agency
      t.belongs_to :maintain_source
      t.belongs_to :upstream
      t.belongs_to :original
      t.string :remark
      t.integer :position
      t.string :state
      t.boolean :vendor
      t.string :type
      t.string :description
      t.string :oper_userid
      t.string :add_way
      t.string :external_userid
      t.string :pending_id
      t.json :remark_mobiles
      t.timestamps
    end unless table_exists? :crm_maintains    

    create_table :crm_agencies do |t|
      t.belongs_to :agent, polymorphic: true
      t.belongs_to :client, polymorphic: true
      t.string :relation
      t.decimal :commission_ratio, comment: "交易时抽成比例"
      t.string :note, comment: "备注"
      t.timestamps
    end unless table_exists? :crm_agencies    

    create_table :crm_maintain_sources do |t|
      t.belongs_to :organ
      t.belongs_to :source
      t.string :name
      t.integer :maintains_count
      t.timestamps
    end unless table_exists? :crm_maintain_sources    

    create_table :crm_maintain_tags do |t|
      t.belongs_to :organ
      t.belongs_to :tag
      t.string :name
      t.string :logged_type
      t.string :entity_column
      t.string :entity_value
      t.integer :sequence
      t.boolean :manual
      t.string :color
      t.integer :notes_count
      t.timestamps
    end unless table_exists? :crm_maintain_tags    

    create_table :crm_notes do |t|
      t.belongs_to :member
      t.belongs_to :client
      t.belongs_to :contact
      t.belongs_to :logged, polymorphic: true
      t.belongs_to :maintain_tag
      t.string :content
      t.string :tag_str
      t.integer :tag_sequence
      t.json :extra
      t.timestamps
    end unless table_exists? :crm_notes    

    create_table :crm_qrcodes do |t|
      t.belongs_to :source
      t.integer :margin_x
      t.integer :margin_y
      t.integer :fixed_width
      t.string :align
      t.timestamps
    end unless table_exists? :crm_qrcodes    

    create_table :crm_sources do |t|
      t.belongs_to :parent
      t.string :name
      t.boolean :materialize
      t.integer :fixed_width
      t.json :parent_ancestors
      t.decimal :price
      t.decimal :advance_price
      t.json :card_price
      t.json :wallet_price
      t.json :extra
      t.string :unit
      t.decimal :quantity
      t.decimal :unified_quantity
      t.decimal :invest_ratio, comment: "抽成比例"
      t.string :good_type
      t.decimal :step, comment: "Item Number Step"
      t.timestamps
    end unless table_exists? :crm_sources    

    create_table :crm_source_hierarchies, id: false do |t|
      t.belongs_to :ancestor, null: false
      t.belongs_to :descendant, null: false
      t.integer :generations, null: false
      t.datetime :created_at, null: true
      t.datetime :updated_at, null: true
      t.index [:ancestor_id, :descendant_id, :generations], unique: true, name: "crm/source_anc_desc_idx"
    end unless table_exists? :crm_source_hierarchies    

    create_table :crm_source_contacts do |t|
      t.belongs_to :organ
      t.belongs_to :maintain_source
      t.belongs_to :source
      t.belongs_to :contact
      t.belongs_to :trade_item
      t.timestamps
    end unless table_exists? :crm_source_contacts    

    create_table :crm_tags do |t|
      t.string :name
      t.string :logged_type
      t.string :entity_column
      t.string :entity_value
      t.string :color
      t.integer :sequence
      t.timestamps
    end unless table_exists? :crm_tags    

    create_table :crm_texts do |t|
      t.belongs_to :source
      t.string :note
      t.integer :margin_x
      t.integer :margin_y
      t.string :font
      t.string :align
      t.timestamps
    end unless table_exists? :crm_texts    

    create_table :factory_production_plans do |t|
      t.belongs_to :organ
      t.belongs_to :station
      t.belongs_to :production
      t.belongs_to :product
      t.belongs_to :scene
      t.datetime :start_at
      t.datetime :finish_at
      t.date :produce_on
      t.string :state
      t.integer :planned_count
      t.integer :production_items_count
      t.boolean :specialty, comment: "主推"
      t.integer :trade_items_count
      t.timestamps
    end unless table_exists? :factory_production_plans    

    create_table :factory_produce_plans do |t|
      t.belongs_to :organ
      t.belongs_to :scene
      t.string :title
      t.date :produce_on
      t.integer :serial_number
      t.datetime :book_finish_at
      t.datetime :book_start_at
      t.integer :production_plans_count
      t.string :state
      t.timestamps
    end unless table_exists? :factory_produce_plans    

    create_table :factory_components do |t|
      t.belongs_to :part_taxon
      t.belongs_to :taxon
      t.belongs_to :product
      t.string :type
      t.string :name
      t.integer :min_select
      t.integer :max_select
      t.boolean :multiple
      t.integer :component_parts_count
      t.timestamps
    end unless table_exists? :factory_components    

    create_table :factory_taxons do |t|
      t.belongs_to :parent
      t.belongs_to :organ
      t.belongs_to :factory_taxon
      t.belongs_to :scene
      t.json :parent_ancestors
      t.string :name
      t.integer :position
      t.boolean :enabled
      t.boolean :countable, comment: "可盘点"
      t.boolean :customizable, comment: "可定制"
      t.boolean :nav, comment: "单独分类"
      t.integer :products_count
      t.integer :provides_count
      t.integer :taxon_components_count
      t.timestamps
    end unless table_exists? :factory_taxons    

    create_table :factory_taxon_hierarchies, id: false do |t|
      t.belongs_to :ancestor, null: false
      t.belongs_to :descendant, null: false
      t.integer :generations, null: false
      t.datetime :created_at, null: true
      t.datetime :updated_at, null: true
      t.index [:ancestor_id, :descendant_id, :generations], unique: true, name: "factory/taxon_anc_desc_idx"
    end unless table_exists? :factory_taxon_hierarchies    

    create_table :factory_barcodes do |t|
      t.belongs_to :unit
      t.belongs_to :brand
      t.string :gtin
      t.string :name
      t.string :spec
      t.string :brand_name
      t.string :unit_name
      t.string :supplier
      t.string :made_in
      t.decimal :price
      t.timestamps
      t.index :gtin, unique: true
    end unless table_exists? :factory_barcodes    

    create_table :factory_brands do |t|
      t.belongs_to :organ
      t.string :name
      t.string :code
      t.integer :products_count
      t.timestamps
    end unless table_exists? :factory_brands    

    create_table :factory_component_parts do |t|
      t.belongs_to :component
      t.belongs_to :taxon
      t.belongs_to :product
      t.belongs_to :part
      t.boolean :default
      t.integer :min
      t.integer :max
      t.timestamps
    end unless table_exists? :factory_component_parts    

    create_table :factory_factory_providers do |t|
      t.belongs_to :factory_taxon
      t.belongs_to :provider
      t.timestamps
    end unless table_exists? :factory_factory_providers    

    create_table :factory_factory_taxons do |t|
      t.belongs_to :scene
      t.string :name
      t.integer :position
      t.integer :factory_providers_count
      t.timestamps
    end unless table_exists? :factory_factory_taxons    

    create_table :factory_fits do |t|
      t.belongs_to :product
      t.belongs_to :production
      t.belongs_to :part_brand
      t.belongs_to :part_serial
      t.belongs_to :part_product
      t.belongs_to :part_production
      t.string :grade
      t.timestamps
    end unless table_exists? :factory_fits    

    create_table :factory_products do |t|
      t.belongs_to :organ
      t.belongs_to :unifier
      t.belongs_to :factory_taxon
      t.belongs_to :taxon
      t.belongs_to :brand
      t.string :name
      t.string :description
      t.string :qr_prefix
      t.string :spu
      t.boolean :published
      t.boolean :specialty
      t.decimal :base_price
      t.integer :order_items_count
      t.integer :productions_count
      t.integer :product_parts_count
      t.integer :fits_count
      t.integer :position
      t.decimal :profit_margin
      t.decimal :min_price
      t.decimal :max_price
      t.boolean :enable_reorder, comment: "在某些场景下（如大批量数据导入），不需要同步"
      t.json :taxon_ancestors
      t.timestamps
    end unless table_exists? :factory_products    

    create_table :factory_part_plans do |t|
      t.belongs_to :part
      t.belongs_to :product
      t.belongs_to :production
      t.datetime :start_at
      t.datetime :finish_at
      t.string :state
      t.integer :purchased_count
      t.integer :received_count
      t.timestamps
    end unless table_exists? :factory_part_plans    

    create_table :factory_produces do |t|
      t.string :name
      t.string :content
      t.timestamps
    end unless table_exists? :factory_produces    

    create_table :factory_product_provides do |t|
      t.belongs_to :organ
      t.belongs_to :upstream_product
      t.belongs_to :provide
      t.belongs_to :product
      t.boolean :default
      t.string :ref, comment: "用于数据迁移"
      t.timestamps
    end unless table_exists? :factory_product_provides    

    create_table :factory_provides do |t|
      t.belongs_to :organ
      t.belongs_to :provider
      t.belongs_to :factory_provider
      t.string :name
      t.string :invite_token
      t.integer :product_provides_count
      t.timestamps
    end unless table_exists? :factory_provides    

    create_table :factory_productions do |t|
      t.belongs_to :organ
      t.belongs_to :product
      t.belongs_to :product_host
      t.belongs_to :taxon
      t.belongs_to :factory_taxon
      t.string :name
      t.string :word, comment: "搜索关键词"
      t.string :sku
      t.string :spu
      t.string :qr_code
      t.decimal :price
      t.decimal :cost_price, comment: "成本价"
      t.decimal :profit_price, comment: "利润"
      t.string :str_part_ids
      t.boolean :default
      t.boolean :enabled, comment: "是否上架，注意空值是有意义的，当随着 SPU 下架则设置为空值，上架设置为True"
      t.boolean :automatic
      t.boolean :presell, comment: "预售"
      t.boolean :hot, comment: "推荐"
      t.string :link
      t.integer :position
      t.decimal :stock
      t.json :last_stock_log
      t.string :state
      t.decimal :advance_price
      t.json :card_price
      t.json :wallet_price
      t.json :extra
      t.string :unit
      t.decimal :quantity
      t.decimal :unified_quantity
      t.decimal :invest_ratio, comment: "抽成比例"
      t.string :good_type
      t.decimal :step, comment: "Item Number Step"
      t.integer :rent_charges_count
      t.string :rent_unit
      t.timestamps
    end unless table_exists? :factory_productions    

    create_table :factory_production_items do |t|
      t.belongs_to :production
      t.belongs_to :product_item
      t.belongs_to :grid
      t.belongs_to :room
      t.belongs_to :building
      t.belongs_to :station
      t.string :code
      t.decimal :amount
      t.datetime :came_at
      t.string :state
      t.timestamps
    end unless table_exists? :factory_production_items    

    create_table :factory_production_parts do |t|
      t.belongs_to :part_taxon
      t.belongs_to :product
      t.belongs_to :production
      t.belongs_to :part
      t.belongs_to :component
      t.integer :number
      t.timestamps
    end unless table_exists? :factory_production_parts    

    create_table :factory_production_provides do |t|
      t.belongs_to :organ
      t.belongs_to :provider
      t.belongs_to :provide
      t.belongs_to :taxon
      t.belongs_to :product
      t.belongs_to :production
      t.belongs_to :provide_config, polymorphic: true
      t.belongs_to :upstream_product
      t.belongs_to :upstream_production
      t.decimal :cost_price
      t.boolean :default
      t.timestamps
    end unless table_exists? :factory_production_provides    

    create_table :factory_taxon_provides do |t|
      t.belongs_to :provide
      t.belongs_to :taxon
      t.boolean :default
      t.timestamps
    end unless table_exists? :factory_taxon_provides    

    create_table :factory_logos do |t|
      t.belongs_to :organ
      t.string :title
      t.timestamps
    end unless table_exists? :factory_logos    

    create_table :factory_product_produces do |t|
      t.belongs_to :product
      t.belongs_to :produce
      t.integer :position
      t.datetime :start_at
      t.datetime :finish_at
      t.timestamps
    end unless table_exists? :factory_product_produces    

    create_table :factory_production_carts do |t|
      t.belongs_to :cart
      t.belongs_to :user
      t.belongs_to :product
      t.belongs_to :production
      t.string :state
      t.datetime :customized_at
      t.decimal :original_price
      t.timestamps
    end unless table_exists? :factory_production_carts    

    create_table :factory_production_spaces do |t|
      t.belongs_to :production
      t.belongs_to :grid
      t.belongs_to :room
      t.belongs_to :desk
      t.belongs_to :building
      t.belongs_to :station
      t.timestamps
    end unless table_exists? :factory_production_spaces    

    create_table :factory_scenes do |t|
      t.belongs_to :organ
      t.string :title
      t.integer :book_start_days
      t.time :book_start_at
      t.integer :book_finish_days
      t.time :book_finish_at
      t.time :deliver_start_at
      t.time :deliver_finish_at
      t.boolean :specialty
      t.timestamps
    end unless table_exists? :factory_scenes    

    create_table :factory_scene_automatics do |t|
      t.belongs_to :organ
      t.belongs_to :scene
      t.integer :advance_days
      t.timestamps
    end unless table_exists? :factory_scene_automatics    

    create_table :factory_serials do |t|
      t.belongs_to :brand
      t.belongs_to :parent
      t.string :name
      t.integer :position
      t.integer :products_count
      t.json :parent_ancestors
      t.timestamps
    end unless table_exists? :factory_serials    

    create_table :factory_serial_hierarchies, id: false do |t|
      t.belongs_to :ancestor, null: false
      t.belongs_to :descendant, null: false
      t.integer :generations, null: false
      t.datetime :created_at, null: true
      t.datetime :updated_at, null: true
      t.index [:ancestor_id, :descendant_id, :generations], unique: true, name: "factory/serial_anc_desc_idx"
    end unless table_exists? :factory_serial_hierarchies    

    create_table :factory_stock_logs do |t|
      t.belongs_to :production
      t.belongs_to :source, polymorphic: true
      t.string :title
      t.string :tag_str
      t.decimal :amount
      t.decimal :stock
      t.timestamps
    end unless table_exists? :factory_stock_logs    

    create_table :factory_unifiers do |t|
      t.string :name
      t.string :code
      t.timestamps
    end unless table_exists? :factory_unifiers    

    create_table :one_ai_apps do |t|
      t.belongs_to :organ
      t.string :base_url
      t.string :type
      t.string :name
      t.string :appid
      t.string :secret
      t.integer :position
      t.timestamps
    end unless table_exists? :one_ai_apps    

    create_table :one_ai_messages do |t|
      t.belongs_to :chat
      t.string :type
      t.string :content
      t.timestamps
    end unless table_exists? :one_ai_messages    

    create_table :one_ai_app_models do |t|
      t.belongs_to :app
      t.string :name
      t.boolean :default
      t.timestamps
    end unless table_exists? :one_ai_app_models    

    create_table :one_ai_chats do |t|
      t.string :title
      t.timestamps
    end unless table_exists? :one_ai_chats    

    create_table :one_ai_systems do |t|
      t.string :name
      t.string :content
      t.timestamps
    end unless table_exists? :one_ai_systems    

    create_table :one_ai_system_apps do |t|
      t.belongs_to :system
      t.belongs_to :app
      t.timestamps
    end unless table_exists? :one_ai_system_apps    

    create_table :print_printers do |t|
      t.string :dev_network
      t.string :dev_ip
      t.boolean :online
      t.datetime :registered_at
      t.datetime :authorized_at
      t.datetime :ready_at
      t.datetime :offline_at
      t.datetime :except_at
      t.string :username
      t.string :password
      t.string :bluetooth_addr
      t.string :type
      t.string :name
      t.string :encoding
      t.string :dev_imei
      t.string :dev_vendor
      t.string :dev_tel
      t.string :dev_spec
      t.boolean :dev_cut
      t.boolean :dev_step
      t.string :dev_desc
      t.string :dev_version
      t.string :dev_type
      t.string :dev_cut_type
      t.json :extra
      t.timestamps
    end unless table_exists? :print_printers    

    create_table :print_tasks do |t|
      t.belongs_to :organ
      t.belongs_to :template
      t.belongs_to :printer
      t.json :payload
      t.string :gid
      t.string :type
      t.string :aim
      t.string :uid
      t.datetime :print_at
      t.datetime :completed_at
      t.string :raw, comment: "经过Base64压缩的字节码"
      t.string :note
      t.timestamps
    end unless table_exists? :print_tasks    

    create_table :print_template_items do |t|
      t.belongs_to :template
      t.string :unit
      t.string :kind
      t.string :align
      t.string :expr
      t.string :type
      t.string :name
      t.string :code
      t.integer :position
      t.timestamps
    end unless table_exists? :print_template_items    

    create_table :mqtt_user do |t|
      t.string :username
      t.string :ip
      t.string :password_hash
      t.string :password
      t.string :note
      t.boolean :is_superuser
      t.timestamps
    end unless table_exists? :mqtt_user    

    create_table :print_printer_aims do |t|
      t.belongs_to :organ
      t.belongs_to :printer
      t.string :aim
      t.timestamps
    end unless table_exists? :print_printer_aims    

    create_table :print_errs do |t|
      t.belongs_to :organ
      t.string :name
      t.string :err_msg
      t.timestamps
    end unless table_exists? :print_errs    

    create_table :mqtt_acl do |t|
      t.string :username
      t.string :permission
      t.string :action
      t.string :topic
      t.string :ip
      t.timestamps
    end unless table_exists? :mqtt_acl    

    create_table :print_mqtt_apps do |t|
      t.string :key
      t.string :secret
      t.string :base_url
      t.timestamps
    end unless table_exists? :print_mqtt_apps    

    create_table :print_printer_logs do |t|
      t.belongs_to :printer
      t.string :note
      t.timestamps
    end unless table_exists? :print_printer_logs    

    create_table :print_templates do |t|
      t.belongs_to :organ
      t.string :name
      t.string :spec
      t.boolean :global
      t.timestamps
    end unless table_exists? :print_templates    

    create_table :print_template_table_items do |t|
      t.belongs_to :template_table
      t.string :name
      t.integer :width
      t.string :prefix
      t.string :suffix
      t.integer :position
      t.string :input
      t.timestamps
    end unless table_exists? :print_template_table_items    

    create_table :markdown_gits do |t|
      t.belongs_to :organ
      t.belongs_to :github_user
      t.string :type
      t.string :base_name
      t.string :working_directory
      t.string :remote_url
      t.string :last_commit_message
      t.datetime :last_commit_at
      t.string :secret
      t.timestamps
    end unless table_exists? :markdown_gits    

    create_table :markdown_assets do |t|
      t.belongs_to :git
      t.string :name
      t.string :path
      t.string :download_url
      t.string :sha
      t.timestamps
    end unless table_exists? :markdown_assets    

    create_table :markdown_catalogs do |t|
      t.belongs_to :organ
      t.belongs_to :git
      t.string :name
      t.string :path
      t.string :parent_path
      t.integer :position
      t.integer :depth
      t.string :home_path
      t.boolean :nav, comment: "是否导航菜单"
      t.boolean :published
      t.timestamps
    end unless table_exists? :markdown_catalogs    

    create_table :markdown_github_apps do |t|
      t.belongs_to :organ
      t.string :client_id
      t.string :client_secret
      t.string :state
      t.timestamps
    end unless table_exists? :markdown_github_apps    

    create_table :interact_abuses do |t|
      t.belongs_to :user
      t.belongs_to :abusement, polymorphic: true
      t.string :note
      t.timestamps
    end unless table_exists? :interact_abuses    

    create_table :interact_attitudes do |t|
      t.belongs_to :user
      t.belongs_to :attitudinal, polymorphic: true
      t.string :opinion
      t.timestamps
    end unless table_exists? :interact_attitudes    

    create_table :interact_comments do |t|
      t.belongs_to :user
      t.belongs_to :parent
      t.belongs_to :commentable, polymorphic: true
      t.string :title
      t.string :content
      t.string :state
      t.float :score
      t.integer :liked_count
      t.integer :star_count
      t.timestamps
    end unless table_exists? :interact_comments    

    create_table :interact_stars do |t|
      t.belongs_to :starred, polymorphic: true
      t.belongs_to :user
      t.timestamps
    end unless table_exists? :interact_stars    

    create_table :space_desks do |t|
      t.belongs_to :room
      t.belongs_to :organ
      t.string :name
      t.string :code
      t.integer :width
      t.integer :height
      t.integer :length
      t.integer :people
      t.json :counters
      t.timestamps
    end unless table_exists? :space_desks    

    create_table :space_buildings do |t|
      t.belongs_to :station
      t.string :name
      t.string :code
      t.timestamps
    end unless table_exists? :space_buildings    

    create_table :space_grids do |t|
      t.belongs_to :room
      t.string :name
      t.string :code
      t.integer :width
      t.integer :height
      t.integer :length
      t.integer :floor
      t.timestamps
    end unless table_exists? :space_grids    

    create_table :space_rooms do |t|
      t.belongs_to :station
      t.belongs_to :building
      t.belongs_to :organ
      t.string :name
      t.string :code
      t.integer :floor
      t.integer :grids_count
      t.timestamps
    end unless table_exists? :space_rooms    

    create_table :space_stations do |t|
      t.belongs_to :organ
      t.belongs_to :area
      t.string :poiname
      t.string :poiaddress
      t.string :cityname
      t.decimal :lat
      t.decimal :lng
      t.string :coordinate
      t.string :name
      t.string :code
      t.string :detail
      t.integer :buildings_count
      t.integer :rooms_count
      t.json :area_ancestors
      t.timestamps
    end unless table_exists? :space_stations    

    create_table :finance_expenses do |t|
      t.belongs_to :organ
      t.belongs_to :creator
      t.belongs_to :payment_method
      t.belongs_to :financial, polymorphic: true
      t.belongs_to :budget
      t.belongs_to :fund
      t.belongs_to :stock
      t.belongs_to :taxon
      t.belongs_to :payout
      t.string :type
      t.string :state
      t.string :subject
      t.decimal :amount
      t.string :note
      t.integer :invoices_count
      t.timestamps
    end unless table_exists? :finance_expenses    

    create_table :finance_budgets do |t|
      t.belongs_to :task
      t.belongs_to :organ
      t.belongs_to :member
      t.belongs_to :financial, polymorphic: true
      t.belongs_to :fund
      t.belongs_to :stock
      t.belongs_to :financial_taxon
      t.decimal :amount
      t.string :type
      t.string :subject
      t.string :note
      t.string :state
      t.timestamps
    end unless table_exists? :finance_budgets    

    create_table :finance_assessments do |t|
      t.belongs_to :organ
      t.decimal :amount
      t.decimal :trustee_amount
      t.timestamps
    end unless table_exists? :finance_assessments    

    create_table :finance_expense_items do |t|
      t.belongs_to :expense
      t.belongs_to :budget
      t.belongs_to :taxon
      t.decimal :budget_amount
      t.decimal :amount
      t.string :note
      t.string :state
      t.integer :quantity
      t.decimal :price
      t.timestamps
    end unless table_exists? :finance_expense_items    

    create_table :finance_expense_members do |t|
      t.belongs_to :member
      t.belongs_to :expense
      t.belongs_to :payment_method
      t.decimal :amount
      t.decimal :advance
      t.string :state
      t.string :note
      t.timestamps
    end unless table_exists? :finance_expense_members    

    create_table :finance_funds do |t|
      t.belongs_to :organ
      t.belongs_to :user
      t.string :name
      t.decimal :amount
      t.decimal :budget_amount
      t.json :budget_detail
      t.decimal :expense_amount
      t.json :expense_detail
      t.string :note
      t.decimal :price
      t.decimal :advance_price
      t.json :card_price
      t.json :wallet_price
      t.json :extra
      t.string :unit
      t.decimal :quantity
      t.decimal :unified_quantity
      t.decimal :invest_ratio, comment: "抽成比例"
      t.string :good_type
      t.decimal :step, comment: "Item Number Step"
      t.timestamps
    end unless table_exists? :finance_funds    

    create_table :finance_fund_incomes do |t|
      t.belongs_to :fund
      t.belongs_to :user
      t.belongs_to :financial, polymorphic: true
      t.decimal :amount
      t.boolean :visible
      t.string :note
      t.string :state
      t.timestamps
    end unless table_exists? :finance_fund_incomes    

    create_table :finance_stocks do |t|
      t.belongs_to :member
      t.belongs_to :organ
      t.belongs_to :assessment
      t.decimal :ratio
      t.decimal :assess_amount
      t.integer :amount, comment: "发行量"
      t.integer :expense_amount
      t.json :expense_detail
      t.string :note
      t.timestamps
    end unless table_exists? :finance_stocks    

    create_table :finance_taxons do |t|
      t.belongs_to :parent
      t.belongs_to :organ
      t.json :parent_ancestors
      t.string :name
      t.integer :position
      t.boolean :take_stock, comment: "是否有库存"
      t.boolean :individual, comment: "是否可盘点"
      t.timestamps
    end unless table_exists? :finance_taxons    

    create_table :finance_taxon_hierarchies, id: false do |t|
      t.belongs_to :ancestor, null: false
      t.belongs_to :descendant, null: false
      t.integer :generations, null: false
      t.datetime :created_at, null: true
      t.datetime :updated_at, null: true
      t.index [:ancestor_id, :descendant_id, :generations], unique: true, name: "finance/taxon_anc_desc_idx"
    end unless table_exists? :finance_taxon_hierarchies    

    create_table :wechat_template_configs do |t|
      t.string :type
      t.string :title
      t.string :tid
      t.string :description
      t.string :notifiable_type
      t.string :code
      t.string :content
      t.timestamps
    end unless table_exists? :wechat_template_configs    

    create_table :wechat_apps do |t|
      t.belongs_to :organ
      t.belongs_to :platform
      t.belongs_to :platform_template
      t.string :weapp_id, comment: "关联的小程序"
      t.boolean :oauth_enable
      t.string :confirm_name
      t.string :confirm_content
      t.string :webview_domain
      t.string :webview_path
      t.string :ticket
      t.integer :auditid
      t.json :version_info
      t.json :webview_domain_registered
      t.string :audit_status
      t.string :access_token
      t.datetime :access_token_expires_at
      t.string :jsapi_ticket
      t.datetime :jsapi_ticket_expires_at
      t.string :encoding_aes_key
      t.string :type
      t.string :appid
      t.string :platform_appid
      t.string :refresh_token
      t.json :func_infos
      t.string :nick_name
      t.string :head_img
      t.string :user_name
      t.string :principal_name
      t.string :alias_name
      t.string :qrcode_url
      t.json :business_info
      t.string :service_type
      t.string :verify_type
      t.json :extra
      t.string :logo_media_id
      t.boolean :enabled
      t.boolean :global
      t.string :secret
      t.string :token
      t.boolean :encrypt_mode
      t.string :url_link
      t.boolean :debug
      t.string :open_appid
      t.string :oauth_domain
      t.string :service_url
      t.string :service_corp
      t.timestamps
    end unless table_exists? :wechat_apps    

    create_table :wechat_menus do |t|
      t.string :type
      t.string :name
      t.string :value
      t.string :mp_appid
      t.string :mp_pagepath
      t.integer :root_position
      t.integer :position
      t.timestamps
    end unless table_exists? :wechat_menus    

    create_table :wechat_menu_apps do |t|
      t.belongs_to :scene
      t.belongs_to :tag
      t.string :type
      t.string :name
      t.string :value
      t.string :mp_appid
      t.string :mp_pagepath
      t.string :appid
      t.integer :root_position
      t.integer :menu_position
      t.integer :position
      t.timestamps
    end unless table_exists? :wechat_menu_apps    

    create_table :wechat_messages do |t|
      t.belongs_to :platform
      t.string :type
      t.string :appid
      t.string :open_id
      t.string :msg_id
      t.string :msg_type
      t.string :content
      t.string :encrypt_data
      t.json :message_hash
      t.string :info_type
      t.string :msg_format
      t.timestamps
    end unless table_exists? :wechat_messages    

    create_table :wechat_notices do |t|
      t.belongs_to :notification
      t.belongs_to :template
      t.belongs_to :msg_request
      t.string :link
      t.string :msg_id
      t.string :status
      t.string :type
      t.string :appid
      t.string :open_id
      t.json :result
      t.timestamps
    end unless table_exists? :wechat_notices    

    create_table :wechat_replies do |t|
      t.belongs_to :platform
      t.belongs_to :messaging, polymorphic: true
      t.belongs_to :request
      t.belongs_to :message_send
      t.string :type
      t.string :value
      t.string :title
      t.string :description
      t.json :body
      t.string :appid
      t.string :open_id
      t.string :nonce
      t.datetime :created_at
    end unless table_exists? :wechat_replies    

    create_table :wechat_requests do |t|
      t.belongs_to :scene_organ
      t.belongs_to :receive
      t.belongs_to :platform
      t.datetime :sent_at
      t.string :type
      t.string :body
      t.string :tag_name
      t.json :raw_body
      t.string :msg_type
      t.string :event
      t.string :event_key
      t.string :appid
      t.string :open_id
      t.string :userid
      t.string :handle_id
      t.json :reply_body
      t.string :aim
      t.timestamps
    end unless table_exists? :wechat_requests    

    create_table :wechat_services do |t|
      t.belongs_to :request
      t.string :msgtype
      t.string :type
      t.string :value
      t.string :appid
      t.string :open_id
      t.json :body
      t.timestamps
    end unless table_exists? :wechat_services    

    create_table :wechat_payees do |t|
      t.belongs_to :organ
      t.belongs_to :partner
      t.string :type
      t.string :name
      t.string :mch_id, comment: "支付专用、商户号"
      t.string :key
      t.string :key_v3
      t.string :serial_no
      t.string :apiclient_cert
      t.string :apiclient_key
      t.datetime :platform_effective_at
      t.datetime :platform_expire_at
      t.string :platform_serial_no
      t.json :encrypt_certificate
      t.timestamps
    end unless table_exists? :wechat_payees    

    create_table :wechat_menu_roots do |t|
      t.string :name
      t.integer :position
      t.timestamps
    end unless table_exists? :wechat_menu_roots    

    create_table :wechat_menu_root_apps do |t|
      t.string :name
      t.string :appid
      t.integer :position
      t.timestamps
    end unless table_exists? :wechat_menu_root_apps    

    create_table :wechat_payee_apps do |t|
      t.belongs_to :organ
      t.string :mch_id
      t.string :appid
      t.boolean :enabled
      t.timestamps
    end unless table_exists? :wechat_payee_apps    

    create_table :wechat_payee_domains do |t|
      t.belongs_to :organ
      t.belongs_to :domain_organ
      t.string :mch_id
      t.string :domain
      t.timestamps
    end unless table_exists? :wechat_payee_domains    

    create_table :wechat_platforms do |t|
      t.belongs_to :public_agency
      t.belongs_to :program_agency
      t.string :encoding_aes_key
      t.string :name
      t.string :appid
      t.string :secret
      t.string :token
      t.string :verify_ticket
      t.string :access_token
      t.datetime :access_token_expires_at
      t.string :pre_auth_code
      t.datetime :pre_auth_code_expires_at
      t.string :domain
      t.timestamps
    end unless table_exists? :wechat_platforms    

    create_table :wechat_scenes do |t|
      t.belongs_to :organ
      t.belongs_to :handle, polymorphic: true
      t.string :match_value
      t.string :tag_name
      t.integer :expire_seconds
      t.datetime :expire_at
      t.string :qrcode_ticket
      t.string :qrcode_url
      t.string :uuid
      t.string :appid
      t.string :menu_id
      t.string :note
      t.string :state_uuid
      t.string :broadcast_to
      t.string :env_version
      t.string :aim
      t.timestamps
    end unless table_exists? :wechat_scenes    

    create_table :wechat_corps do |t|
      t.belongs_to :organ
      t.string :access_token
      t.datetime :access_token_expires_at
      t.string :jsapi_ticket
      t.datetime :jsapi_ticket_expires_at
      t.string :type
      t.string :name
      t.string :corpid
      t.string :open_corpid
      t.string :agentid
      t.string :corp_type
      t.string :subject_type
      t.datetime :verified_end_at
      t.string :square_logo_url
      t.integer :user_max
      t.string :full_name
      t.string :wxqrcode
      t.string :industry
      t.string :sub_industry
      t.string :location
      t.json :auth_corp_info
      t.json :auth_user_info
      t.json :register_code_info
      t.json :agent
      t.string :agent_ticket
      t.datetime :agent_ticket_expires_at
      t.string :permanent_code
      t.string :suite_id
      t.string :secret
      t.string :token
      t.string :encoding_aes_key
      t.boolean :debug
      t.boolean :inviting, comment: "可邀请加入"
      t.string :user_name
      t.string :domain
      t.string :url_link
      t.string :confirm_name
      t.string :confirm_content
      t.timestamps
    end unless table_exists? :wechat_corps    

    create_table :wechat_auths do |t|
      t.belongs_to :platform
      t.belongs_to :request
      t.string :auth_code
      t.datetime :auth_code_expires_at
      t.boolean :testcase
      t.timestamps
    end unless table_exists? :wechat_auths    

    create_table :wechat_categories do |t|
      t.belongs_to :parent
      t.string :name
      t.integer :level
      t.string :scope
      t.string :kind
      t.json :extra
      t.json :parent_ancestors
      t.timestamps
    end unless table_exists? :wechat_categories    

    create_table :wechat_category_hierarchies, id: false do |t|
      t.belongs_to :ancestor, null: false
      t.belongs_to :descendant, null: false
      t.integer :generations, null: false
      t.datetime :created_at, null: true
      t.datetime :updated_at, null: true
      t.index [:ancestor_id, :descendant_id, :generations], unique: true, name: "wechat/category_anc_desc_idx"
    end unless table_exists? :wechat_category_hierarchies    

    create_table :wechat_channels do |t|
      t.string :feed_id
      t.string :finder_user_name
      t.string :feed_token
      t.boolean :autoplay
      t.boolean :looped
      t.string :appid
      t.timestamps
    end unless table_exists? :wechat_channels    

    create_table :wechat_contacts do |t|
      t.string :corpid
      t.string :userid
      t.string :part_id
      t.string :config_id
      t.string :qr_code
      t.string :remark
      t.string :state
      t.boolean :skip_verify
      t.string :suite_id
      t.timestamps
    end unless table_exists? :wechat_contacts    

    create_table :wechat_corp_external_users do |t|
      t.string :uid
      t.string :unionid
      t.string :external_userid
      t.string :pending_id
      t.string :corpid
      t.string :subject_type
      t.timestamps
    end unless table_exists? :wechat_corp_external_users    

    create_table :wechat_corp_users do |t|
      t.belongs_to :organ
      t.string :corpid
      t.string :suite_id
      t.string :userid
      t.string :device_id
      t.string :user_ticket
      t.datetime :ticket_expires_at
      t.string :open_userid
      t.string :open_id
      t.string :identity
      t.string :name
      t.string :avatar_url
      t.string :qr_code
      t.json :department
      t.integer :follows_count
      t.string :gender
      t.timestamps
    end unless table_exists? :wechat_corp_users    

    create_table :wechat_extractions do |t|
      t.belongs_to :request
      t.belongs_to :extractor
      t.string :name
      t.string :matched
      t.integer :serial_number
      t.timestamps
    end unless table_exists? :wechat_extractions    

    create_table :wechat_extractors do |t|
      t.belongs_to :response
      t.string :name
      t.string :prefix
      t.string :suffix
      t.boolean :more
      t.boolean :serial
      t.integer :serial_start
      t.time :start_at
      t.time :finish_at
      t.string :valid_response
      t.string :invalid_response
      t.timestamps
    end unless table_exists? :wechat_extractors    

    create_table :wechat_hooks do |t|
      t.belongs_to :response
      t.belongs_to :hooked, polymorphic: true
      t.timestamps
    end unless table_exists? :wechat_hooks    

    create_table :wechat_medias do |t|
      t.belongs_to :source, polymorphic: true
      t.belongs_to :user
      t.string :media_id
      t.string :appid
      t.string :attachment_name
      t.timestamps
    end unless table_exists? :wechat_medias    

    create_table :wechat_menu_disables do |t|
      t.belongs_to :menu
      t.string :appid
      t.timestamps
    end unless table_exists? :wechat_menu_disables    

    create_table :wechat_news_reply_items do |t|
      t.belongs_to :news_reply
      t.string :title
      t.string :description
      t.string :url
      t.string :raw_pic_url
      t.timestamps
    end unless table_exists? :wechat_news_reply_items    

    create_table :wechat_partners do |t|
      t.string :name
      t.string :appid, comment: "sp_appid"
      t.string :mch_id, comment: "支付专用、商户号"
      t.string :key
      t.string :key_v3
      t.string :serial_no
      t.string :apiclient_cert
      t.string :apiclient_key
      t.datetime :platform_effective_at
      t.datetime :platform_expire_at
      t.string :platform_serial_no
      t.json :encrypt_certificate
      t.timestamps
    end unless table_exists? :wechat_partners    

    create_table :wechat_platform_templates do |t|
      t.belongs_to :platform
      t.string :user_version
      t.string :user_desc
      t.integer :template_id
      t.string :audit_status
      t.timestamps
    end unless table_exists? :wechat_platform_templates    

    create_table :wechat_platform_tickets do |t|
      t.string :signature
      t.integer :timestamp
      t.string :nonce
      t.string :msg_signature
      t.string :appid
      t.string :ticket_data
      t.json :message_hash
      t.string :info_type
      t.timestamps
    end unless table_exists? :wechat_platform_tickets    

    create_table :wechat_providers do |t|
      t.string :name
      t.string :corp_id
      t.string :provider_secret
      t.string :token
      t.string :encoding_aes_key
      t.string :access_token
      t.datetime :access_token_expires_at
      t.timestamps
    end unless table_exists? :wechat_providers    

    create_table :wechat_provider_organs do |t|
      t.belongs_to :provider
      t.string :corpid
      t.string :open_corpid
      t.timestamps
    end unless table_exists? :wechat_provider_organs    

    create_table :wechat_qy_medias do |t|
      t.belongs_to :medium, polymorphic: true
      t.string :corpid
      t.string :suite_id
      t.string :media_id
      t.string :url
      t.string :medium_attach
      t.timestamps
    end unless table_exists? :wechat_qy_medias    

    create_table :wechat_receivers do |t|
      t.belongs_to :app_payee
      t.string :account
      t.string :name
      t.string :custom_relation
      t.json :res
      t.string :receiver_type
      t.string :relation_type
      t.timestamps
    end unless table_exists? :wechat_receivers    

    create_table :wechat_registers do |t|
      t.belongs_to :user
      t.belongs_to :organ
      t.string :id_name
      t.string :id_number
      t.string :email
      t.string :email_code
      t.string :state
      t.string :appid
      t.string :password
      t.string :mobile
      t.string :mobile_code
      t.string :personal_wechat
      t.string :organ_name
      t.string :organ_code
      t.string :bank_number
      t.string :bank_name
      t.timestamps
    end unless table_exists? :wechat_registers    

    create_table :wechat_request_responses do |t|
      t.belongs_to :response
      t.string :request_type
      t.string :appid
      t.timestamps
    end unless table_exists? :wechat_request_responses    

    create_table :wechat_responses do |t|
      t.belongs_to :reply
      t.string :match_value
      t.boolean :contain
      t.boolean :enabled
      t.datetime :expire_at
      t.string :appid
      t.timestamps
    end unless table_exists? :wechat_responses    

    create_table :wechat_suites do |t|
      t.string :name
      t.string :corp_id
      t.string :suite_id
      t.string :secret
      t.string :token
      t.string :encoding_aes_key
      t.string :suite_ticket
      t.string :suite_ticket_pre
      t.string :access_token
      t.datetime :access_token_expires_at
      t.string :pre_auth_code
      t.datetime :pre_auth_code_expires_at
      t.string :redirect_controller
      t.string :redirect_action, comment: "默认跳转"
      t.string :kind
      t.timestamps
    end unless table_exists? :wechat_suites    

    create_table :wechat_suite_receives do |t|
      t.belongs_to :provider
      t.string :suiteid
      t.string :corpid
      t.string :auth_corp_id
      t.string :user_id
      t.string :agent_id
      t.string :msg_id
      t.string :msg_type
      t.string :event
      t.string :event_key
      t.string :encrypt_data
      t.json :message_hash
      t.string :info_type
      t.string :msg_format
      t.timestamps
    end unless table_exists? :wechat_suite_receives    

    create_table :wechat_supporters do |t|
      t.belongs_to :corp
      t.string :avatar
      t.string :name
      t.string :open_kfid
      t.boolean :manage_privilege
      t.string :corpid
      t.timestamps
    end unless table_exists? :wechat_supporters    

    create_table :wechat_tags do |t|
      t.belongs_to :tagging, polymorphic: true
      t.belongs_to :user_tag
      t.string :appid
      t.string :name
      t.integer :count
      t.integer :user_tags_count
      t.integer :tag_id
      t.string :kind
      t.timestamps
    end unless table_exists? :wechat_tags    

    create_table :wechat_templates do |t|
      t.string :template_id
      t.string :title
      t.string :content
      t.string :example
      t.integer :template_type
      t.string :appid
      t.string :template_kind
      t.timestamps
    end unless table_exists? :wechat_templates    

    create_table :wechat_template_key_words do |t|
      t.belongs_to :template_config
      t.integer :position
      t.integer :kid
      t.string :name
      t.string :note
      t.string :example
      t.string :rule
      t.string :mapping
      t.string :color
      t.timestamps
    end unless table_exists? :wechat_template_key_words    

    create_table :wechat_user_tags do |t|
      t.belongs_to :member_inviter
      t.belongs_to :user_tagged
      t.string :tag_name
      t.string :appid
      t.string :open_id
      t.boolean :synced
      t.timestamps
    end unless table_exists? :wechat_user_tags    

    create_table :growth_aims do |t|
      t.string :name
      t.string :unit
      t.string :repeat_type
      t.decimal :rate
      t.integer :task_point
      t.integer :reward_point
      t.integer :reward_amount
      t.boolean :verbose
      t.timestamps
    end unless table_exists? :growth_aims    

    create_table :growth_aim_codes do |t|
      t.belongs_to :aim
      t.string :controller_path
      t.string :action_name
      t.string :code, null: false
      t.timestamps
    end unless table_exists? :growth_aim_codes    

    create_table :growth_aim_entities do |t|
      t.belongs_to :user
      t.belongs_to :aim
      t.belongs_to :entity, polymorphic: true
      t.belongs_to :reward_expense
      t.string :text_year
      t.string :text_month
      t.string :text_week
      t.string :text_date
      t.integer :present_point
      t.string :state
      t.datetime :last_access_at
      t.string :ip
      t.decimal :reward_amount
      t.integer :aim_logs_count
      t.timestamps
    end unless table_exists? :growth_aim_entities    

    create_table :growth_aim_logs do |t|
      t.belongs_to :user
      t.belongs_to :aim
      t.belongs_to :entity, polymorphic: true
      t.string :serial_number
      t.string :ip
      t.string :code
      t.boolean :rewarded
      t.datetime :created_at, null: false
    end unless table_exists? :growth_aim_logs    

    create_table :growth_aim_users do |t|
      t.belongs_to :user
      t.belongs_to :aim
      t.string :text_year
      t.string :text_month
      t.string :text_week
      t.string :text_date
      t.string :state
      t.integer :reward_amount
      t.integer :aim_entities_count
      t.timestamps
    end unless table_exists? :growth_aim_users    

    create_table :growth_praise_incomes do |t|
      t.belongs_to :reward
      t.belongs_to :user
      t.belongs_to :earner
      t.belongs_to :source, polymorphic: true
      t.decimal :amount, comment: "用户打赏"
      t.decimal :profit_amount, comment: "平台收入"
      t.decimal :royalty_amount, comment: "作者分成"
      t.decimal :reward_amount, comment: "赏金池"
      t.string :state
      t.timestamps
    end unless table_exists? :growth_praise_incomes    

    create_table :growth_praise_users do |t|
      t.belongs_to :user
      t.belongs_to :reward
      t.belongs_to :entity, polymorphic: true
      t.decimal :amount
      t.integer :position
      t.timestamps
    end unless table_exists? :growth_praise_users    

    create_table :growth_rewards do |t|
      t.belongs_to :entity, polymorphic: true
      t.decimal :min_piece
      t.decimal :max_piece
      t.decimal :amount
      t.decimal :income_amount
      t.decimal :expense_amount
      t.datetime :start_at
      t.datetime :finish_at
      t.boolean :enabled
      t.integer :lock_version
      t.timestamps
    end unless table_exists? :growth_rewards    

    create_table :growth_reward_expenses do |t|
      t.belongs_to :user
      t.belongs_to :reward
      t.belongs_to :aim
      t.decimal :amount
      t.timestamps
    end unless table_exists? :growth_reward_expenses    

    create_table :growth_reward_incomes do |t|
      t.belongs_to :reward
      t.belongs_to :user
      t.decimal :reward_amount
      t.timestamps
    end unless table_exists? :growth_reward_incomes    

    create_table :douyin_apps do |t|
      t.belongs_to :organ
      t.string :name
      t.string :appid
      t.string :secret
      t.string :access_token
      t.datetime :access_token_expires_at
      t.string :refresh_token
      t.datetime :refresh_token_expires_at
      t.string :open_id
      t.timestamps
    end unless table_exists? :douyin_apps    

    create_table :douyin_orders do |t|
      t.string :poi_id
      t.string :appid
      t.string :code
      t.string :verify_id
      t.string :certificate_id
      t.string :origin_code
      t.string :account_id
      t.string :uuid
      t.string :verify_token
      t.json :extra
      t.json :verify_results
      t.timestamps
    end unless table_exists? :douyin_orders    

    create_table :douyin_shops do |t|
      t.belongs_to :organ
      t.string :name
      t.string :appid
      t.string :poi_id
      t.timestamps
    end unless table_exists? :douyin_shops    

    create_table :ui_docs do |t|
      t.string :markdown
      t.string :title
      t.string :html
      t.string :path
      t.string :controller_name
      t.string :action_name
      t.string :note
      t.datetime :synced_at
      t.timestamps
    end unless table_exists? :ui_docs    

    create_table :attend_absences do |t|
      t.belongs_to :member
      t.belongs_to :merged
      t.string :type
      t.string :state
      t.float :hours
      t.string :kind
      t.datetime :start_at
      t.datetime :finish_at
      t.string :note
      t.string :comment
      t.boolean :redeeming
      t.json :redeeming_days
      t.boolean :processed
      t.boolean :divided
      t.timestamps
    end unless table_exists? :attend_absences    

    create_table :attend_absence_stats do |t|
      t.belongs_to :member
      t.string :year
      t.float :annual_days
      t.float :annual_add
      t.float :left_annual_days
      t.float :vacation_days
      t.string :details
      t.timestamps
    end unless table_exists? :attend_absence_stats    

    create_table :attend_attendances do |t|
      t.belongs_to :member
      t.belongs_to :interval_absence
      t.belongs_to :late_absence
      t.belongs_to :leave_absence
      t.integer :late_minutes
      t.integer :leave_minutes
      t.float :overtime_hours
      t.float :attend_hours
      t.float :interval_hours
      t.float :total_hours
      t.date :attend_on
      t.datetime :start_at
      t.datetime :finish_at
      t.datetime :interval_start_at
      t.datetime :interval_finish_at
      t.string :kind
      t.integer :absence_minutes
      t.boolean :absence_redeeming
      t.json :lost_logs
      t.boolean :workday
      t.boolean :processed
      t.timestamps
    end unless table_exists? :attend_attendances    

    create_table :attend_attendance_logs do |t|
      t.belongs_to :member
      t.belongs_to :attendance
      t.string :source
      t.string :state
      t.string :name
      t.datetime :record_at
      t.boolean :processed
      t.string :kind
      t.string :note
      t.string :record_at_str
      t.string :number
      t.timestamps
    end unless table_exists? :attend_attendance_logs    

    create_table :attend_attendance_settings do |t|
      t.belongs_to :member
      t.date :effect_on
      t.date :expire_on
      t.string :on_time
      t.string :off_time
      t.string :note
      t.string :state
      t.timestamps
    end unless table_exists? :attend_attendance_settings    

    create_table :attend_attendance_stats do |t|
      t.belongs_to :member
      t.belongs_to :financial_month
      t.string :costed_absence
      t.string :redeeming_absence
      t.string :free_absence
      t.integer :allowance_days
      t.integer :late_days
      t.float :absence_redeeming_hours
      t.float :cost_absence_hours
      t.float :holiday_redeeming_hours
      t.boolean :processed
      t.timestamps
    end unless table_exists? :attend_attendance_stats    

    create_table :attend_extra_days do |t|
      t.belongs_to :organ
      t.date :the_day
      t.string :name
      t.string :kind
      t.string :scope
      t.timestamps
    end unless table_exists? :attend_extra_days    

    create_table :attend_financial_months do |t|
      t.belongs_to :organ
      t.date :begin_date
      t.date :end_date
      t.string :working_days
      t.string :color
      t.timestamps
    end unless table_exists? :attend_financial_months    

    create_table :attend_overtimes do |t|
      t.belongs_to :member
      t.datetime :start_at
      t.datetime :finish_at
      t.string :note
      t.string :comment
      t.float :hours
      t.string :state
      t.timestamps
    end unless table_exists? :attend_overtimes    

    create_table :alipay_apps do |t|
      t.belongs_to :organ
      t.string :type
      t.string :name
      t.string :appid
      t.string :private_rsa
      t.timestamps
    end unless table_exists? :alipay_apps    

    create_table :email_logs do |t|
      t.belongs_to :template
      t.string :mail_from
      t.string :message_object_id
      t.string :mailer
      t.string :action_name
      t.string :params
      t.string :subject
      t.string :mail_to
      t.string :cc_to
      t.string :sent_status
      t.string :sent_string
      t.timestamps
    end unless table_exists? :email_logs    

    create_table :email_reasons do |t|
      t.string :body
      t.timestamps
    end unless table_exists? :email_reasons    

    create_table :email_smtps do |t|
      t.string :address
      t.string :port
      t.boolean :enable_starttls_auto
      t.boolean :ssl
      t.string :authentication
      t.string :openssl_verify_mode
      t.timestamps
    end unless table_exists? :email_smtps    

    create_table :email_smtp_accounts do |t|
      t.belongs_to :smtp
      t.string :user_name
      t.string :password
      t.integer :position
      t.timestamps
    end unless table_exists? :email_smtp_accounts    

    create_table :email_subscriptions do |t|
      t.belongs_to :smtp
      t.belongs_to :smtp_account
      t.belongs_to :reason
      t.string :address
      t.datetime :subscribe_at
      t.datetime :unsubscribe_at
      t.string :state
      t.timestamps
    end unless table_exists? :email_subscriptions    

    create_table :email_templates do |t|
      t.belongs_to :organ
      t.string :contact
      t.string :subject
      t.string :honorific
      t.string :body
      t.string :order_prefix
      t.integer :position
      t.timestamps
    end unless table_exists? :email_templates    

    create_table :bench_facilitates do |t|
      t.belongs_to :organ
      t.belongs_to :standard
      t.belongs_to :facilitate_taxon
      t.string :name
      t.decimal :price
      t.decimal :advance_price
      t.json :card_price
      t.json :wallet_price
      t.json :extra
      t.string :unit
      t.integer :quantity
      t.integer :unified_quantity
      t.decimal :invest_ratio, comment: "抽成比例"
      t.string :good_type
      t.decimal :step, comment: "Item Number Step"
      t.string :description
      t.string :qr_prefix
      t.boolean :published
      t.timestamps
    end unless table_exists? :bench_facilitates    

    create_table :bench_facilitate_provides do |t|
      t.belongs_to :organ
      t.belongs_to :provider
      t.belongs_to :facilitate
      t.belongs_to :provide
      t.string :note
      t.boolean :default
      t.integer :facilitatings_count
      t.integer :facilitators_count
      t.timestamps
    end unless table_exists? :bench_facilitate_provides    

    create_table :bench_facilitate_resells do |t|
      t.belongs_to :organ
      t.belongs_to :seller
      t.belongs_to :facilitate
      t.belongs_to :provide
      t.string :name
      t.decimal :price
      t.decimal :advance_price
      t.json :card_price
      t.json :wallet_price
      t.json :extra
      t.string :unit
      t.decimal :quantity
      t.decimal :unified_quantity
      t.decimal :invest_ratio, comment: "抽成比例"
      t.string :good_type
      t.decimal :step, comment: "Item Number Step"
      t.string :note
      t.integer :facilitatings_count
      t.timestamps
    end unless table_exists? :bench_facilitate_resells    

    create_table :bench_facilitatings do |t|
      t.belongs_to :organ
      t.belongs_to :user
      t.belongs_to :member
      t.belongs_to :wallet_payment
      t.belongs_to :item
      t.belongs_to :facilitate
      t.belongs_to :facilitator
      t.belongs_to :provide
      t.datetime :start_at
      t.datetime :finish_at
      t.datetime :estimate_start_at
      t.datetime :estimate_finish_at
      t.json :extra
      t.boolean :confirmed
      t.string :name
      t.decimal :price
      t.decimal :advance_price
      t.json :card_price
      t.json :wallet_price
      t.string :unit
      t.decimal :quantity
      t.decimal :unified_quantity
      t.decimal :invest_ratio, comment: "抽成比例"
      t.string :good_type
      t.decimal :step, comment: "Item Number Step"
      t.timestamps
    end unless table_exists? :bench_facilitatings    

    create_table :bench_facilitators do |t|
      t.belongs_to :facilitate
      t.belongs_to :organ
      t.belongs_to :member
      t.string :name
      t.string :description
      t.timestamps
    end unless table_exists? :bench_facilitators    

    create_table :bench_indicators do |t|
      t.belongs_to :taxon
      t.string :name
      t.string :description
      t.string :unit
      t.decimal :reference_min
      t.decimal :reference_max
      t.string :target_source
      t.timestamps
    end unless table_exists? :bench_indicators    

    create_table :bench_projects do |t|
      t.belongs_to :organ
      t.belongs_to :taxon
      t.string :name
      t.string :description
      t.string :state
      t.json :extra
      t.decimal :fund_budget
      t.decimal :fund_expense
      t.decimal :budget_amount
      t.decimal :expense_amount
      t.timestamps
    end unless table_exists? :bench_projects    

    create_table :bench_tasks do |t|
      t.belongs_to :user
      t.belongs_to :organ
      t.belongs_to :department
      t.belongs_to :job_title
      t.belongs_to :member
      t.belongs_to :project
      t.belongs_to :task_template
      t.belongs_to :parent
      t.string :title
      t.integer :position
      t.string :note
      t.integer :estimated_time
      t.integer :actual_time
      t.datetime :done_at
      t.integer :children_count
      t.datetime :start_at
      t.string :serial_number, comment: "Task Template test repeat"
      t.decimal :cost_fund
      t.integer :cost_stock
      t.date :deadline_on
      t.string :state
      t.string :focus
      t.json :parent_ancestors
      t.timestamps
    end unless table_exists? :bench_tasks    

    create_table :bench_task_hierarchies, id: false do |t|
      t.belongs_to :ancestor, null: false
      t.belongs_to :descendant, null: false
      t.integer :generations, null: false
      t.datetime :created_at, null: true
      t.datetime :updated_at, null: true
      t.index [:ancestor_id, :descendant_id, :generations], unique: true, name: "bench/task_anc_desc_idx"
    end unless table_exists? :bench_task_hierarchies    

    create_table :bench_facilitate_indicators do |t|
      t.belongs_to :facilitate
      t.belongs_to :facilitate_taxon
      t.belongs_to :indicator
      t.string :note
      t.timestamps
    end unless table_exists? :bench_facilitate_indicators    

    create_table :bench_facilitate_taxons do |t|
      t.belongs_to :parent
      t.belongs_to :organ
      t.belongs_to :taxon
      t.json :parent_ancestors
      t.string :name
      t.string :color
      t.string :description
      t.integer :position
      t.integer :facilitates_count
      t.integer :indicators_count
      t.timestamps
    end unless table_exists? :bench_facilitate_taxons    

    create_table :bench_facilitate_taxon_hierarchies, id: false do |t|
      t.belongs_to :ancestor, null: false
      t.belongs_to :descendant, null: false
      t.integer :generations, null: false
      t.datetime :created_at, null: true
      t.datetime :updated_at, null: true
      t.index [:ancestor_id, :descendant_id, :generations], unique: true, name: "bench/facilitate_taxon_anc_desc_idx"
    end unless table_exists? :bench_facilitate_taxon_hierarchies    

    create_table :bench_mileposts do |t|
      t.belongs_to :organ
      t.string :name
      t.integer :position
      t.integer :project_mileposts_count
      t.timestamps
    end unless table_exists? :bench_mileposts    

    create_table :bench_project_facilitates do |t|
      t.belongs_to :project
      t.belongs_to :facilitate_taxon
      t.belongs_to :facilitate
      t.belongs_to :provider
      t.timestamps
    end unless table_exists? :bench_project_facilitates    

    create_table :bench_project_indicators do |t|
      t.belongs_to :project
      t.belongs_to :indicator
      t.date :recorded_on
      t.datetime :recorded_at
      t.string :value
      t.string :source
      t.string :comment
      t.string :state
      t.timestamps
    end unless table_exists? :bench_project_indicators    

    create_table :bench_project_mileposts do |t|
      t.belongs_to :project
      t.belongs_to :milepost
      t.date :recorded_on
      t.boolean :current
      t.string :milepost_name
      t.timestamps
    end unless table_exists? :bench_project_mileposts    

    create_table :bench_project_stages do |t|
      t.string :name
      t.date :begin_on
      t.date :end_on
      t.string :note
      t.integer :projects_count
      t.decimal :fund_budget
      t.decimal :fund_expense
      t.decimal :budget_amount
      t.decimal :expense_amount
      t.timestamps
    end unless table_exists? :bench_project_stages    

    create_table :bench_project_webhooks do |t|
      t.belongs_to :project
      t.json :origin_data
      t.json :valuable_data
      t.timestamps
    end unless table_exists? :bench_project_webhooks    

    create_table :bench_provides do |t|
      t.belongs_to :organ
      t.belongs_to :provider
      t.string :name
      t.string :invite_token
      t.integer :facilitate_provides_count
      t.timestamps
    end unless table_exists? :bench_provides    

    create_table :bench_task_templates do |t|
      t.belongs_to :parent
      t.belongs_to :taxon
      t.belongs_to :organ
      t.belongs_to :department
      t.belongs_to :job_title
      t.belongs_to :member
      t.json :parent_ancestors
      t.string :title
      t.integer :position
      t.string :color
      t.string :repeat_type
      t.json :repeat_days
      t.timestamps
    end unless table_exists? :bench_task_templates    

    create_table :bench_task_template_hierarchies, id: false do |t|
      t.belongs_to :ancestor, null: false
      t.belongs_to :descendant, null: false
      t.integer :generations, null: false
      t.datetime :created_at, null: true
      t.datetime :updated_at, null: true
      t.index [:ancestor_id, :descendant_id, :generations], unique: true, name: "bench/task_template_anc_desc_idx"
    end unless table_exists? :bench_task_template_hierarchies    

    create_table :bench_task_timers do |t|
      t.belongs_to :task
      t.integer :duration
      t.datetime :finish_at
      t.timestamps
    end unless table_exists? :bench_task_timers    

    create_table :bench_taxons do |t|
      t.string :record_name
      t.string :name
      t.integer :projects_count
      t.json :parameters
      t.decimal :fund_budget
      t.decimal :fund_expense
      t.decimal :budget_amount
      t.decimal :expense_amount
      t.timestamps
    end unless table_exists? :bench_taxons    

    create_table :bench_taxon_facilitates do |t|
      t.belongs_to :taxon
      t.belongs_to :facilitate
      t.timestamps
    end unless table_exists? :bench_taxon_facilitates    

    create_table :bench_taxon_indicators do |t|
      t.belongs_to :taxon
      t.belongs_to :indicator
      t.integer :weight
      t.timestamps
    end unless table_exists? :bench_taxon_indicators    

    create_table :auditor_audits do |t|
      t.belongs_to :audited, polymorphic: true
      t.belongs_to :operator, polymorphic: true
      t.string :type
      t.string :action
      t.json :audited_changes
      t.json :related_changes
      t.json :extra
      t.string :note
      t.string :remote_ip
      t.string :controller_path
      t.string :action_name
      t.datetime :created_at, null: false
    end unless table_exists? :auditor_audits    

    create_table :auditor_approvals do |t|
      t.belongs_to :approving, polymorphic: true
      t.belongs_to :operator, polymorphic: true
      t.boolean :approved
      t.json :pending_changes
      t.json :related_changes
      t.string :comment
      t.datetime :approved_at
      t.integer :unapproved_approvals_count
      t.string :state
      t.timestamps
    end unless table_exists? :auditor_approvals    

    create_table :auditor_verifications do |t|
      t.belongs_to :member
      t.belongs_to :job_title
      t.belongs_to :verified, polymorphic: true
      t.belongs_to :verifier
      t.string :state
      t.string :note
      t.integer :position
      t.boolean :confirmed
      t.timestamps
    end unless table_exists? :auditor_verifications    

    create_table :auditor_verifiers do |t|
      t.belongs_to :member
      t.belongs_to :job_title
      t.belongs_to :verifiable, polymorphic: true
      t.string :name
      t.integer :position
      t.timestamps
    end unless table_exists? :auditor_verifiers    

    create_table :sync_apps do |t|
      t.belongs_to :organ
      t.string :type
      t.string :name
      t.string :appid
      t.string :secret
      t.string :access_token
      t.datetime :access_token_expires_at
      t.string :refresh_token
      t.datetime :refresh_token_expires_at
      t.string :base_url
      t.timestamps
    end unless table_exists? :sync_apps    

    create_table :sync_audits do |t|
      t.belongs_to :synchro, polymorphic: true
      t.belongs_to :operator, polymorphic: true
      t.belongs_to :destined
      t.json :synchro_params
      t.json :audited_changes
      t.string :operation
      t.string :note
      t.string :state
      t.datetime :apply_at
      t.timestamps
    end unless table_exists? :sync_audits    

    create_table :sync_forms do |t|
      t.belongs_to :parent
      t.belongs_to :organ
      t.belongs_to :record
      t.belongs_to :meta_column
      t.json :parent_ancestors
      t.string :name
      t.string :column_name
      t.string :record_name
      t.string :external_column_name
      t.string :external_record_name
      t.boolean :display
      t.boolean :primary
      t.boolean :modeling
      t.timestamps
    end unless table_exists? :sync_forms    

    create_table :sync_form_hierarchies, id: false do |t|
      t.belongs_to :ancestor, null: false
      t.belongs_to :descendant, null: false
      t.integer :generations, null: false
      t.datetime :created_at, null: true
      t.datetime :updated_at, null: true
      t.index [:ancestor_id, :descendant_id, :generations], unique: true, name: "sync/form_anc_desc_idx"
    end unless table_exists? :sync_form_hierarchies    

    create_table :sync_items do |t|
      t.belongs_to :organ
      t.belongs_to :record
      t.string :identifier
      t.json :values
      t.integer :logs_count
      t.string :source
      t.timestamps
    end unless table_exists? :sync_items    

    create_table :sync_logs do |t|
      t.belongs_to :item
      t.belongs_to :related, polymorphic: true
      t.string :exception
      t.json :exception_backtrace
      t.timestamps
    end unless table_exists? :sync_logs    

    create_table :sync_records do |t|
      t.belongs_to :organ
      t.belongs_to :app
      t.string :name
      t.string :key
      t.timestamps
    end unless table_exists? :sync_records    

    create_table :ship_areas do |t|
      t.belongs_to :parent
      t.string :name
      t.string :full
      t.boolean :published
      t.boolean :popular
      t.json :names
      t.integer :level
      t.string :timezone
      t.string :locale
      t.string :code
      t.json :parent_ancestors
      t.timestamps
    end unless table_exists? :ship_areas    

    create_table :ship_area_hierarchies, id: false do |t|
      t.belongs_to :ancestor, null: false
      t.belongs_to :descendant, null: false
      t.integer :generations, null: false
      t.datetime :created_at, null: true
      t.datetime :updated_at, null: true
      t.index [:ancestor_id, :descendant_id, :generations], unique: true, name: "ship/area_anc_desc_idx"
    end unless table_exists? :ship_area_hierarchies    

    create_table :ship_address_uses do |t|
      t.belongs_to :address
      t.string :kind
      t.timestamps
    end unless table_exists? :ship_address_uses    

    create_table :ship_boxes do |t|
      t.belongs_to :organ
      t.belongs_to :box_specification
      t.string :code
      t.integer :shipment_items_count
      t.integer :box_logs_count
      t.string :status
      t.string :state
      t.timestamps
    end unless table_exists? :ship_boxes    

    create_table :ship_box_holds do |t|
      t.belongs_to :box_specification
      t.belongs_to :organ
      t.belongs_to :user
      t.belongs_to :member
      t.belongs_to :member_organ
      t.integer :boxes_count
      t.integer :rented_amount
      t.integer :owned_amount
      t.integer :box_host_id
      t.timestamps
    end unless table_exists? :ship_box_holds    

    create_table :ship_box_hosts do |t|
      t.belongs_to :organ
      t.belongs_to :box_specification
      t.integer :boxes_count
      t.integer :tradable_count, comment: "可交易数量，可租亦可卖"
      t.virtual :traded_count, type: :integer, as: "boxes_count - tradable_count", stored: true
      t.integer :rent_charges_count
      t.string :rent_unit
      t.string :name
      t.decimal :price
      t.decimal :advance_price
      t.json :card_price
      t.json :wallet_price
      t.json :extra
      t.string :unit
      t.decimal :quantity
      t.decimal :unified_quantity
      t.decimal :invest_ratio, comment: "抽成比例"
      t.string :good_type
      t.decimal :step, comment: "Item Number Step"
      t.timestamps
    end unless table_exists? :ship_box_hosts    

    create_table :ship_box_logs do |t|
      t.belongs_to :box
      t.belongs_to :boxed, polymorphic: true
      t.datetime :boxed_in_at
      t.datetime :boxed_out_at
      t.integer :duration
      t.string :confirm_mode
      t.timestamps
    end unless table_exists? :ship_box_logs    

    create_table :ship_box_proxy_buys do |t|
      t.belongs_to :organ
      t.belongs_to :box_specification
      t.belongs_to :box_host
      t.integer :buyable_count
      t.decimal :price
      t.timestamps
    end unless table_exists? :ship_box_proxy_buys    

    create_table :ship_box_proxy_sells do |t|
      t.belongs_to :box_specification
      t.belongs_to :organ
      t.integer :sellable_count
      t.decimal :price
      t.timestamps
    end unless table_exists? :ship_box_proxy_sells    

    create_table :ship_box_sells do |t|
      t.belongs_to :box_specification
      t.belongs_to :organ
      t.belongs_to :user
      t.belongs_to :member
      t.belongs_to :member_organ
      t.decimal :price
      t.integer :amount
      t.integer :done_amount
      t.integer :rest_amount
      t.string :state
      t.timestamps
    end unless table_exists? :ship_box_sells    

    create_table :ship_box_specifications do |t|
      t.string :name
      t.integer :width
      t.integer :length
      t.integer :height
      t.integer :boxes_count
      t.string :unit
      t.string :code
      t.timestamps
    end unless table_exists? :ship_box_specifications    

    create_table :ship_cars do |t|
      t.belongs_to :organ
      t.belongs_to :user
      t.string :brand, comment: "车品牌"
      t.string :location
      t.string :number, comment: "车牌号"
      t.string :tel, comment: "随车电话"
      t.json :detail
      t.string :carriage
      t.string :kind
      t.timestamps
    end unless table_exists? :ship_cars    

    create_table :ship_car_drivers do |t|
      t.belongs_to :car
      t.belongs_to :driver
      t.json :repeat_days
      t.string :event_type
      t.timestamps
    end unless table_exists? :ship_car_drivers    

    create_table :ship_drivers do |t|
      t.belongs_to :organ
      t.belongs_to :user
      t.belongs_to :member
      t.string :name
      t.string :number
      t.json :detail
      t.timestamps
    end unless table_exists? :ship_drivers    

    create_table :ship_favorites do |t|
      t.belongs_to :user
      t.belongs_to :driver
      t.string :remark
      t.timestamps
    end unless table_exists? :ship_favorites    

    create_table :ship_ips do |t|
      t.string :ip_address
      t.string :ip_city
      t.decimal :lat
      t.decimal :lng
      t.string :code
      t.timestamps
    end unless table_exists? :ship_ips    

    create_table :ship_lines do |t|
      t.string :name
      t.string :start_name
      t.string :finish_name
      t.integer :line_stations_count
      t.timestamps
    end unless table_exists? :ship_lines    

    create_table :ship_line_similars do |t|
      t.belongs_to :line
      t.belongs_to :similar
      t.decimal :score
      t.integer :position
      t.timestamps
    end unless table_exists? :ship_line_similars    

    create_table :ship_line_stations do |t|
      t.belongs_to :organ
      t.belongs_to :line
      t.belongs_to :station
      t.integer :position
      t.integer :expected_minutes, comment: "预计到下站分钟数"
      t.timestamps
    end unless table_exists? :ship_line_stations    

    create_table :ship_locations do |t|
      t.belongs_to :area
      t.belongs_to :way
      t.belongs_to :station
      t.string :name
      t.integer :position
      t.string :poiname
      t.string :poiaddress
      t.string :cityname
      t.decimal :lat
      t.decimal :lng
      t.string :coordinate
      t.json :area_ancestors
      t.timestamps
    end unless table_exists? :ship_locations    

    create_table :ship_packages do |t|
      t.belongs_to :organ
      t.belongs_to :user
      t.belongs_to :produce_plan
      t.belongs_to :from_station
      t.belongs_to :from_address
      t.belongs_to :station
      t.belongs_to :address
      t.belongs_to :box
      t.belongs_to :current_shipment
      t.string :state
      t.date :expected_on
      t.string :pick_mode
      t.string :confirm_mode
      t.datetime :boxed_in_at
      t.datetime :boxed_out_at
      t.integer :packageds_count
      t.integer :shipment_items_count
      t.string :tracking_number
      t.timestamps
    end unless table_exists? :ship_packages    

    create_table :ship_packageds do |t|
      t.belongs_to :item
      t.belongs_to :good, polymorphic: true
      t.belongs_to :package
      t.string :item_status
      t.timestamps
    end unless table_exists? :ship_packageds    

    create_table :ship_shipments do |t|
      t.belongs_to :organ
      t.belongs_to :line
      t.belongs_to :car
      t.belongs_to :driver
      t.belongs_to :current_line_station
      t.belongs_to :shipping, polymorphic: true
      t.string :type
      t.datetime :expected_leave_at
      t.datetime :expected_arrive_at
      t.datetime :left_at
      t.datetime :arrived_at
      t.date :load_on
      t.integer :shipment_items_count
      t.integer :expected_minutes, comment: "预计路途分钟数"
      t.string :state
      t.timestamps
    end unless table_exists? :ship_shipments    

    create_table :ship_shipment_items do |t|
      t.belongs_to :loaded_station
      t.belongs_to :unloaded_station
      t.belongs_to :shipment
      t.belongs_to :package
      t.belongs_to :station
      t.belongs_to :box
      t.datetime :loaded_at
      t.datetime :unloaded_at
      t.string :confirm_mode
      t.string :state
      t.string :status
      t.timestamps
    end unless table_exists? :ship_shipment_items    

    create_table :ship_shipment_logs do |t|
      t.belongs_to :shipment
      t.belongs_to :station
      t.datetime :expected_leave_at
      t.datetime :left_at
      t.datetime :arrived_at
      t.datetime :prepared_at
      t.timestamps
    end unless table_exists? :ship_shipment_logs    

    create_table :ship_ways do |t|
      t.belongs_to :organ
      t.belongs_to :user
      t.belongs_to :line
      t.string :name
      t.string :start_name
      t.string :finish_name
      t.integer :locations_count
      t.timestamps
    end unless table_exists? :ship_ways    

    create_table :datum_data_lists do |t|
      t.string :title
      t.string :comment
      t.string :type
      t.json :columns
      t.integer :x_position
      t.string :data_table
      t.string :export_excel
      t.string :export_pdf
      t.json :parameters
      t.timestamps
    end unless table_exists? :datum_data_lists    

    create_table :datum_table_lists do |t|
      t.belongs_to :data_list
      t.json :parameters
      t.json :headers
      t.json :footers
      t.integer :table_items_count
      t.string :timestamp
      t.boolean :done
      t.boolean :published
      t.json :extra
      t.timestamps
    end unless table_exists? :datum_table_lists    

    create_table :datum_errs do |t|
      t.string :from_type
      t.string :from_id
      t.string :to_class
      t.string :target
      t.timestamps
    end unless table_exists? :datum_errs    

    create_table :datum_exports do |t|
      t.belongs_to :template
      t.string :name
      t.string :code
      t.json :formats
      t.json :editable
      t.timestamps
    end unless table_exists? :datum_exports    

    create_table :datum_export_items do |t|
      t.belongs_to :export
      t.json :fields
      t.integer :position
      t.json :extra
      t.timestamps
    end unless table_exists? :datum_export_items    

    create_table :datum_record_lists do |t|
      t.belongs_to :data_list
      t.json :columns
      t.json :parameters
      t.boolean :done
      t.timestamps
    end unless table_exists? :datum_record_lists    

    create_table :datum_table_items do |t|
      t.belongs_to :table_list
      t.json :fields
      t.timestamps
    end unless table_exists? :datum_table_items    

    create_table :datum_templates do |t|
      t.belongs_to :organ
      t.string :name
      t.string :code
      t.json :headers
      t.integer :header_line
      t.integer :template_items_count
      t.datetime :uploaded_at
      t.json :parameters
      t.timestamps
    end unless table_exists? :datum_templates    

    create_table :datum_template_items do |t|
      t.belongs_to :template
      t.json :fields
      t.integer :position
      t.timestamps
    end unless table_exists? :datum_template_items    

    create_table :datum_validations do |t|
      t.belongs_to :template
      t.string :sheet
      t.string :header
      t.json :fields
      t.timestamps
    end unless table_exists? :datum_validations    

    create_table :cms_catalogs do |t|
      t.belongs_to :organ
      t.string :title
      t.timestamps
    end unless table_exists? :cms_catalogs    

    create_table :cms_carousels do |t|
      t.belongs_to :organ
      t.string :title
      t.integer :position
      t.string :link
      t.boolean :enabled
      t.timestamps
    end unless table_exists? :cms_carousels    

    create_table :cms_audios do |t|
      t.belongs_to :author
      t.belongs_to :organ
      t.string :title
      t.string :state
      t.timestamps
    end unless table_exists? :cms_audios    

    create_table :cms_audio_tags do |t|
      t.belongs_to :audio
      t.belongs_to :tag
      t.timestamps
    end unless table_exists? :cms_audio_tags    

    create_table :cms_covers do |t|
      t.belongs_to :organ
      t.string :title
      t.timestamps
    end unless table_exists? :cms_covers    

    create_table :cms_posts do |t|
      t.belongs_to :organ
      t.belongs_to :catalog
      t.string :title
      t.timestamps
    end unless table_exists? :cms_posts    

    create_table :cms_progressions do |t|
      t.belongs_to :user
      t.belongs_to :progressive, polymorphic: true
      t.decimal :ratio, comment: "完成比例"
      t.decimal :time
      t.decimal :duration
      t.string :state
      t.timestamps
    end unless table_exists? :cms_progressions    

    create_table :cms_tags do |t|
      t.string :name
      t.timestamps
    end unless table_exists? :cms_tags    

    create_table :cms_videos do |t|
      t.belongs_to :author
      t.belongs_to :organ
      t.belongs_to :video_taxon
      t.string :title
      t.integer :share_count
      t.integer :view_count
      t.integer :liked_count
      t.integer :comments_count
      t.string :water_mark_job
      t.string :state
      t.timestamps
    end unless table_exists? :cms_videos    

    create_table :com_acme_servicers do |t|
      t.string :type
      t.string :key
      t.string :secret
      t.timestamps
    end unless table_exists? :com_acme_servicers    

    create_table :com_acme_identifiers do |t|
      t.belongs_to :acme_order
      t.string :type
      t.string :identifier
      t.string :file_name
      t.string :file_content
      t.string :token
      t.string :record_name
      t.string :record_content
      t.string :domain
      t.string :domain_root
      t.boolean :wildcard
      t.string :url
      t.string :status
      t.timestamps
    end unless table_exists? :com_acme_identifiers    

    create_table :com_detector_bots do |t|
      t.belongs_to :detector
      t.string :type
      t.string :hook_url
      t.timestamps
    end unless table_exists? :com_detector_bots    

    create_table :com_detector_logs do |t|
      t.belongs_to :detector
      t.string :error
      t.string :type
      t.string :status
      t.string :body
      t.datetime :started_at
      t.integer :spend, comment: "单位为毫秒"
      t.timestamps
    end unless table_exists? :com_detector_logs    

    create_table :com_err_bots do |t|
      t.string :base_url
      t.string :type
      t.string :hook_key
      t.string :hook_url
      t.boolean :first_time
      t.string :secret
      t.timestamps
    end unless table_exists? :com_err_bots    

    create_table :com_acme_orders do |t|
      t.belongs_to :acme_account
      t.string :orderid
      t.string :url
      t.datetime :issued_at
      t.datetime :expire_at, comment: "过期时间"
      t.json :identifiers
      t.string :sync_host
      t.string :sync_path
      t.string :status
      t.timestamps
    end unless table_exists? :com_acme_orders    

    create_table :com_blob_temps do |t|
      t.string :note
      t.timestamps
    end unless table_exists? :com_blob_temps    

    create_table :com_errs do |t|
      t.string :path
      t.string :controller_name
      t.string :action_name
      t.string :exception
      t.string :exception_object
      t.json :exception_backtrace
      t.json :params
      t.json :headers
      t.json :cookie
      t.json :session
      t.string :ip
      t.timestamps
    end unless table_exists? :com_errs    

    create_table :com_err_notices do |t|
      t.belongs_to :err_bot
      t.string :controller_name
      t.timestamps
    end unless table_exists? :com_err_notices    

    create_table :com_ssh_keys do |t|
      t.belongs_to :user
      t.string :host
      t.string :ssh_user
      t.string :private_key
      t.string :public_key
      t.string :fingerprint
      t.json :extra
      t.timestamps
    end unless table_exists? :com_ssh_keys    

    create_table :com_states, id: :string do |t|
      t.belongs_to :user
      t.belongs_to :organ
      t.string :parent_id
      t.string :host
      t.string :path
      t.string :controller_path
      t.string :action_name
      t.string :request_method
      t.string :referer
      t.json :params
      t.json :body
      t.json :cookie
      t.string :session_id
      t.json :session
      t.string :auth_token
      t.boolean :destroyable
      t.boolean :skip_back
      t.json :parent_ancestors
      t.timestamps
    end unless table_exists? :com_states    

    create_table :com_state_hierarchies, id: false do |t|
      t.belongs_to :ancestor, null: false
      t.belongs_to :descendant, null: false
      t.integer :generations, null: false
      t.datetime :created_at, null: true
      t.datetime :updated_at, null: true
      t.index [:ancestor_id, :descendant_id, :generations], unique: true, name: "com/state_anc_desc_idx"
    end unless table_exists? :com_state_hierarchies    

    create_table :com_acme_accounts do |t|
      t.string :email
      t.string :kid
      t.timestamps
    end unless table_exists? :com_acme_accounts    

    create_table :com_acme_domains do |t|
      t.belongs_to :acme_servicer
      t.string :domain
      t.timestamps
    end unless table_exists? :com_acme_domains    

    create_table :com_blob_defaults do |t|
      t.string :record_class, comment: "AR 类名，如 User"
      t.string :name, comment: "名称, attach 名称，如：avatar"
      t.string :macro
      t.timestamps
    end unless table_exists? :com_blob_defaults    

    create_table :com_blob_pdfs do |t|
      t.string :url
      t.timestamps
    end unless table_exists? :com_blob_pdfs    

    create_table :com_cache_lists do |t|
      t.string :path
      t.string :key
      t.timestamps
    end unless table_exists? :com_cache_lists    

    create_table :com_csps do |t|
      t.string :document_uri
      t.string :referrer
      t.string :violated_directive
      t.string :effective_directive
      t.string :original_policy
      t.string :disposition
      t.string :blocked_uri
      t.string :line_number
      t.string :column_number
      t.string :source_file
      t.string :status_code
      t.string :script_sample
      t.timestamps
    end unless table_exists? :com_csps    

    create_table :com_detectors do |t|
      t.string :name
      t.string :url
      t.date :expire_on
      t.string :note
      t.boolean :enabled
      t.timestamps
    end unless table_exists? :com_detectors    

    create_table :com_err_summaries do |t|
      t.string :controller_name
      t.string :action_name
      t.string :exception_object
      t.integer :errs_count
      t.timestamps
    end unless table_exists? :com_err_summaries    

    create_table :com_filters do |t|
      t.belongs_to :organ
      t.string :controller_path, null: false
      t.string :action_name
      t.string :name
      t.timestamps
      t.index [:controller_path, :action_name]
    end unless table_exists? :com_filters    

    create_table :com_filter_columns do |t|
      t.belongs_to :filter
      t.string :column
      t.string :value
      t.timestamps
    end unless table_exists? :com_filter_columns    

    create_table :com_infos do |t|
      t.string :code
      t.string :value
      t.string :version
      t.string :platform
      t.timestamps
    end unless table_exists? :com_infos    

    create_table :meta_actions do |t|
      t.string :namespace_identifier, null: false
      t.string :business_identifier, null: false
      t.string :controller_path, null: false
      t.string :controller_name, null: false
      t.string :action_name, null: false
      t.string :identifier
      t.string :path
      t.string :verb
      t.integer :position
      t.boolean :landmark
      t.datetime :synced_at
      t.boolean :testable
      t.string :request_as
      t.json :required_parts
      t.string :operation
      t.timestamps
    end unless table_exists? :meta_actions    

    create_table :meta_businesses do |t|
      t.string :name
      t.string :identifier, null: false
      t.integer :position
      t.datetime :synced_at
      t.timestamps
    end unless table_exists? :meta_businesses    

    create_table :meta_columns do |t|
      t.string :record_name
      t.string :column_name
      t.string :sql_type
      t.string :column_type
      t.integer :column_limit
      t.string :comment
      t.boolean :defined_db
      t.boolean :defined_model
      t.boolean :belongs_enable
      t.string :belongs_table
      t.timestamps
    end unless table_exists? :meta_columns    

    create_table :meta_controllers do |t|
      t.string :namespace_identifier, null: false
      t.string :business_identifier, null: false
      t.string :controller_path, null: false
      t.string :controller_name, null: false
      t.datetime :synced_at
      t.integer :position
      t.timestamps
    end unless table_exists? :meta_controllers    

    create_table :meta_namespaces do |t|
      t.string :name
      t.string :identifier, null: false
      t.boolean :verify_organ
      t.boolean :verify_member
      t.boolean :verify_user
      t.timestamps
    end unless table_exists? :meta_namespaces    

    create_table :meta_operations do |t|
      t.string :action_name
      t.string :operation
      t.timestamps
    end unless table_exists? :meta_operations    

    create_table :meta_records do |t|
      t.string :name
      t.string :record_name
      t.string :table_name
      t.string :description
      t.boolean :defined_db
      t.boolean :customizable, comment: "是否允许用户定制"
      t.string :business_identifier
      t.timestamps
    end unless table_exists? :meta_records    

    create_table :statis_counter_days do |t|
      t.belongs_to :config, polymorphic: true
      t.integer :count
      t.json :values
      t.string :version
      t.integer :year
      t.integer :month
      t.integer :day
      t.date :date
      t.string :year_month
      t.timestamps
    end unless table_exists? :statis_counter_days    

    create_table :statis_counter_months do |t|
      t.belongs_to :config, polymorphic: true
      t.integer :count
      t.json :values
      t.string :version
      t.integer :year
      t.integer :month
      t.string :year_month
      t.timestamps
    end unless table_exists? :statis_counter_months    

    create_table :statis_counter_years do |t|
      t.belongs_to :config, polymorphic: true
      t.integer :count
      t.json :values
      t.string :version
      t.integer :year
      t.date :begin_on
      t.timestamps
    end unless table_exists? :statis_counter_years    

    create_table :solid_queue_job_counter_caches do |t|
      t.date :begin_on
      t.date :end_on
      t.string :note
      t.integer :count
      t.json :values
      t.date :today
      t.string :today_begin_id
      t.integer :version
      t.integer :counter_years_count
      t.integer :counter_months_count
      t.integer :counter_days_count
      t.string :queue_name
      t.timestamps
    end unless table_exists? :solid_queue_job_counter_caches    

    create_table :log_request_dailies do |t|
      t.integer :year
      t.integer :month
      t.integer :day
      t.date :date
      t.string :year_month
      t.string :identifier
      t.float :duration_avg
      t.float :duration_max
      t.float :duration_min
      t.integer :total
      t.timestamps
    end unless table_exists? :log_request_dailies    

    create_table :roled_roles do |t|
      t.string :name
      t.string :tip
      t.string :description
      t.boolean :visible
      t.json :role_hash
      t.json :business_hash
      t.string :subdomain
      t.string :with_mock_id
      t.timestamps
    end unless table_exists? :roled_roles    

    create_table :roled_caches do |t|
      t.string :str_role_ids
      t.json :roles_arr
      t.json :role_hash
      t.json :business_hash
      t.string :who_type
      t.boolean :mock
      t.timestamps
    end unless table_exists? :roled_caches    

    create_table :roled_cache_roles do |t|
      t.belongs_to :role
      t.belongs_to :cache
      t.timestamps
    end unless table_exists? :roled_cache_roles    

    create_table :roled_menus do |t|
      t.belongs_to :role
      t.string :controller_path
      t.string :action_name
      t.string :identifier
      t.string :icon
      t.integer :position
      t.string :namespace
      t.timestamps
    end unless table_exists? :roled_menus    

    create_table :roled_role_rules do |t|
      t.belongs_to :role
      t.string :business_identifier
      t.string :namespace_identifier
      t.string :controller_path
      t.string :action_name
      t.string :identifier
      t.string :params_name
      t.string :params_identifier
      t.timestamps
    end unless table_exists? :roled_role_rules    

    create_table :roled_role_types do |t|
      t.belongs_to :role
      t.string :who_type
      t.timestamps
    end unless table_exists? :roled_role_types    

    create_table :roled_role_whos do |t|
      t.belongs_to :role
      t.belongs_to :who, polymorphic: true
      t.boolean :mock
      t.timestamps
    end unless table_exists? :roled_role_whos    

    create_table :roled_tabs do |t|
      t.belongs_to :role
      t.string :name
      t.string :path
      t.string :icon
      t.integer :position
      t.string :namespace
      t.timestamps
    end unless table_exists? :roled_tabs    

    create_table :log_summary_dailies do |t|
      t.integer :year
      t.integer :month
      t.integer :day
      t.date :date
      t.string :year_month
      t.float :duration_avg
      t.float :duration_max
      t.float :duration_min
      t.integer :total
      t.timestamps
    end unless table_exists? :log_summary_dailies    

    create_table :debug_manies do |t|
      t.belongs_to :one
      t.string :name
      t.timestamps
    end unless table_exists? :debug_manies    

    create_table :debug_muches do |t|
      t.string :name
      t.timestamps
    end unless table_exists? :debug_muches    

    create_table :debug_ones do |t|
      t.string :name
      t.string :state
      t.timestamps
    end unless table_exists? :debug_ones    

    create_table :debug_throughs do |t|
      t.belongs_to :many
      t.belongs_to :much
      t.string :name
      t.timestamps
    end unless table_exists? :debug_throughs    

    create_table :log_queries do |t|
      t.string :uuid
      t.string :commit_uuid
      t.string :name
      t.boolean :async
      t.string :sql
      t.float :duration
      t.timestamps
    end unless table_exists? :log_queries    

    create_table :log_query_dailies do |t|
      t.integer :year
      t.integer :month
      t.integer :day
      t.date :date
      t.string :year_month
      t.string :identifier
      t.float :duration_avg
      t.float :duration_max
      t.float :duration_min
      t.integer :total
      t.timestamps
    end unless table_exists? :log_query_dailies    

    create_table :log_requests do |t|
      t.string :uuid
      t.string :path
      t.string :controller_name
      t.string :action_name
      t.json :params
      t.json :headers
      t.json :cookie
      t.json :session
      t.string :ip
      t.string :session_id
      t.string :format
      t.string :commit_uuid
      t.integer :status
      t.integer :duration
      t.float :view_duration
      t.float :db_duration
      t.integer :query_count
      t.integer :query_cached_count
      t.timestamps
    end unless table_exists? :log_requests    

    create_table :log_request_weeklies do |t|
      t.integer :year
      t.integer :cweek
      t.string :identifier
      t.float :duration_avg
      t.float :duration_max
      t.float :duration_min
      t.integer :total
      t.timestamps
    end unless table_exists? :log_request_weeklies    

    create_table :form_examples do |t|
      t.string :text
      t.string :textarea
      t.boolean :checkbox
      t.boolean :radio
      t.timestamps
    end unless table_exists? :form_examples    

    create_table :active_storage_blobs do |t|
      t.json :metadata
      t.string :key, null: false
      t.string :filename, null: false
      t.string :content_type
      t.integer :byte_size, null: false
      t.string :checksum
      t.string :service_name, null: false
      t.datetime :created_at, null: false
    end unless table_exists? :active_storage_blobs    

    create_table :active_storage_variant_records do |t|
      t.belongs_to :blob
      t.string :variation_digest, null: false
      t.timestamps
    end unless table_exists? :active_storage_variant_records    

    create_table :active_storage_attachments do |t|
      t.belongs_to :record, polymorphic: true
      t.belongs_to :blob
      t.string :name, null: false
      t.timestamps
    end unless table_exists? :active_storage_attachments    

    create_table :doc_maps do |t|
      t.string :name
      t.string :xx
      t.json :mappings
      t.timestamps
    end unless table_exists? :doc_maps    

    create_table :doc_subjects do |t|
      t.string :markdown
      t.string :title
      t.string :html
      t.string :name
      t.string :controller_path
      t.string :action_name
      t.json :path_params
      t.json :request_params
      t.json :request_comments
      t.json :request_headers
      t.string :request_type
      t.json :request_body
      t.integer :response_status
      t.json :response_headers
      t.string :response_type
      t.json :response_body
      t.json :response_comments
      t.string :note
      t.datetime :synced_at
      t.timestamps
    end unless table_exists? :doc_subjects    

    create_table :action_text_rich_texts do |t|
      t.belongs_to :record, polymorphic: true
      t.string :body
      t.string :name, null: false
      t.timestamps
      t.index [:record_type, :record_id, :name], unique: true, name: "index_action_text_rich_texts_uniqueness"
    end unless table_exists? :action_text_rich_texts    
  end

end
