# This file is auto-generated from the current state of the database. Instead
# of editing this file, please use the migrations feature of Active Record to
# incrementally modify your database, and then regenerate this schema definition.
#
# This file is the source Rails uses to define your schema when running `bin/rails
# db:schema:load`. When creating a new database, `bin/rails db:schema:load` tends to
# be faster and is potentially less error prone than running all of your
# migrations from scratch. Old migrations may fail to apply correctly if those
# migrations use external dependencies or application code.
#
# It's strongly recommended that you check this file into your version control system.

ActiveRecord::Schema[8.2].define(version: 2026_12_14_071907) do
# Could not dump table "action_mailbox_inbound_emails" because of following StandardError
#   Unknown type 'uuid' for column 'id'


  create_table "action_text_rich_texts", force: :cascade do |t|
    t.string "record_type"
    t.integer "record_id"
    t.string "body"
    t.string "name", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["record_type", "record_id", "name"], name: "index_action_text_rich_texts_uniqueness", unique: true
    t.index ["record_type", "record_id"], name: "index_action_text_rich_texts_on_record"
  end

  create_table "active_storage_attachments", force: :cascade do |t|
    t.string "record_type"
    t.integer "record_id"
    t.integer "blob_id"
    t.string "name", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["blob_id"], name: "index_active_storage_attachments_on_blob_id"
    t.index ["record_type", "record_id"], name: "index_active_storage_attachments_on_record"
  end

  create_table "active_storage_blobs", force: :cascade do |t|
    t.json "metadata"
    t.string "key", null: false
    t.string "filename", null: false
    t.string "content_type"
    t.integer "byte_size", null: false
    t.string "checksum"
    t.string "service_name", null: false
    t.datetime "created_at", null: false
  end

  create_table "active_storage_variant_records", force: :cascade do |t|
    t.integer "blob_id"
    t.string "variation_digest", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["blob_id"], name: "index_active_storage_variant_records_on_blob_id"
  end

  create_table "alipay_apps", force: :cascade do |t|
    t.integer "organ_id"
    t.string "type"
    t.string "name"
    t.string "appid"
    t.string "private_rsa"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["organ_id"], name: "index_alipay_apps_on_organ_id"
  end

  create_table "attend_absence_stats", force: :cascade do |t|
    t.integer "member_id"
    t.string "year"
    t.float "annual_days"
    t.float "annual_add"
    t.float "left_annual_days"
    t.float "vacation_days"
    t.string "details"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["member_id"], name: "index_attend_absence_stats_on_member_id"
  end

  create_table "attend_absences", force: :cascade do |t|
    t.integer "member_id"
    t.integer "merged_id"
    t.string "type"
    t.string "state"
    t.float "hours"
    t.string "kind"
    t.datetime "start_at"
    t.datetime "finish_at"
    t.string "note"
    t.string "comment"
    t.boolean "redeeming"
    t.json "redeeming_days"
    t.boolean "processed"
    t.boolean "divided"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["member_id"], name: "index_attend_absences_on_member_id"
    t.index ["merged_id"], name: "index_attend_absences_on_merged_id"
  end

  create_table "attend_attendance_logs", force: :cascade do |t|
    t.integer "member_id"
    t.integer "attendance_id"
    t.string "source"
    t.string "state"
    t.string "name"
    t.datetime "record_at"
    t.boolean "processed"
    t.string "kind"
    t.string "note"
    t.string "record_at_str"
    t.string "number"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["attendance_id"], name: "index_attend_attendance_logs_on_attendance_id"
    t.index ["member_id"], name: "index_attend_attendance_logs_on_member_id"
  end

  create_table "attend_attendance_settings", force: :cascade do |t|
    t.integer "member_id"
    t.date "effect_on"
    t.date "expire_on"
    t.string "on_time"
    t.string "off_time"
    t.string "note"
    t.string "state"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["member_id"], name: "index_attend_attendance_settings_on_member_id"
  end

  create_table "attend_attendance_stats", force: :cascade do |t|
    t.integer "member_id"
    t.integer "financial_month_id"
    t.string "costed_absence"
    t.string "redeeming_absence"
    t.string "free_absence"
    t.integer "allowance_days"
    t.integer "late_days"
    t.float "absence_redeeming_hours"
    t.float "cost_absence_hours"
    t.float "holiday_redeeming_hours"
    t.boolean "processed"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["financial_month_id"], name: "index_attend_attendance_stats_on_financial_month_id"
    t.index ["member_id"], name: "index_attend_attendance_stats_on_member_id"
  end

  create_table "attend_attendances", force: :cascade do |t|
    t.integer "member_id"
    t.integer "interval_absence_id"
    t.integer "late_absence_id"
    t.integer "leave_absence_id"
    t.integer "late_minutes"
    t.integer "leave_minutes"
    t.float "overtime_hours"
    t.float "attend_hours"
    t.float "interval_hours"
    t.float "total_hours"
    t.date "attend_on"
    t.datetime "start_at"
    t.datetime "finish_at"
    t.datetime "interval_start_at"
    t.datetime "interval_finish_at"
    t.string "kind"
    t.integer "absence_minutes"
    t.boolean "absence_redeeming"
    t.json "lost_logs"
    t.boolean "workday"
    t.boolean "processed"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["interval_absence_id"], name: "index_attend_attendances_on_interval_absence_id"
    t.index ["late_absence_id"], name: "index_attend_attendances_on_late_absence_id"
    t.index ["leave_absence_id"], name: "index_attend_attendances_on_leave_absence_id"
    t.index ["member_id"], name: "index_attend_attendances_on_member_id"
  end

  create_table "attend_extra_days", force: :cascade do |t|
    t.integer "organ_id"
    t.date "the_day"
    t.string "name"
    t.string "kind"
    t.string "scope"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["organ_id"], name: "index_attend_extra_days_on_organ_id"
  end

  create_table "attend_financial_months", force: :cascade do |t|
    t.integer "organ_id"
    t.date "begin_date"
    t.date "end_date"
    t.string "working_days"
    t.string "color"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["organ_id"], name: "index_attend_financial_months_on_organ_id"
  end

  create_table "attend_overtimes", force: :cascade do |t|
    t.integer "member_id"
    t.datetime "start_at"
    t.datetime "finish_at"
    t.string "note"
    t.string "comment"
    t.float "hours"
    t.string "state"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["member_id"], name: "index_attend_overtimes_on_member_id"
  end

  create_table "auditor_approvals", force: :cascade do |t|
    t.string "approving_type"
    t.integer "approving_id"
    t.string "operator_type"
    t.integer "operator_id"
    t.boolean "approved"
    t.json "pending_changes"
    t.json "related_changes"
    t.string "comment"
    t.datetime "approved_at"
    t.integer "unapproved_approvals_count"
    t.string "state"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["approving_type", "approving_id"], name: "index_auditor_approvals_on_approving"
    t.index ["operator_type", "operator_id"], name: "index_auditor_approvals_on_operator"
  end

  create_table "auditor_audits", force: :cascade do |t|
    t.string "audited_type"
    t.integer "audited_id"
    t.string "operator_type"
    t.integer "operator_id"
    t.string "type"
    t.string "action"
    t.json "audited_changes"
    t.json "related_changes"
    t.json "extra"
    t.string "note"
    t.string "remote_ip"
    t.string "controller_path"
    t.string "action_name"
    t.datetime "created_at", null: false
    t.index ["audited_type", "audited_id"], name: "index_auditor_audits_on_audited"
    t.index ["operator_type", "operator_id"], name: "index_auditor_audits_on_operator"
  end

  create_table "auditor_verifications", force: :cascade do |t|
    t.integer "member_id"
    t.integer "job_title_id"
    t.string "verified_type"
    t.integer "verified_id"
    t.integer "verifier_id"
    t.string "state"
    t.string "note"
    t.integer "position"
    t.boolean "confirmed"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["job_title_id"], name: "index_auditor_verifications_on_job_title_id"
    t.index ["member_id"], name: "index_auditor_verifications_on_member_id"
    t.index ["verified_type", "verified_id"], name: "index_auditor_verifications_on_verified"
    t.index ["verifier_id"], name: "index_auditor_verifications_on_verifier_id"
  end

  create_table "auditor_verifiers", force: :cascade do |t|
    t.integer "member_id"
    t.integer "job_title_id"
    t.string "verifiable_type"
    t.integer "verifiable_id"
    t.string "name"
    t.integer "position"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["job_title_id"], name: "index_auditor_verifiers_on_job_title_id"
    t.index ["member_id"], name: "index_auditor_verifiers_on_member_id"
    t.index ["verifiable_type", "verifiable_id"], name: "index_auditor_verifiers_on_verifiable"
  end

  create_table "auth_app_views", force: :cascade do |t|
    t.integer "app_id"
    t.string "session_id"
    t.datetime "view_at"
    t.boolean "starred"
    t.boolean "official"
    t.integer "position"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["app_id"], name: "index_auth_app_views_on_app_id"
  end

  create_table "auth_apps", force: :cascade do |t|
    t.integer "creator_id"
    t.string "name"
    t.string "appid"
    t.string "key"
    t.string "host"
    t.string "note"
    t.boolean "enabled"
    t.boolean "official"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["creator_id"], name: "index_auth_apps_on_creator_id"
  end

  create_table "auth_oauth_users", force: :cascade do |t|
    t.integer "user_id"
    t.integer "organ_id"
    t.string "provider"
    t.string "session_key"
    t.string "remark"
    t.string "name"
    t.string "avatar_url"
    t.string "appid"
    t.string "app_name"
    t.string "scene_tag"
    t.string "uid"
    t.string "unionid"
    t.string "access_token"
    t.datetime "expires_at"
    t.string "refresh_token"
    t.boolean "agency_oauth"
    t.datetime "unsubscribe_at"
    t.string "scope"
    t.string "type"
    t.string "state"
    t.json "extra"
    t.string "identity"
    t.datetime "online_at"
    t.datetime "offline_at"
    t.boolean "confirmed"
    t.string "source"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["organ_id"], name: "index_auth_oauth_users_on_organ_id"
    t.index ["type", "uid", "identity"], name: "index_auth_oauth_users_on_type_and_uid_and_identity", unique: true
    t.index ["user_id"], name: "index_auth_oauth_users_on_user_id"
  end

  create_table "auth_sessions", id: :string, force: :cascade do |t|
    t.integer "from_organ_id"
    t.integer "user_id"
    t.integer "member_id"
    t.string "host"
    t.string "ip_address"
    t.string "user_agent"
    t.string "identity"
    t.datetime "expires_at"
    t.integer "access_counter"
    t.boolean "mock_user"
    t.string "business"
    t.string "appid"
    t.string "uid"
    t.string "session_id"
    t.datetime "online_at"
    t.datetime "offline_at"
    t.string "encrypted_token"
    t.string "auth_appid"
    t.string "suite_id"
    t.string "corp_userid"
    t.boolean "mock_member"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["from_organ_id"], name: "index_auth_sessions_on_from_organ_id"
    t.index ["member_id"], name: "index_auth_sessions_on_member_id"
    t.index ["user_id"], name: "index_auth_sessions_on_user_id"
  end

  create_table "auth_user_invites", force: :cascade do |t|
    t.integer "user_id"
    t.integer "inviter_id"
    t.string "code"
    t.string "scene"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["inviter_id"], name: "index_auth_user_invites_on_inviter_id"
    t.index ["user_id"], name: "index_auth_user_invites_on_user_id"
  end

  create_table "auth_user_taggeds", force: :cascade do |t|
    t.integer "user_id"
    t.integer "user_tag_id"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["user_id"], name: "index_auth_user_taggeds_on_user_id"
    t.index ["user_tag_id"], name: "index_auth_user_taggeds_on_user_tag_id"
  end

  create_table "auth_user_tags", force: :cascade do |t|
    t.integer "organ_id"
    t.string "user_tagging_type"
    t.integer "user_tagging_id"
    t.string "name"
    t.integer "user_taggeds_count"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["organ_id"], name: "index_auth_user_tags_on_organ_id"
    t.index ["user_tagging_type", "user_tagging_id"], name: "index_auth_user_tags_on_user_tagging"
  end

  create_table "auth_users", force: :cascade do |t|
    t.integer "cache_id"
    t.integer "mock_cache_id"
    t.string "name"
    t.string "password_digest"
    t.string "locale"
    t.string "timezone"
    t.datetime "last_login_at"
    t.string "last_login_ip"
    t.boolean "disabled"
    t.string "source"
    t.string "invite_code"
    t.boolean "admin"
    t.string "notifiable_types"
    t.json "counters"
    t.integer "showtime"
    t.boolean "accept_email"
    t.integer "promote_goods_count"
    t.integer "pomodoro"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["cache_id"], name: "index_auth_users_on_cache_id"
    t.index ["mock_cache_id"], name: "index_auth_users_on_mock_cache_id"
  end

  create_table "auth_verify_tokens", force: :cascade do |t|
    t.string "type"
    t.string "token"
    t.datetime "expires_at"
    t.string "identity"
    t.integer "access_counter"
    t.string "uuid"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "bench_facilitate_indicators", force: :cascade do |t|
    t.integer "facilitate_id"
    t.integer "facilitate_taxon_id"
    t.integer "indicator_id"
    t.string "note"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["facilitate_id"], name: "index_bench_facilitate_indicators_on_facilitate_id"
    t.index ["facilitate_taxon_id"], name: "index_bench_facilitate_indicators_on_facilitate_taxon_id"
    t.index ["indicator_id"], name: "index_bench_facilitate_indicators_on_indicator_id"
  end

  create_table "bench_facilitate_provides", force: :cascade do |t|
    t.integer "organ_id"
    t.integer "provider_id"
    t.integer "facilitate_id"
    t.integer "provide_id"
    t.string "note"
    t.boolean "default"
    t.integer "facilitatings_count"
    t.integer "facilitators_count"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["facilitate_id"], name: "index_bench_facilitate_provides_on_facilitate_id"
    t.index ["organ_id"], name: "index_bench_facilitate_provides_on_organ_id"
    t.index ["provide_id"], name: "index_bench_facilitate_provides_on_provide_id"
    t.index ["provider_id"], name: "index_bench_facilitate_provides_on_provider_id"
  end

  create_table "bench_facilitate_resells", force: :cascade do |t|
    t.integer "organ_id"
    t.integer "seller_id"
    t.integer "facilitate_id"
    t.integer "provide_id"
    t.string "name"
    t.decimal "price"
    t.decimal "advance_price"
    t.json "card_price"
    t.json "wallet_price"
    t.json "extra"
    t.string "unit"
    t.decimal "quantity"
    t.decimal "unified_quantity"
    t.decimal "invest_ratio"
    t.string "good_type"
    t.decimal "step"
    t.string "note"
    t.integer "facilitatings_count"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["facilitate_id"], name: "index_bench_facilitate_resells_on_facilitate_id"
    t.index ["organ_id"], name: "index_bench_facilitate_resells_on_organ_id"
    t.index ["provide_id"], name: "index_bench_facilitate_resells_on_provide_id"
    t.index ["seller_id"], name: "index_bench_facilitate_resells_on_seller_id"
  end

  create_table "bench_facilitate_taxon_hierarchies", id: false, force: :cascade do |t|
    t.integer "ancestor_id", null: false
    t.integer "descendant_id", null: false
    t.integer "generations", null: false
    t.datetime "created_at"
    t.datetime "updated_at"
    t.index ["ancestor_id", "descendant_id", "generations"], name: "bench/facilitate_taxon_anc_desc_idx", unique: true
    t.index ["ancestor_id"], name: "index_bench_facilitate_taxon_hierarchies_on_ancestor_id"
    t.index ["descendant_id"], name: "index_bench_facilitate_taxon_hierarchies_on_descendant_id"
  end

  create_table "bench_facilitate_taxons", force: :cascade do |t|
    t.integer "parent_id"
    t.integer "organ_id"
    t.integer "taxon_id"
    t.json "parent_ancestors"
    t.string "name"
    t.string "color"
    t.string "description"
    t.integer "position"
    t.integer "facilitates_count"
    t.integer "indicators_count"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["organ_id"], name: "index_bench_facilitate_taxons_on_organ_id"
    t.index ["parent_id"], name: "index_bench_facilitate_taxons_on_parent_id"
    t.index ["taxon_id"], name: "index_bench_facilitate_taxons_on_taxon_id"
  end

  create_table "bench_facilitates", force: :cascade do |t|
    t.integer "organ_id"
    t.integer "standard_id"
    t.integer "facilitate_taxon_id"
    t.string "name"
    t.decimal "price"
    t.decimal "advance_price"
    t.json "card_price"
    t.json "wallet_price"
    t.json "extra"
    t.string "unit"
    t.integer "quantity"
    t.integer "unified_quantity"
    t.decimal "invest_ratio"
    t.string "good_type"
    t.decimal "step"
    t.string "description"
    t.string "qr_prefix"
    t.boolean "published"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["facilitate_taxon_id"], name: "index_bench_facilitates_on_facilitate_taxon_id"
    t.index ["organ_id"], name: "index_bench_facilitates_on_organ_id"
    t.index ["standard_id"], name: "index_bench_facilitates_on_standard_id"
  end

  create_table "bench_facilitatings", force: :cascade do |t|
    t.integer "organ_id"
    t.integer "user_id"
    t.integer "member_id"
    t.integer "wallet_payment_id"
    t.integer "item_id"
    t.integer "facilitate_id"
    t.integer "facilitator_id"
    t.integer "provide_id"
    t.datetime "start_at"
    t.datetime "finish_at"
    t.datetime "estimate_start_at"
    t.datetime "estimate_finish_at"
    t.json "extra"
    t.boolean "confirmed"
    t.string "name"
    t.decimal "price"
    t.decimal "advance_price"
    t.json "card_price"
    t.json "wallet_price"
    t.string "unit"
    t.decimal "quantity"
    t.decimal "unified_quantity"
    t.decimal "invest_ratio"
    t.string "good_type"
    t.decimal "step"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["facilitate_id"], name: "index_bench_facilitatings_on_facilitate_id"
    t.index ["facilitator_id"], name: "index_bench_facilitatings_on_facilitator_id"
    t.index ["item_id"], name: "index_bench_facilitatings_on_item_id"
    t.index ["member_id"], name: "index_bench_facilitatings_on_member_id"
    t.index ["organ_id"], name: "index_bench_facilitatings_on_organ_id"
    t.index ["provide_id"], name: "index_bench_facilitatings_on_provide_id"
    t.index ["user_id"], name: "index_bench_facilitatings_on_user_id"
    t.index ["wallet_payment_id"], name: "index_bench_facilitatings_on_wallet_payment_id"
  end

  create_table "bench_facilitators", force: :cascade do |t|
    t.integer "facilitate_id"
    t.integer "organ_id"
    t.integer "member_id"
    t.string "name"
    t.string "description"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["facilitate_id"], name: "index_bench_facilitators_on_facilitate_id"
    t.index ["member_id"], name: "index_bench_facilitators_on_member_id"
    t.index ["organ_id"], name: "index_bench_facilitators_on_organ_id"
  end

  create_table "bench_indicators", force: :cascade do |t|
    t.integer "taxon_id"
    t.string "name"
    t.string "description"
    t.string "unit"
    t.decimal "reference_min"
    t.decimal "reference_max"
    t.string "target_source"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["taxon_id"], name: "index_bench_indicators_on_taxon_id"
  end

  create_table "bench_mileposts", force: :cascade do |t|
    t.integer "organ_id"
    t.string "name"
    t.integer "position"
    t.integer "project_mileposts_count"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["organ_id"], name: "index_bench_mileposts_on_organ_id"
  end

  create_table "bench_project_facilitates", force: :cascade do |t|
    t.integer "project_id"
    t.integer "facilitate_taxon_id"
    t.integer "facilitate_id"
    t.integer "provider_id"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["facilitate_id"], name: "index_bench_project_facilitates_on_facilitate_id"
    t.index ["facilitate_taxon_id"], name: "index_bench_project_facilitates_on_facilitate_taxon_id"
    t.index ["project_id"], name: "index_bench_project_facilitates_on_project_id"
    t.index ["provider_id"], name: "index_bench_project_facilitates_on_provider_id"
  end

  create_table "bench_project_indicators", force: :cascade do |t|
    t.integer "project_id"
    t.integer "indicator_id"
    t.date "recorded_on"
    t.datetime "recorded_at"
    t.string "value"
    t.string "source"
    t.string "comment"
    t.string "state"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["indicator_id"], name: "index_bench_project_indicators_on_indicator_id"
    t.index ["project_id"], name: "index_bench_project_indicators_on_project_id"
  end

  create_table "bench_project_mileposts", force: :cascade do |t|
    t.integer "project_id"
    t.integer "milepost_id"
    t.date "recorded_on"
    t.boolean "current"
    t.string "milepost_name"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["milepost_id"], name: "index_bench_project_mileposts_on_milepost_id"
    t.index ["project_id"], name: "index_bench_project_mileposts_on_project_id"
  end

  create_table "bench_project_stages", force: :cascade do |t|
    t.string "name"
    t.date "begin_on"
    t.date "end_on"
    t.string "note"
    t.integer "projects_count"
    t.decimal "fund_budget"
    t.decimal "fund_expense"
    t.decimal "budget_amount"
    t.decimal "expense_amount"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "bench_project_webhooks", force: :cascade do |t|
    t.integer "project_id"
    t.json "origin_data"
    t.json "valuable_data"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["project_id"], name: "index_bench_project_webhooks_on_project_id"
  end

  create_table "bench_projects", force: :cascade do |t|
    t.integer "organ_id"
    t.integer "taxon_id"
    t.string "name"
    t.string "description"
    t.string "state"
    t.json "extra"
    t.decimal "fund_budget"
    t.decimal "fund_expense"
    t.decimal "budget_amount"
    t.decimal "expense_amount"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["organ_id"], name: "index_bench_projects_on_organ_id"
    t.index ["taxon_id"], name: "index_bench_projects_on_taxon_id"
  end

  create_table "bench_provides", force: :cascade do |t|
    t.integer "organ_id"
    t.integer "provider_id"
    t.string "name"
    t.string "invite_token"
    t.integer "facilitate_provides_count"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["organ_id"], name: "index_bench_provides_on_organ_id"
    t.index ["provider_id"], name: "index_bench_provides_on_provider_id"
  end

  create_table "bench_task_hierarchies", id: false, force: :cascade do |t|
    t.integer "ancestor_id", null: false
    t.integer "descendant_id", null: false
    t.integer "generations", null: false
    t.datetime "created_at"
    t.datetime "updated_at"
    t.index ["ancestor_id", "descendant_id", "generations"], name: "bench/task_anc_desc_idx", unique: true
    t.index ["ancestor_id"], name: "index_bench_task_hierarchies_on_ancestor_id"
    t.index ["descendant_id"], name: "index_bench_task_hierarchies_on_descendant_id"
  end

  create_table "bench_task_template_hierarchies", id: false, force: :cascade do |t|
    t.integer "ancestor_id", null: false
    t.integer "descendant_id", null: false
    t.integer "generations", null: false
    t.datetime "created_at"
    t.datetime "updated_at"
    t.index ["ancestor_id", "descendant_id", "generations"], name: "bench/task_template_anc_desc_idx", unique: true
    t.index ["ancestor_id"], name: "index_bench_task_template_hierarchies_on_ancestor_id"
    t.index ["descendant_id"], name: "index_bench_task_template_hierarchies_on_descendant_id"
  end

  create_table "bench_task_templates", force: :cascade do |t|
    t.integer "parent_id"
    t.integer "taxon_id"
    t.integer "organ_id"
    t.integer "department_id"
    t.integer "job_title_id"
    t.integer "member_id"
    t.json "parent_ancestors"
    t.string "title"
    t.integer "position"
    t.string "color"
    t.string "repeat_type"
    t.json "repeat_days"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["department_id"], name: "index_bench_task_templates_on_department_id"
    t.index ["job_title_id"], name: "index_bench_task_templates_on_job_title_id"
    t.index ["member_id"], name: "index_bench_task_templates_on_member_id"
    t.index ["organ_id"], name: "index_bench_task_templates_on_organ_id"
    t.index ["parent_id"], name: "index_bench_task_templates_on_parent_id"
    t.index ["taxon_id"], name: "index_bench_task_templates_on_taxon_id"
  end

  create_table "bench_task_timers", force: :cascade do |t|
    t.integer "task_id"
    t.integer "duration"
    t.datetime "finish_at"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["task_id"], name: "index_bench_task_timers_on_task_id"
  end

  create_table "bench_tasks", force: :cascade do |t|
    t.integer "user_id"
    t.integer "organ_id"
    t.integer "department_id"
    t.integer "job_title_id"
    t.integer "member_id"
    t.integer "project_id"
    t.integer "task_template_id"
    t.integer "parent_id"
    t.string "title"
    t.integer "position"
    t.string "note"
    t.integer "estimated_time"
    t.integer "actual_time"
    t.datetime "done_at"
    t.integer "children_count"
    t.datetime "start_at"
    t.string "serial_number"
    t.decimal "cost_fund"
    t.integer "cost_stock"
    t.date "deadline_on"
    t.string "state"
    t.string "focus"
    t.json "parent_ancestors"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["department_id"], name: "index_bench_tasks_on_department_id"
    t.index ["job_title_id"], name: "index_bench_tasks_on_job_title_id"
    t.index ["member_id"], name: "index_bench_tasks_on_member_id"
    t.index ["organ_id"], name: "index_bench_tasks_on_organ_id"
    t.index ["parent_id"], name: "index_bench_tasks_on_parent_id"
    t.index ["project_id"], name: "index_bench_tasks_on_project_id"
    t.index ["task_template_id"], name: "index_bench_tasks_on_task_template_id"
    t.index ["user_id"], name: "index_bench_tasks_on_user_id"
  end

  create_table "bench_taxon_facilitates", force: :cascade do |t|
    t.integer "taxon_id"
    t.integer "facilitate_id"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["facilitate_id"], name: "index_bench_taxon_facilitates_on_facilitate_id"
    t.index ["taxon_id"], name: "index_bench_taxon_facilitates_on_taxon_id"
  end

  create_table "bench_taxon_indicators", force: :cascade do |t|
    t.integer "taxon_id"
    t.integer "indicator_id"
    t.integer "weight"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["indicator_id"], name: "index_bench_taxon_indicators_on_indicator_id"
    t.index ["taxon_id"], name: "index_bench_taxon_indicators_on_taxon_id"
  end

  create_table "bench_taxons", force: :cascade do |t|
    t.string "record_name"
    t.string "name"
    t.integer "projects_count"
    t.json "parameters"
    t.decimal "fund_budget"
    t.decimal "fund_expense"
    t.decimal "budget_amount"
    t.decimal "expense_amount"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "cms_audio_tags", force: :cascade do |t|
    t.integer "audio_id"
    t.integer "tag_id"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["audio_id"], name: "index_cms_audio_tags_on_audio_id"
    t.index ["tag_id"], name: "index_cms_audio_tags_on_tag_id"
  end

  create_table "cms_audios", force: :cascade do |t|
    t.integer "author_id"
    t.integer "organ_id"
    t.string "title"
    t.string "state"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["author_id"], name: "index_cms_audios_on_author_id"
    t.index ["organ_id"], name: "index_cms_audios_on_organ_id"
  end

  create_table "cms_carousels", force: :cascade do |t|
    t.integer "organ_id"
    t.string "title"
    t.integer "position"
    t.string "link"
    t.boolean "enabled"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["organ_id"], name: "index_cms_carousels_on_organ_id"
  end

  create_table "cms_catalogs", force: :cascade do |t|
    t.integer "organ_id"
    t.string "title"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["organ_id"], name: "index_cms_catalogs_on_organ_id"
  end

  create_table "cms_covers", force: :cascade do |t|
    t.integer "organ_id"
    t.string "title"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["organ_id"], name: "index_cms_covers_on_organ_id"
  end

  create_table "cms_posts", force: :cascade do |t|
    t.integer "organ_id"
    t.integer "catalog_id"
    t.string "title"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["catalog_id"], name: "index_cms_posts_on_catalog_id"
    t.index ["organ_id"], name: "index_cms_posts_on_organ_id"
  end

  create_table "cms_progressions", force: :cascade do |t|
    t.integer "user_id"
    t.string "progressive_type"
    t.integer "progressive_id"
    t.decimal "ratio"
    t.decimal "time"
    t.decimal "duration"
    t.string "state"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["progressive_type", "progressive_id"], name: "index_cms_progressions_on_progressive"
    t.index ["user_id"], name: "index_cms_progressions_on_user_id"
  end

  create_table "cms_tags", force: :cascade do |t|
    t.string "name"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "cms_videos", force: :cascade do |t|
    t.integer "author_id"
    t.integer "organ_id"
    t.integer "video_taxon_id"
    t.string "title"
    t.integer "share_count"
    t.integer "view_count"
    t.integer "liked_count"
    t.integer "comments_count"
    t.string "water_mark_job"
    t.string "state"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["author_id"], name: "index_cms_videos_on_author_id"
    t.index ["organ_id"], name: "index_cms_videos_on_organ_id"
    t.index ["video_taxon_id"], name: "index_cms_videos_on_video_taxon_id"
  end

  create_table "com_acme_accounts", force: :cascade do |t|
    t.string "email"
    t.string "kid"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "com_acme_domains", force: :cascade do |t|
    t.integer "acme_servicer_id"
    t.string "domain"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["acme_servicer_id"], name: "index_com_acme_domains_on_acme_servicer_id"
  end

  create_table "com_acme_identifiers", force: :cascade do |t|
    t.integer "acme_order_id"
    t.string "type"
    t.string "identifier"
    t.string "file_name"
    t.string "file_content"
    t.string "token"
    t.string "record_name"
    t.string "record_content"
    t.string "domain"
    t.string "domain_root"
    t.boolean "wildcard"
    t.string "url"
    t.string "status"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["acme_order_id"], name: "index_com_acme_identifiers_on_acme_order_id"
  end

  create_table "com_acme_orders", force: :cascade do |t|
    t.integer "acme_account_id"
    t.string "orderid"
    t.string "url"
    t.datetime "issued_at"
    t.datetime "expire_at"
    t.json "identifiers"
    t.string "sync_host"
    t.string "sync_path"
    t.string "status"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["acme_account_id"], name: "index_com_acme_orders_on_acme_account_id"
  end

  create_table "com_acme_servicers", force: :cascade do |t|
    t.string "type"
    t.string "key"
    t.string "secret"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "com_blob_defaults", force: :cascade do |t|
    t.string "record_class"
    t.string "name"
    t.string "macro"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "com_blob_pdfs", force: :cascade do |t|
    t.string "url"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "com_blob_temps", force: :cascade do |t|
    t.string "note"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "com_cache_lists", force: :cascade do |t|
    t.string "path"
    t.string "key"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "com_csps", force: :cascade do |t|
    t.string "document_uri"
    t.string "referrer"
    t.string "violated_directive"
    t.string "effective_directive"
    t.string "original_policy"
    t.string "disposition"
    t.string "blocked_uri"
    t.string "line_number"
    t.string "column_number"
    t.string "source_file"
    t.string "status_code"
    t.string "script_sample"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "com_detector_bots", force: :cascade do |t|
    t.integer "detector_id"
    t.string "type"
    t.string "hook_url"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["detector_id"], name: "index_com_detector_bots_on_detector_id"
  end

  create_table "com_detector_logs", force: :cascade do |t|
    t.integer "detector_id"
    t.string "error"
    t.string "type"
    t.string "status"
    t.string "body"
    t.datetime "started_at"
    t.integer "spend"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["detector_id"], name: "index_com_detector_logs_on_detector_id"
  end

  create_table "com_detectors", force: :cascade do |t|
    t.string "name"
    t.string "url"
    t.date "expire_on"
    t.string "note"
    t.boolean "enabled"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "com_err_bots", force: :cascade do |t|
    t.string "base_url"
    t.string "type"
    t.string "hook_key"
    t.string "hook_url"
    t.boolean "first_time"
    t.string "secret"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "com_err_notices", force: :cascade do |t|
    t.integer "err_bot_id"
    t.string "controller_name"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["err_bot_id"], name: "index_com_err_notices_on_err_bot_id"
  end

  create_table "com_err_summaries", force: :cascade do |t|
    t.string "controller_name"
    t.string "action_name"
    t.string "exception_object"
    t.integer "errs_count"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "com_errs", force: :cascade do |t|
    t.string "path"
    t.string "controller_name"
    t.string "action_name"
    t.string "exception"
    t.string "exception_object"
    t.json "exception_backtrace"
    t.json "params"
    t.json "headers"
    t.json "cookie"
    t.json "session"
    t.string "ip"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "com_filter_columns", force: :cascade do |t|
    t.integer "filter_id"
    t.string "column"
    t.string "value"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["filter_id"], name: "index_com_filter_columns_on_filter_id"
  end

  create_table "com_filters", force: :cascade do |t|
    t.integer "organ_id"
    t.string "controller_path", null: false
    t.string "action_name"
    t.string "name"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["controller_path", "action_name"], name: "index_com_filters_on_controller_path_and_action_name"
    t.index ["organ_id"], name: "index_com_filters_on_organ_id"
  end

  create_table "com_infos", force: :cascade do |t|
    t.string "code"
    t.string "value"
    t.string "version"
    t.string "platform"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "com_ssh_keys", force: :cascade do |t|
    t.integer "user_id"
    t.string "host"
    t.string "ssh_user"
    t.string "private_key"
    t.string "public_key"
    t.string "fingerprint"
    t.json "extra"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["user_id"], name: "index_com_ssh_keys_on_user_id"
  end

  create_table "com_state_hierarchies", id: false, force: :cascade do |t|
    t.integer "ancestor_id", null: false
    t.integer "descendant_id", null: false
    t.integer "generations", null: false
    t.datetime "created_at"
    t.datetime "updated_at"
    t.index ["ancestor_id", "descendant_id", "generations"], name: "com/state_anc_desc_idx", unique: true
    t.index ["ancestor_id"], name: "index_com_state_hierarchies_on_ancestor_id"
    t.index ["descendant_id"], name: "index_com_state_hierarchies_on_descendant_id"
  end

  create_table "com_states", id: :string, force: :cascade do |t|
    t.integer "user_id"
    t.integer "organ_id"
    t.string "parent_id"
    t.string "host"
    t.string "path"
    t.string "controller_path"
    t.string "action_name"
    t.string "request_method"
    t.string "referer"
    t.json "params"
    t.json "body"
    t.json "cookie"
    t.string "session_id"
    t.json "session"
    t.string "auth_token"
    t.boolean "destroyable"
    t.boolean "skip_back"
    t.json "parent_ancestors"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["organ_id"], name: "index_com_states_on_organ_id"
    t.index ["user_id"], name: "index_com_states_on_user_id"
  end

  create_table "crm_agencies", force: :cascade do |t|
    t.string "agent_type"
    t.integer "agent_id"
    t.string "client_type"
    t.integer "client_id"
    t.string "relation"
    t.decimal "commission_ratio"
    t.string "note"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["agent_type", "agent_id"], name: "index_crm_agencies_on_agent"
    t.index ["client_type", "client_id"], name: "index_crm_agencies_on_client"
  end

  create_table "crm_client_hierarchies", id: false, force: :cascade do |t|
    t.integer "ancestor_id", null: false
    t.integer "descendant_id", null: false
    t.integer "generations", null: false
    t.datetime "created_at"
    t.datetime "updated_at"
    t.index ["ancestor_id", "descendant_id", "generations"], name: "crm/client_anc_desc_idx", unique: true
    t.index ["ancestor_id"], name: "index_crm_client_hierarchies_on_ancestor_id"
    t.index ["descendant_id"], name: "index_crm_client_hierarchies_on_descendant_id"
  end

  create_table "crm_clients", force: :cascade do |t|
    t.integer "parent_id"
    t.integer "organ_id"
    t.integer "client_organ_id"
    t.json "parent_ancestors"
    t.string "name"
    t.json "settings"
    t.integer "wallets_count"
    t.integer "cards_count"
    t.integer "orders_count"
    t.integer "addresses_count"
    t.integer "items_count"
    t.integer "carts_count"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["client_organ_id"], name: "index_crm_clients_on_client_organ_id"
    t.index ["organ_id"], name: "index_crm_clients_on_organ_id"
    t.index ["parent_id"], name: "index_crm_clients_on_parent_id"
  end

  create_table "crm_contacts", force: :cascade do |t|
    t.integer "organ_id"
    t.integer "client_member_id"
    t.integer "client_user_id"
    t.integer "client_id"
    t.string "name"
    t.string "identity"
    t.json "extra"
    t.boolean "default"
    t.integer "wallets_count"
    t.integer "cards_count"
    t.integer "orders_count"
    t.integer "addresses_count"
    t.integer "items_count"
    t.integer "carts_count"
    t.string "corpid"
    t.string "external_userid"
    t.string "position"
    t.string "avatar_url"
    t.string "corp_name"
    t.string "corp_full_name"
    t.string "external_type"
    t.string "unionid"
    t.string "wechat_openid"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["client_id"], name: "index_crm_contacts_on_client_id"
    t.index ["client_member_id"], name: "index_crm_contacts_on_client_member_id"
    t.index ["client_user_id"], name: "index_crm_contacts_on_client_user_id"
    t.index ["organ_id"], name: "index_crm_contacts_on_organ_id"
  end

  create_table "crm_maintain_sources", force: :cascade do |t|
    t.integer "organ_id"
    t.integer "source_id"
    t.string "name"
    t.integer "maintains_count"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["organ_id"], name: "index_crm_maintain_sources_on_organ_id"
    t.index ["source_id"], name: "index_crm_maintain_sources_on_source_id"
  end

  create_table "crm_maintain_tags", force: :cascade do |t|
    t.integer "organ_id"
    t.integer "tag_id"
    t.string "name"
    t.string "logged_type"
    t.string "entity_column"
    t.string "entity_value"
    t.integer "sequence"
    t.boolean "manual"
    t.string "color"
    t.integer "notes_count"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["organ_id"], name: "index_crm_maintain_tags_on_organ_id"
    t.index ["tag_id"], name: "index_crm_maintain_tags_on_tag_id"
  end

  create_table "crm_maintains", force: :cascade do |t|
    t.integer "organ_id"
    t.integer "member_id"
    t.integer "task_template_id"
    t.integer "client_id"
    t.integer "contact_id"
    t.string "agent_type"
    t.integer "agent_id"
    t.integer "agency_id"
    t.integer "maintain_source_id"
    t.integer "upstream_id"
    t.integer "original_id"
    t.string "remark"
    t.integer "position"
    t.string "state"
    t.boolean "vendor"
    t.string "type"
    t.string "description"
    t.string "oper_userid"
    t.string "add_way"
    t.string "external_userid"
    t.string "pending_id"
    t.json "remark_mobiles"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["agency_id"], name: "index_crm_maintains_on_agency_id"
    t.index ["agent_type", "agent_id"], name: "index_crm_maintains_on_agent"
    t.index ["client_id"], name: "index_crm_maintains_on_client_id"
    t.index ["contact_id"], name: "index_crm_maintains_on_contact_id"
    t.index ["maintain_source_id"], name: "index_crm_maintains_on_maintain_source_id"
    t.index ["member_id"], name: "index_crm_maintains_on_member_id"
    t.index ["organ_id"], name: "index_crm_maintains_on_organ_id"
    t.index ["original_id"], name: "index_crm_maintains_on_original_id"
    t.index ["task_template_id"], name: "index_crm_maintains_on_task_template_id"
    t.index ["upstream_id"], name: "index_crm_maintains_on_upstream_id"
  end

  create_table "crm_notes", force: :cascade do |t|
    t.integer "member_id"
    t.integer "client_id"
    t.integer "contact_id"
    t.string "logged_type"
    t.integer "logged_id"
    t.integer "maintain_tag_id"
    t.string "content"
    t.string "tag_str"
    t.integer "tag_sequence"
    t.json "extra"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["client_id"], name: "index_crm_notes_on_client_id"
    t.index ["contact_id"], name: "index_crm_notes_on_contact_id"
    t.index ["logged_type", "logged_id"], name: "index_crm_notes_on_logged"
    t.index ["maintain_tag_id"], name: "index_crm_notes_on_maintain_tag_id"
    t.index ["member_id"], name: "index_crm_notes_on_member_id"
  end

  create_table "crm_qrcodes", force: :cascade do |t|
    t.integer "source_id"
    t.integer "margin_x"
    t.integer "margin_y"
    t.integer "fixed_width"
    t.string "align"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["source_id"], name: "index_crm_qrcodes_on_source_id"
  end

  create_table "crm_source_contacts", force: :cascade do |t|
    t.integer "organ_id"
    t.integer "maintain_source_id"
    t.integer "source_id"
    t.integer "contact_id"
    t.integer "trade_item_id"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["contact_id"], name: "index_crm_source_contacts_on_contact_id"
    t.index ["maintain_source_id"], name: "index_crm_source_contacts_on_maintain_source_id"
    t.index ["organ_id"], name: "index_crm_source_contacts_on_organ_id"
    t.index ["source_id"], name: "index_crm_source_contacts_on_source_id"
    t.index ["trade_item_id"], name: "index_crm_source_contacts_on_trade_item_id"
  end

  create_table "crm_source_hierarchies", id: false, force: :cascade do |t|
    t.integer "ancestor_id", null: false
    t.integer "descendant_id", null: false
    t.integer "generations", null: false
    t.datetime "created_at"
    t.datetime "updated_at"
    t.index ["ancestor_id", "descendant_id", "generations"], name: "crm/source_anc_desc_idx", unique: true
    t.index ["ancestor_id"], name: "index_crm_source_hierarchies_on_ancestor_id"
    t.index ["descendant_id"], name: "index_crm_source_hierarchies_on_descendant_id"
  end

  create_table "crm_sources", force: :cascade do |t|
    t.integer "parent_id"
    t.string "name"
    t.boolean "materialize"
    t.integer "fixed_width"
    t.json "parent_ancestors"
    t.decimal "price"
    t.decimal "advance_price"
    t.json "card_price"
    t.json "wallet_price"
    t.json "extra"
    t.string "unit"
    t.decimal "quantity"
    t.decimal "unified_quantity"
    t.decimal "invest_ratio"
    t.string "good_type"
    t.decimal "step"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["parent_id"], name: "index_crm_sources_on_parent_id"
  end

  create_table "crm_tags", force: :cascade do |t|
    t.string "name"
    t.string "logged_type"
    t.string "entity_column"
    t.string "entity_value"
    t.string "color"
    t.integer "sequence"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "crm_texts", force: :cascade do |t|
    t.integer "source_id"
    t.string "note"
    t.integer "margin_x"
    t.integer "margin_y"
    t.string "font"
    t.string "align"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["source_id"], name: "index_crm_texts_on_source_id"
  end

  create_table "datum_data_lists", force: :cascade do |t|
    t.string "title"
    t.string "comment"
    t.string "type"
    t.json "columns"
    t.integer "x_position"
    t.string "data_table"
    t.string "export_excel"
    t.string "export_pdf"
    t.json "parameters"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "datum_errs", force: :cascade do |t|
    t.string "from_type"
    t.string "from_id"
    t.string "to_class"
    t.string "target"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "datum_export_items", force: :cascade do |t|
    t.integer "export_id"
    t.json "fields"
    t.integer "position"
    t.json "extra"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["export_id"], name: "index_datum_export_items_on_export_id"
  end

  create_table "datum_exports", force: :cascade do |t|
    t.integer "template_id"
    t.string "name"
    t.string "code"
    t.json "formats"
    t.json "editable"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["template_id"], name: "index_datum_exports_on_template_id"
  end

  create_table "datum_record_lists", force: :cascade do |t|
    t.integer "data_list_id"
    t.json "columns"
    t.json "parameters"
    t.boolean "done"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["data_list_id"], name: "index_datum_record_lists_on_data_list_id"
  end

  create_table "datum_table_items", force: :cascade do |t|
    t.integer "table_list_id"
    t.json "fields"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["table_list_id"], name: "index_datum_table_items_on_table_list_id"
  end

  create_table "datum_table_lists", force: :cascade do |t|
    t.integer "data_list_id"
    t.json "parameters"
    t.json "headers"
    t.json "footers"
    t.integer "table_items_count"
    t.string "timestamp"
    t.boolean "done"
    t.boolean "published"
    t.json "extra"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["data_list_id"], name: "index_datum_table_lists_on_data_list_id"
  end

  create_table "datum_template_items", force: :cascade do |t|
    t.integer "template_id"
    t.json "fields"
    t.integer "position"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["template_id"], name: "index_datum_template_items_on_template_id"
  end

  create_table "datum_templates", force: :cascade do |t|
    t.integer "organ_id"
    t.string "name"
    t.string "code"
    t.json "headers"
    t.integer "header_line"
    t.integer "template_items_count"
    t.datetime "uploaded_at"
    t.json "parameters"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["organ_id"], name: "index_datum_templates_on_organ_id"
  end

  create_table "datum_validations", force: :cascade do |t|
    t.integer "template_id"
    t.string "sheet"
    t.string "header"
    t.json "fields"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["template_id"], name: "index_datum_validations_on_template_id"
  end

  create_table "debug_manies", force: :cascade do |t|
    t.integer "one_id"
    t.string "name"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["one_id"], name: "index_debug_manies_on_one_id"
  end

  create_table "debug_muches", force: :cascade do |t|
    t.string "name"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "debug_ones", force: :cascade do |t|
    t.string "name"
    t.string "state"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "debug_throughs", force: :cascade do |t|
    t.integer "many_id"
    t.integer "much_id"
    t.string "name"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["many_id"], name: "index_debug_throughs_on_many_id"
    t.index ["much_id"], name: "index_debug_throughs_on_much_id"
  end

  create_table "detail_contents", force: :cascade do |t|
    t.string "detail_type"
    t.integer "detail_id"
    t.integer "author_id"
    t.string "type"
    t.string "title"
    t.text "body"
    t.integer "position"
    t.string "list"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["author_id"], name: "index_detail_contents_on_author_id"
    t.index ["detail_type", "detail_id"], name: "index_detail_contents_on_detail"
  end

  create_table "detail_entity_items", force: :cascade do |t|
    t.string "entity_type"
    t.integer "entity_id"
    t.integer "taxon_item_id"
    t.integer "item_id"
    t.integer "list_id"
    t.string "value"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["entity_type", "entity_id"], name: "index_detail_entity_items_on_entity"
    t.index ["item_id"], name: "index_detail_entity_items_on_item_id"
    t.index ["list_id"], name: "index_detail_entity_items_on_list_id"
    t.index ["taxon_item_id"], name: "index_detail_entity_items_on_taxon_item_id"
  end

  create_table "detail_items", force: :cascade do |t|
    t.integer "list_id"
    t.string "name"
    t.string "type"
    t.string "key"
    t.string "description"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["list_id"], name: "index_detail_items_on_list_id"
  end

  create_table "detail_knowings", force: :cascade do |t|
    t.string "knowable_type"
    t.integer "knowable_id"
    t.integer "knowledge_id"
    t.boolean "primary"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["knowable_type", "knowable_id"], name: "index_detail_knowings_on_knowable"
    t.index ["knowledge_id"], name: "index_detail_knowings_on_knowledge_id"
  end

  create_table "detail_knowledge_hierarchies", id: false, force: :cascade do |t|
    t.integer "ancestor_id", null: false
    t.integer "descendant_id", null: false
    t.integer "generations", null: false
    t.datetime "created_at"
    t.datetime "updated_at"
    t.index ["ancestor_id", "descendant_id", "generations"], name: "detail/knowledge_anc_desc_idx", unique: true
    t.index ["ancestor_id"], name: "index_detail_knowledge_hierarchies_on_ancestor_id"
    t.index ["descendant_id"], name: "index_detail_knowledge_hierarchies_on_descendant_id"
  end

  create_table "detail_knowledges", force: :cascade do |t|
    t.integer "parent_id"
    t.string "title"
    t.text "body"
    t.integer "position"
    t.json "parent_ancestors"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["parent_id"], name: "index_detail_knowledges_on_parent_id"
  end

  create_table "detail_lists", force: :cascade do |t|
    t.integer "organ_id"
    t.string "name"
    t.string "status"
    t.integer "position"
    t.integer "items_count"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["organ_id"], name: "index_detail_lists_on_organ_id"
  end

  create_table "detail_post_syncs", force: :cascade do |t|
    t.integer "post_id"
    t.string "synced_type"
    t.integer "synced_id"
    t.string "source_id"
    t.datetime "synced_at"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["post_id"], name: "index_detail_post_syncs_on_post_id"
    t.index ["synced_type", "synced_id"], name: "index_detail_post_syncs_on_synced"
  end

  create_table "detail_posts", force: :cascade do |t|
    t.integer "organ_id"
    t.string "thumb_media_id"
    t.string "title"
    t.string "content"
    t.string "link"
    t.string "code"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["organ_id"], name: "index_detail_posts_on_organ_id"
  end

  create_table "detail_taxon_items", force: :cascade do |t|
    t.string "taxon_type"
    t.integer "taxon_id"
    t.integer "item_id"
    t.integer "list_id"
    t.string "default_value"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["item_id"], name: "index_detail_taxon_items_on_item_id"
    t.index ["list_id"], name: "index_detail_taxon_items_on_list_id"
    t.index ["taxon_type", "taxon_id"], name: "index_detail_taxon_items_on_taxon"
  end

  create_table "doc_maps", force: :cascade do |t|
    t.string "name"
    t.string "xx"
    t.json "mappings"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "doc_subjects", force: :cascade do |t|
    t.string "markdown"
    t.string "title"
    t.string "html"
    t.string "name"
    t.string "controller_path"
    t.string "action_name"
    t.json "path_params"
    t.json "request_params"
    t.json "request_comments"
    t.json "request_headers"
    t.string "request_type"
    t.json "request_body"
    t.integer "response_status"
    t.json "response_headers"
    t.string "response_type"
    t.json "response_body"
    t.json "response_comments"
    t.string "note"
    t.datetime "synced_at"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "douyin_apps", force: :cascade do |t|
    t.integer "organ_id"
    t.string "name"
    t.string "appid"
    t.string "secret"
    t.string "access_token"
    t.datetime "access_token_expires_at"
    t.string "refresh_token"
    t.datetime "refresh_token_expires_at"
    t.string "open_id"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["organ_id"], name: "index_douyin_apps_on_organ_id"
  end

  create_table "douyin_orders", force: :cascade do |t|
    t.string "poi_id"
    t.string "appid"
    t.string "code"
    t.string "verify_id"
    t.string "certificate_id"
    t.string "origin_code"
    t.string "account_id"
    t.string "uuid"
    t.string "verify_token"
    t.json "extra"
    t.json "verify_results"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "douyin_shops", force: :cascade do |t|
    t.integer "organ_id"
    t.string "name"
    t.string "appid"
    t.string "poi_id"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["organ_id"], name: "index_douyin_shops_on_organ_id"
  end

  create_table "email_logs", force: :cascade do |t|
    t.integer "template_id"
    t.string "mail_from"
    t.string "message_object_id"
    t.string "mailer"
    t.string "action_name"
    t.string "params"
    t.string "subject"
    t.string "mail_to"
    t.string "cc_to"
    t.string "sent_status"
    t.string "sent_string"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["template_id"], name: "index_email_logs_on_template_id"
  end

  create_table "email_reasons", force: :cascade do |t|
    t.string "body"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "email_smtp_accounts", force: :cascade do |t|
    t.integer "smtp_id"
    t.string "user_name"
    t.string "password"
    t.integer "position"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["smtp_id"], name: "index_email_smtp_accounts_on_smtp_id"
  end

  create_table "email_smtps", force: :cascade do |t|
    t.string "address"
    t.string "port"
    t.boolean "enable_starttls_auto"
    t.boolean "ssl"
    t.string "authentication"
    t.string "openssl_verify_mode"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "email_subscriptions", force: :cascade do |t|
    t.integer "smtp_id"
    t.integer "smtp_account_id"
    t.integer "reason_id"
    t.string "address"
    t.datetime "subscribe_at"
    t.datetime "unsubscribe_at"
    t.string "state"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["reason_id"], name: "index_email_subscriptions_on_reason_id"
    t.index ["smtp_account_id"], name: "index_email_subscriptions_on_smtp_account_id"
    t.index ["smtp_id"], name: "index_email_subscriptions_on_smtp_id"
  end

  create_table "email_templates", force: :cascade do |t|
    t.integer "organ_id"
    t.string "contact"
    t.string "subject"
    t.string "honorific"
    t.string "body"
    t.string "order_prefix"
    t.integer "position"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["organ_id"], name: "index_email_templates_on_organ_id"
  end

  create_table "eventual_apps", force: :cascade do |t|
    t.integer "organ_id"
    t.string "agentid"
    t.string "type"
    t.string "name"
    t.string "appid"
    t.string "secret"
    t.string "base_url"
    t.boolean "default"
    t.boolean "missed_event"
    t.json "extra"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["organ_id"], name: "index_eventual_apps_on_organ_id"
  end

  create_table "eventual_bookings", force: :cascade do |t|
    t.string "booker_type"
    t.integer "booker_id"
    t.string "booked_type"
    t.integer "booked_id"
    t.integer "plan_item_id"
    t.integer "time_item_id"
    t.integer "place_id"
    t.integer "seat_id"
    t.date "booking_on"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["booked_type", "booked_id"], name: "index_eventual_bookings_on_booked"
    t.index ["booker_type", "booker_id"], name: "index_eventual_bookings_on_booker"
    t.index ["place_id"], name: "index_eventual_bookings_on_place_id"
    t.index ["plan_item_id"], name: "index_eventual_bookings_on_plan_item_id"
    t.index ["seat_id"], name: "index_eventual_bookings_on_seat_id"
    t.index ["time_item_id"], name: "index_eventual_bookings_on_time_item_id"
  end

  create_table "eventual_crowd_members", force: :cascade do |t|
    t.integer "crowd_id"
    t.string "member_type"
    t.integer "member_id"
    t.integer "agency_id"
    t.string "state"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["agency_id"], name: "index_eventual_crowd_members_on_agency_id"
    t.index ["crowd_id"], name: "index_eventual_crowd_members_on_crowd_id"
    t.index ["member_type", "member_id"], name: "index_eventual_crowd_members_on_member"
  end

  create_table "eventual_crowds", force: :cascade do |t|
    t.integer "organ_id"
    t.string "name"
    t.string "member_type"
    t.integer "crowd_members_count"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["organ_id"], name: "index_eventual_crowds_on_organ_id"
  end

  create_table "eventual_event_crowds", force: :cascade do |t|
    t.integer "event_id"
    t.integer "crowd_id"
    t.integer "present_number"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["crowd_id"], name: "index_eventual_event_crowds_on_crowd_id"
    t.index ["event_id"], name: "index_eventual_event_crowds_on_event_id"
  end

  create_table "eventual_event_grants", force: :cascade do |t|
    t.integer "event_id"
    t.string "grant_kind"
    t.string "grant_column"
    t.json "filter"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["event_id"], name: "index_eventual_event_grants_on_event_id"
  end

  create_table "eventual_event_items", force: :cascade do |t|
    t.integer "event_id"
    t.integer "author_id"
    t.string "name"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["author_id"], name: "index_eventual_event_items_on_author_id"
    t.index ["event_id"], name: "index_eventual_event_items_on_event_id"
  end

  create_table "eventual_event_joins", force: :cascade do |t|
    t.integer "event_crowd_id"
    t.integer "event_id"
    t.integer "crowd_member_id"
    t.string "participant_type"
    t.integer "participant_id"
    t.integer "score"
    t.string "comment"
    t.string "quit_note"
    t.string "assigned_status"
    t.string "job_id"
    t.string "state"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["crowd_member_id"], name: "index_eventual_event_joins_on_crowd_member_id"
    t.index ["event_crowd_id"], name: "index_eventual_event_joins_on_event_crowd_id"
    t.index ["event_id"], name: "index_eventual_event_joins_on_event_id"
    t.index ["participant_type", "participant_id"], name: "index_eventual_event_joins_on_participant"
  end

  create_table "eventual_event_taxons", force: :cascade do |t|
    t.integer "organ_id"
    t.string "name"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["organ_id"], name: "index_eventual_event_taxons_on_organ_id"
  end

  create_table "eventual_events", force: :cascade do |t|
    t.integer "organ_id"
    t.integer "event_taxon_id"
    t.integer "time_list_id"
    t.integer "place_id"
    t.string "name"
    t.string "description"
    t.integer "position"
    t.integer "event_joins_count"
    t.integer "event_items_count"
    t.integer "members_count"
    t.integer "duration_mins"
    t.string "ref_ident"
    t.date "begin_on"
    t.date "end_on"
    t.date "produced_begin_on"
    t.date "produced_end_on"
    t.boolean "produce_done"
    t.string "repeat_type"
    t.integer "repeat_count"
    t.json "repeat_days"
    t.json "extra"
    t.datetime "synced_at"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["event_taxon_id"], name: "index_eventual_events_on_event_taxon_id"
    t.index ["organ_id"], name: "index_eventual_events_on_organ_id"
    t.index ["place_id"], name: "index_eventual_events_on_place_id"
    t.index ["time_list_id"], name: "index_eventual_events_on_time_list_id"
  end

  create_table "eventual_halls", force: :cascade do |t|
    t.integer "place_id"
    t.string "name"
    t.integer "rows"
    t.integer "cols"
    t.integer "min_members"
    t.integer "max_members"
    t.integer "seats_count"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["place_id"], name: "index_eventual_halls_on_place_id"
  end

  create_table "eventual_place_plans", force: :cascade do |t|
    t.integer "place_id"
    t.integer "event_id"
    t.date "plan_on"
    t.integer "plans_count"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["event_id"], name: "index_eventual_place_plans_on_event_id"
    t.index ["place_id"], name: "index_eventual_place_plans_on_place_id"
  end

  create_table "eventual_place_taxon_hierarchies", id: false, force: :cascade do |t|
    t.integer "ancestor_id", null: false
    t.integer "descendant_id", null: false
    t.integer "generations", null: false
    t.datetime "created_at"
    t.datetime "updated_at"
    t.index ["ancestor_id", "descendant_id", "generations"], name: "eventual/place_taxon_anc_desc_idx", unique: true
    t.index ["ancestor_id"], name: "index_eventual_place_taxon_hierarchies_on_ancestor_id"
    t.index ["descendant_id"], name: "index_eventual_place_taxon_hierarchies_on_descendant_id"
  end

  create_table "eventual_place_taxons", force: :cascade do |t|
    t.integer "parent_id"
    t.integer "organ_id"
    t.json "parent_ancestors"
    t.string "name"
    t.integer "position"
    t.decimal "profit_margin"
    t.integer "places_count"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["organ_id"], name: "index_eventual_place_taxons_on_organ_id"
    t.index ["parent_id"], name: "index_eventual_place_taxons_on_parent_id"
  end

  create_table "eventual_places", force: :cascade do |t|
    t.integer "organ_id"
    t.integer "area_id"
    t.integer "place_taxon_id"
    t.string "name"
    t.string "description"
    t.string "address"
    t.string "tel"
    t.string "color"
    t.integer "seats_count"
    t.integer "halls_count"
    t.integer "plans_count"
    t.string "ref_ident"
    t.json "place_taxon_ancestors"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["area_id"], name: "index_eventual_places_on_area_id"
    t.index ["organ_id"], name: "index_eventual_places_on_organ_id"
    t.index ["place_taxon_id"], name: "index_eventual_places_on_place_taxon_id"
  end

  create_table "eventual_plan_attenders", force: :cascade do |t|
    t.integer "plan_participant_id"
    t.string "attender_type"
    t.integer "attender_id"
    t.integer "plan_item_id"
    t.integer "plan_id"
    t.integer "place_id"
    t.boolean "attended"
    t.string "state"
    t.json "extra"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["attender_type", "attender_id"], name: "index_eventual_plan_attenders_on_attender"
    t.index ["place_id"], name: "index_eventual_plan_attenders_on_place_id"
    t.index ["plan_id"], name: "index_eventual_plan_attenders_on_plan_id"
    t.index ["plan_item_id"], name: "index_eventual_plan_attenders_on_plan_item_id"
    t.index ["plan_participant_id"], name: "index_eventual_plan_attenders_on_plan_participant_id"
  end

  create_table "eventual_plan_joins", force: :cascade do |t|
    t.integer "user_id"
    t.integer "plan_id"
    t.integer "place_id"
    t.integer "hall_id"
    t.integer "event_join_id"
    t.string "type"
    t.string "status"
    t.datetime "plan_at"
    t.string "name"
    t.decimal "price"
    t.decimal "advance_price"
    t.json "card_price"
    t.json "wallet_price"
    t.json "extra"
    t.string "unit"
    t.decimal "quantity"
    t.decimal "unified_quantity"
    t.decimal "invest_ratio"
    t.string "good_type"
    t.decimal "step"
    t.string "seat_no"
    t.json "res"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["event_join_id"], name: "index_eventual_plan_joins_on_event_join_id"
    t.index ["hall_id"], name: "index_eventual_plan_joins_on_hall_id"
    t.index ["place_id"], name: "index_eventual_plan_joins_on_place_id"
    t.index ["plan_id"], name: "index_eventual_plan_joins_on_plan_id"
    t.index ["user_id"], name: "index_eventual_plan_joins_on_user_id"
  end

  create_table "eventual_plans", force: :cascade do |t|
    t.string "planned_type"
    t.integer "planned_id"
    t.integer "time_item_id"
    t.integer "time_list_id"
    t.integer "place_id"
    t.integer "hall_id"
    t.integer "event_id"
    t.integer "event_item_id"
    t.date "plan_on"
    t.datetime "plan_at"
    t.integer "bookings_count"
    t.integer "plan_participants_count"
    t.string "repeat_index"
    t.json "extra"
    t.decimal "price_min"
    t.decimal "price_max"
    t.string "ref_ident"
    t.datetime "synced_at"
    t.json "seats"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["event_id"], name: "index_eventual_plans_on_event_id"
    t.index ["event_item_id"], name: "index_eventual_plans_on_event_item_id"
    t.index ["hall_id"], name: "index_eventual_plans_on_hall_id"
    t.index ["place_id"], name: "index_eventual_plans_on_place_id"
    t.index ["planned_type", "planned_id"], name: "index_eventual_plans_on_planned"
    t.index ["time_item_id"], name: "index_eventual_plans_on_time_item_id"
    t.index ["time_list_id"], name: "index_eventual_plans_on_time_list_id"
  end

  create_table "eventual_seats", force: :cascade do |t|
    t.integer "place_id"
    t.integer "hall_id"
    t.string "name"
    t.integer "row"
    t.integer "col"
    t.integer "min_members"
    t.integer "max_members"
    t.string "ref_ident"
    t.string "area"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["hall_id"], name: "index_eventual_seats_on_hall_id"
    t.index ["place_id"], name: "index_eventual_seats_on_place_id"
  end

  create_table "eventual_time_items", force: :cascade do |t|
    t.integer "time_list_id"
    t.integer "position"
    t.time "start_at"
    t.time "finish_at"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["time_list_id"], name: "index_eventual_time_items_on_time_list_id"
  end

  create_table "eventual_time_lists", force: :cascade do |t|
    t.integer "organ_id"
    t.string "name"
    t.string "code"
    t.string "kind"
    t.integer "item_minutes"
    t.integer "interval_minutes"
    t.boolean "default"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["organ_id"], name: "index_eventual_time_lists_on_organ_id"
  end

  create_table "factory_barcodes", force: :cascade do |t|
    t.integer "unit_id"
    t.integer "brand_id"
    t.string "gtin"
    t.string "name"
    t.string "spec"
    t.string "brand_name"
    t.string "unit_name"
    t.string "supplier"
    t.string "made_in"
    t.decimal "price"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["brand_id"], name: "index_factory_barcodes_on_brand_id"
    t.index ["gtin"], name: "index_factory_barcodes_on_gtin", unique: true
    t.index ["unit_id"], name: "index_factory_barcodes_on_unit_id"
  end

  create_table "factory_brands", force: :cascade do |t|
    t.integer "organ_id"
    t.string "name"
    t.string "code"
    t.integer "products_count"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["organ_id"], name: "index_factory_brands_on_organ_id"
  end

  create_table "factory_component_parts", force: :cascade do |t|
    t.integer "component_id"
    t.integer "taxon_id"
    t.integer "product_id"
    t.integer "part_id"
    t.boolean "default"
    t.integer "min"
    t.integer "max"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["component_id"], name: "index_factory_component_parts_on_component_id"
    t.index ["part_id"], name: "index_factory_component_parts_on_part_id"
    t.index ["product_id"], name: "index_factory_component_parts_on_product_id"
    t.index ["taxon_id"], name: "index_factory_component_parts_on_taxon_id"
  end

  create_table "factory_components", force: :cascade do |t|
    t.integer "part_taxon_id"
    t.integer "taxon_id"
    t.integer "product_id"
    t.string "type"
    t.string "name"
    t.integer "min_select"
    t.integer "max_select"
    t.boolean "multiple"
    t.integer "component_parts_count"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["part_taxon_id"], name: "index_factory_components_on_part_taxon_id"
    t.index ["product_id"], name: "index_factory_components_on_product_id"
    t.index ["taxon_id"], name: "index_factory_components_on_taxon_id"
  end

  create_table "factory_factory_providers", force: :cascade do |t|
    t.integer "factory_taxon_id"
    t.integer "provider_id"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["factory_taxon_id"], name: "index_factory_factory_providers_on_factory_taxon_id"
    t.index ["provider_id"], name: "index_factory_factory_providers_on_provider_id"
  end

  create_table "factory_factory_taxons", force: :cascade do |t|
    t.integer "scene_id"
    t.string "name"
    t.integer "position"
    t.integer "factory_providers_count"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["scene_id"], name: "index_factory_factory_taxons_on_scene_id"
  end

  create_table "factory_fits", force: :cascade do |t|
    t.integer "product_id"
    t.integer "production_id"
    t.integer "part_brand_id"
    t.integer "part_serial_id"
    t.integer "part_product_id"
    t.integer "part_production_id"
    t.string "grade"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["part_brand_id"], name: "index_factory_fits_on_part_brand_id"
    t.index ["part_product_id"], name: "index_factory_fits_on_part_product_id"
    t.index ["part_production_id"], name: "index_factory_fits_on_part_production_id"
    t.index ["part_serial_id"], name: "index_factory_fits_on_part_serial_id"
    t.index ["product_id"], name: "index_factory_fits_on_product_id"
    t.index ["production_id"], name: "index_factory_fits_on_production_id"
  end

  create_table "factory_logos", force: :cascade do |t|
    t.integer "organ_id"
    t.string "title"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["organ_id"], name: "index_factory_logos_on_organ_id"
  end

  create_table "factory_part_plans", force: :cascade do |t|
    t.integer "part_id"
    t.integer "product_id"
    t.integer "production_id"
    t.datetime "start_at"
    t.datetime "finish_at"
    t.string "state"
    t.integer "purchased_count"
    t.integer "received_count"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["part_id"], name: "index_factory_part_plans_on_part_id"
    t.index ["product_id"], name: "index_factory_part_plans_on_product_id"
    t.index ["production_id"], name: "index_factory_part_plans_on_production_id"
  end

  create_table "factory_produce_plans", force: :cascade do |t|
    t.integer "organ_id"
    t.integer "scene_id"
    t.string "title"
    t.date "produce_on"
    t.integer "serial_number"
    t.datetime "book_finish_at"
    t.datetime "book_start_at"
    t.integer "production_plans_count"
    t.string "state"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["organ_id"], name: "index_factory_produce_plans_on_organ_id"
    t.index ["scene_id"], name: "index_factory_produce_plans_on_scene_id"
  end

  create_table "factory_produces", force: :cascade do |t|
    t.string "name"
    t.string "content"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "factory_product_produces", force: :cascade do |t|
    t.integer "product_id"
    t.integer "produce_id"
    t.integer "position"
    t.datetime "start_at"
    t.datetime "finish_at"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["produce_id"], name: "index_factory_product_produces_on_produce_id"
    t.index ["product_id"], name: "index_factory_product_produces_on_product_id"
  end

  create_table "factory_product_provides", force: :cascade do |t|
    t.integer "organ_id"
    t.integer "upstream_product_id"
    t.integer "provide_id"
    t.integer "product_id"
    t.boolean "default"
    t.string "ref"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["organ_id"], name: "index_factory_product_provides_on_organ_id"
    t.index ["product_id"], name: "index_factory_product_provides_on_product_id"
    t.index ["provide_id"], name: "index_factory_product_provides_on_provide_id"
    t.index ["upstream_product_id"], name: "index_factory_product_provides_on_upstream_product_id"
  end

  create_table "factory_production_carts", force: :cascade do |t|
    t.integer "cart_id"
    t.integer "user_id"
    t.integer "product_id"
    t.integer "production_id"
    t.string "state"
    t.datetime "customized_at"
    t.decimal "original_price"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["cart_id"], name: "index_factory_production_carts_on_cart_id"
    t.index ["product_id"], name: "index_factory_production_carts_on_product_id"
    t.index ["production_id"], name: "index_factory_production_carts_on_production_id"
    t.index ["user_id"], name: "index_factory_production_carts_on_user_id"
  end

  create_table "factory_production_items", force: :cascade do |t|
    t.integer "production_id"
    t.integer "product_item_id"
    t.integer "grid_id"
    t.integer "room_id"
    t.integer "building_id"
    t.integer "station_id"
    t.string "code"
    t.decimal "amount"
    t.datetime "came_at"
    t.string "state"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["building_id"], name: "index_factory_production_items_on_building_id"
    t.index ["grid_id"], name: "index_factory_production_items_on_grid_id"
    t.index ["product_item_id"], name: "index_factory_production_items_on_product_item_id"
    t.index ["production_id"], name: "index_factory_production_items_on_production_id"
    t.index ["room_id"], name: "index_factory_production_items_on_room_id"
    t.index ["station_id"], name: "index_factory_production_items_on_station_id"
  end

  create_table "factory_production_parts", force: :cascade do |t|
    t.integer "part_taxon_id"
    t.integer "product_id"
    t.integer "production_id"
    t.integer "part_id"
    t.integer "component_id"
    t.integer "number"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["component_id"], name: "index_factory_production_parts_on_component_id"
    t.index ["part_id"], name: "index_factory_production_parts_on_part_id"
    t.index ["part_taxon_id"], name: "index_factory_production_parts_on_part_taxon_id"
    t.index ["product_id"], name: "index_factory_production_parts_on_product_id"
    t.index ["production_id"], name: "index_factory_production_parts_on_production_id"
  end

  create_table "factory_production_plans", force: :cascade do |t|
    t.integer "organ_id"
    t.integer "station_id"
    t.integer "production_id"
    t.integer "product_id"
    t.integer "scene_id"
    t.datetime "start_at"
    t.datetime "finish_at"
    t.date "produce_on"
    t.string "state"
    t.integer "planned_count"
    t.integer "production_items_count"
    t.boolean "specialty"
    t.integer "trade_items_count"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["organ_id"], name: "index_factory_production_plans_on_organ_id"
    t.index ["product_id"], name: "index_factory_production_plans_on_product_id"
    t.index ["production_id"], name: "index_factory_production_plans_on_production_id"
    t.index ["scene_id"], name: "index_factory_production_plans_on_scene_id"
    t.index ["station_id"], name: "index_factory_production_plans_on_station_id"
  end

  create_table "factory_production_provides", force: :cascade do |t|
    t.integer "organ_id"
    t.integer "provider_id"
    t.integer "provide_id"
    t.integer "taxon_id"
    t.integer "product_id"
    t.integer "production_id"
    t.string "provide_config_type"
    t.integer "provide_config_id"
    t.integer "upstream_product_id"
    t.integer "upstream_production_id"
    t.decimal "cost_price"
    t.boolean "default"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["organ_id"], name: "index_factory_production_provides_on_organ_id"
    t.index ["product_id"], name: "index_factory_production_provides_on_product_id"
    t.index ["production_id"], name: "index_factory_production_provides_on_production_id"
    t.index ["provide_config_type", "provide_config_id"], name: "index_factory_production_provides_on_provide_config"
    t.index ["provide_id"], name: "index_factory_production_provides_on_provide_id"
    t.index ["provider_id"], name: "index_factory_production_provides_on_provider_id"
    t.index ["taxon_id"], name: "index_factory_production_provides_on_taxon_id"
    t.index ["upstream_product_id"], name: "index_factory_production_provides_on_upstream_product_id"
    t.index ["upstream_production_id"], name: "index_factory_production_provides_on_upstream_production_id"
  end

  create_table "factory_production_spaces", force: :cascade do |t|
    t.integer "production_id"
    t.integer "grid_id"
    t.integer "room_id"
    t.integer "desk_id"
    t.integer "building_id"
    t.integer "station_id"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["building_id"], name: "index_factory_production_spaces_on_building_id"
    t.index ["desk_id"], name: "index_factory_production_spaces_on_desk_id"
    t.index ["grid_id"], name: "index_factory_production_spaces_on_grid_id"
    t.index ["production_id"], name: "index_factory_production_spaces_on_production_id"
    t.index ["room_id"], name: "index_factory_production_spaces_on_room_id"
    t.index ["station_id"], name: "index_factory_production_spaces_on_station_id"
  end

  create_table "factory_productions", force: :cascade do |t|
    t.integer "organ_id"
    t.integer "product_id"
    t.integer "product_host_id"
    t.integer "taxon_id"
    t.integer "factory_taxon_id"
    t.string "name"
    t.string "word"
    t.string "sku"
    t.string "spu"
    t.string "qr_code"
    t.decimal "price"
    t.decimal "cost_price"
    t.decimal "profit_price"
    t.string "str_part_ids"
    t.boolean "default"
    t.boolean "enabled"
    t.boolean "automatic"
    t.boolean "presell"
    t.boolean "hot"
    t.string "link"
    t.integer "position"
    t.decimal "stock"
    t.json "last_stock_log"
    t.string "state"
    t.decimal "advance_price"
    t.json "card_price"
    t.json "wallet_price"
    t.json "extra"
    t.string "unit"
    t.decimal "quantity"
    t.decimal "unified_quantity"
    t.decimal "invest_ratio"
    t.string "good_type"
    t.decimal "step"
    t.integer "rent_charges_count"
    t.string "rent_unit"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["factory_taxon_id"], name: "index_factory_productions_on_factory_taxon_id"
    t.index ["organ_id"], name: "index_factory_productions_on_organ_id"
    t.index ["product_host_id"], name: "index_factory_productions_on_product_host_id"
    t.index ["product_id"], name: "index_factory_productions_on_product_id"
    t.index ["taxon_id"], name: "index_factory_productions_on_taxon_id"
  end

  create_table "factory_products", force: :cascade do |t|
    t.integer "organ_id"
    t.integer "unifier_id"
    t.integer "factory_taxon_id"
    t.integer "taxon_id"
    t.integer "brand_id"
    t.string "name"
    t.string "description"
    t.string "qr_prefix"
    t.string "spu"
    t.boolean "published"
    t.boolean "specialty"
    t.decimal "base_price"
    t.integer "order_items_count"
    t.integer "productions_count"
    t.integer "product_parts_count"
    t.integer "fits_count"
    t.integer "position"
    t.decimal "profit_margin"
    t.decimal "min_price"
    t.decimal "max_price"
    t.boolean "enable_reorder"
    t.json "taxon_ancestors"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["brand_id"], name: "index_factory_products_on_brand_id"
    t.index ["factory_taxon_id"], name: "index_factory_products_on_factory_taxon_id"
    t.index ["organ_id"], name: "index_factory_products_on_organ_id"
    t.index ["taxon_id"], name: "index_factory_products_on_taxon_id"
    t.index ["unifier_id"], name: "index_factory_products_on_unifier_id"
  end

  create_table "factory_provides", force: :cascade do |t|
    t.integer "organ_id"
    t.integer "provider_id"
    t.integer "factory_provider_id"
    t.string "name"
    t.string "invite_token"
    t.integer "product_provides_count"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["factory_provider_id"], name: "index_factory_provides_on_factory_provider_id"
    t.index ["organ_id"], name: "index_factory_provides_on_organ_id"
    t.index ["provider_id"], name: "index_factory_provides_on_provider_id"
  end

  create_table "factory_scene_automatics", force: :cascade do |t|
    t.integer "organ_id"
    t.integer "scene_id"
    t.integer "advance_days"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["organ_id"], name: "index_factory_scene_automatics_on_organ_id"
    t.index ["scene_id"], name: "index_factory_scene_automatics_on_scene_id"
  end

  create_table "factory_scenes", force: :cascade do |t|
    t.integer "organ_id"
    t.string "title"
    t.integer "book_start_days"
    t.time "book_start_at"
    t.integer "book_finish_days"
    t.time "book_finish_at"
    t.time "deliver_start_at"
    t.time "deliver_finish_at"
    t.boolean "specialty"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["organ_id"], name: "index_factory_scenes_on_organ_id"
  end

  create_table "factory_serial_hierarchies", id: false, force: :cascade do |t|
    t.integer "ancestor_id", null: false
    t.integer "descendant_id", null: false
    t.integer "generations", null: false
    t.datetime "created_at"
    t.datetime "updated_at"
    t.index ["ancestor_id", "descendant_id", "generations"], name: "factory/serial_anc_desc_idx", unique: true
    t.index ["ancestor_id"], name: "index_factory_serial_hierarchies_on_ancestor_id"
    t.index ["descendant_id"], name: "index_factory_serial_hierarchies_on_descendant_id"
  end

  create_table "factory_serials", force: :cascade do |t|
    t.integer "brand_id"
    t.integer "parent_id"
    t.string "name"
    t.integer "position"
    t.integer "products_count"
    t.json "parent_ancestors"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["brand_id"], name: "index_factory_serials_on_brand_id"
    t.index ["parent_id"], name: "index_factory_serials_on_parent_id"
  end

  create_table "factory_stock_logs", force: :cascade do |t|
    t.integer "production_id"
    t.string "source_type"
    t.integer "source_id"
    t.string "title"
    t.string "tag_str"
    t.decimal "amount"
    t.decimal "stock"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["production_id"], name: "index_factory_stock_logs_on_production_id"
    t.index ["source_type", "source_id"], name: "index_factory_stock_logs_on_source"
  end

  create_table "factory_taxon_hierarchies", id: false, force: :cascade do |t|
    t.integer "ancestor_id", null: false
    t.integer "descendant_id", null: false
    t.integer "generations", null: false
    t.datetime "created_at"
    t.datetime "updated_at"
    t.index ["ancestor_id", "descendant_id", "generations"], name: "factory/taxon_anc_desc_idx", unique: true
    t.index ["ancestor_id"], name: "index_factory_taxon_hierarchies_on_ancestor_id"
    t.index ["descendant_id"], name: "index_factory_taxon_hierarchies_on_descendant_id"
  end

  create_table "factory_taxon_provides", force: :cascade do |t|
    t.integer "provide_id"
    t.integer "taxon_id"
    t.boolean "default"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["provide_id"], name: "index_factory_taxon_provides_on_provide_id"
    t.index ["taxon_id"], name: "index_factory_taxon_provides_on_taxon_id"
  end

  create_table "factory_taxons", force: :cascade do |t|
    t.integer "parent_id"
    t.integer "organ_id"
    t.integer "factory_taxon_id"
    t.integer "scene_id"
    t.json "parent_ancestors"
    t.string "name"
    t.integer "position"
    t.boolean "enabled"
    t.boolean "countable"
    t.boolean "customizable"
    t.boolean "nav"
    t.integer "products_count"
    t.integer "provides_count"
    t.integer "taxon_components_count"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["factory_taxon_id"], name: "index_factory_taxons_on_factory_taxon_id"
    t.index ["organ_id"], name: "index_factory_taxons_on_organ_id"
    t.index ["parent_id"], name: "index_factory_taxons_on_parent_id"
    t.index ["scene_id"], name: "index_factory_taxons_on_scene_id"
  end

  create_table "factory_unifiers", force: :cascade do |t|
    t.string "name"
    t.string "code"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "finance_assessments", force: :cascade do |t|
    t.integer "organ_id"
    t.decimal "amount"
    t.decimal "trustee_amount"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["organ_id"], name: "index_finance_assessments_on_organ_id"
  end

  create_table "finance_budgets", force: :cascade do |t|
    t.integer "task_id"
    t.integer "organ_id"
    t.integer "member_id"
    t.string "financial_type"
    t.integer "financial_id"
    t.integer "fund_id"
    t.integer "stock_id"
    t.integer "financial_taxon_id"
    t.decimal "amount"
    t.string "type"
    t.string "subject"
    t.string "note"
    t.string "state"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["financial_taxon_id"], name: "index_finance_budgets_on_financial_taxon_id"
    t.index ["financial_type", "financial_id"], name: "index_finance_budgets_on_financial"
    t.index ["fund_id"], name: "index_finance_budgets_on_fund_id"
    t.index ["member_id"], name: "index_finance_budgets_on_member_id"
    t.index ["organ_id"], name: "index_finance_budgets_on_organ_id"
    t.index ["stock_id"], name: "index_finance_budgets_on_stock_id"
    t.index ["task_id"], name: "index_finance_budgets_on_task_id"
  end

  create_table "finance_expense_items", force: :cascade do |t|
    t.integer "expense_id"
    t.integer "budget_id"
    t.integer "taxon_id"
    t.decimal "budget_amount"
    t.decimal "amount"
    t.string "note"
    t.string "state"
    t.integer "quantity"
    t.decimal "price"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["budget_id"], name: "index_finance_expense_items_on_budget_id"
    t.index ["expense_id"], name: "index_finance_expense_items_on_expense_id"
    t.index ["taxon_id"], name: "index_finance_expense_items_on_taxon_id"
  end

  create_table "finance_expense_members", force: :cascade do |t|
    t.integer "member_id"
    t.integer "expense_id"
    t.integer "payment_method_id"
    t.decimal "amount"
    t.decimal "advance"
    t.string "state"
    t.string "note"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["expense_id"], name: "index_finance_expense_members_on_expense_id"
    t.index ["member_id"], name: "index_finance_expense_members_on_member_id"
    t.index ["payment_method_id"], name: "index_finance_expense_members_on_payment_method_id"
  end

  create_table "finance_expenses", force: :cascade do |t|
    t.integer "organ_id"
    t.integer "creator_id"
    t.integer "payment_method_id"
    t.string "financial_type"
    t.integer "financial_id"
    t.integer "budget_id"
    t.integer "fund_id"
    t.integer "stock_id"
    t.integer "taxon_id"
    t.integer "payout_id"
    t.string "type"
    t.string "state"
    t.string "subject"
    t.decimal "amount"
    t.string "note"
    t.integer "invoices_count"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["budget_id"], name: "index_finance_expenses_on_budget_id"
    t.index ["creator_id"], name: "index_finance_expenses_on_creator_id"
    t.index ["financial_type", "financial_id"], name: "index_finance_expenses_on_financial"
    t.index ["fund_id"], name: "index_finance_expenses_on_fund_id"
    t.index ["organ_id"], name: "index_finance_expenses_on_organ_id"
    t.index ["payment_method_id"], name: "index_finance_expenses_on_payment_method_id"
    t.index ["payout_id"], name: "index_finance_expenses_on_payout_id"
    t.index ["stock_id"], name: "index_finance_expenses_on_stock_id"
    t.index ["taxon_id"], name: "index_finance_expenses_on_taxon_id"
  end

  create_table "finance_fund_incomes", force: :cascade do |t|
    t.integer "fund_id"
    t.integer "user_id"
    t.string "financial_type"
    t.integer "financial_id"
    t.decimal "amount"
    t.boolean "visible"
    t.string "note"
    t.string "state"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["financial_type", "financial_id"], name: "index_finance_fund_incomes_on_financial"
    t.index ["fund_id"], name: "index_finance_fund_incomes_on_fund_id"
    t.index ["user_id"], name: "index_finance_fund_incomes_on_user_id"
  end

  create_table "finance_funds", force: :cascade do |t|
    t.integer "organ_id"
    t.integer "user_id"
    t.string "name"
    t.decimal "amount"
    t.decimal "budget_amount"
    t.json "budget_detail"
    t.decimal "expense_amount"
    t.json "expense_detail"
    t.string "note"
    t.decimal "price"
    t.decimal "advance_price"
    t.json "card_price"
    t.json "wallet_price"
    t.json "extra"
    t.string "unit"
    t.decimal "quantity"
    t.decimal "unified_quantity"
    t.decimal "invest_ratio"
    t.string "good_type"
    t.decimal "step"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["organ_id"], name: "index_finance_funds_on_organ_id"
    t.index ["user_id"], name: "index_finance_funds_on_user_id"
  end

  create_table "finance_stocks", force: :cascade do |t|
    t.integer "member_id"
    t.integer "organ_id"
    t.integer "assessment_id"
    t.decimal "ratio"
    t.decimal "assess_amount"
    t.integer "amount"
    t.integer "expense_amount"
    t.json "expense_detail"
    t.string "note"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["assessment_id"], name: "index_finance_stocks_on_assessment_id"
    t.index ["member_id"], name: "index_finance_stocks_on_member_id"
    t.index ["organ_id"], name: "index_finance_stocks_on_organ_id"
  end

  create_table "finance_taxon_hierarchies", id: false, force: :cascade do |t|
    t.integer "ancestor_id", null: false
    t.integer "descendant_id", null: false
    t.integer "generations", null: false
    t.datetime "created_at"
    t.datetime "updated_at"
    t.index ["ancestor_id", "descendant_id", "generations"], name: "finance/taxon_anc_desc_idx", unique: true
    t.index ["ancestor_id"], name: "index_finance_taxon_hierarchies_on_ancestor_id"
    t.index ["descendant_id"], name: "index_finance_taxon_hierarchies_on_descendant_id"
  end

  create_table "finance_taxons", force: :cascade do |t|
    t.integer "parent_id"
    t.integer "organ_id"
    t.json "parent_ancestors"
    t.string "name"
    t.integer "position"
    t.boolean "take_stock"
    t.boolean "individual"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["organ_id"], name: "index_finance_taxons_on_organ_id"
    t.index ["parent_id"], name: "index_finance_taxons_on_parent_id"
  end

  create_table "form_examples", force: :cascade do |t|
    t.string "text"
    t.string "textarea"
    t.boolean "checkbox"
    t.boolean "radio"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "growth_aim_codes", force: :cascade do |t|
    t.integer "aim_id"
    t.string "controller_path"
    t.string "action_name"
    t.string "code", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["aim_id"], name: "index_growth_aim_codes_on_aim_id"
  end

  create_table "growth_aim_entities", force: :cascade do |t|
    t.integer "user_id"
    t.integer "aim_id"
    t.string "entity_type"
    t.integer "entity_id"
    t.integer "reward_expense_id"
    t.string "text_year"
    t.string "text_month"
    t.string "text_week"
    t.string "text_date"
    t.integer "present_point"
    t.string "state"
    t.datetime "last_access_at"
    t.string "ip"
    t.decimal "reward_amount"
    t.integer "aim_logs_count"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["aim_id"], name: "index_growth_aim_entities_on_aim_id"
    t.index ["entity_type", "entity_id"], name: "index_growth_aim_entities_on_entity"
    t.index ["reward_expense_id"], name: "index_growth_aim_entities_on_reward_expense_id"
    t.index ["user_id"], name: "index_growth_aim_entities_on_user_id"
  end

  create_table "growth_aim_logs", force: :cascade do |t|
    t.integer "user_id"
    t.integer "aim_id"
    t.string "entity_type"
    t.integer "entity_id"
    t.string "serial_number"
    t.string "ip"
    t.string "code"
    t.boolean "rewarded"
    t.datetime "created_at", null: false
    t.index ["aim_id"], name: "index_growth_aim_logs_on_aim_id"
    t.index ["entity_type", "entity_id"], name: "index_growth_aim_logs_on_entity"
    t.index ["user_id"], name: "index_growth_aim_logs_on_user_id"
  end

  create_table "growth_aim_users", force: :cascade do |t|
    t.integer "user_id"
    t.integer "aim_id"
    t.string "text_year"
    t.string "text_month"
    t.string "text_week"
    t.string "text_date"
    t.string "state"
    t.integer "reward_amount"
    t.integer "aim_entities_count"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["aim_id"], name: "index_growth_aim_users_on_aim_id"
    t.index ["user_id"], name: "index_growth_aim_users_on_user_id"
  end

  create_table "growth_aims", force: :cascade do |t|
    t.string "name"
    t.string "unit"
    t.string "repeat_type"
    t.decimal "rate"
    t.integer "task_point"
    t.integer "reward_point"
    t.integer "reward_amount"
    t.boolean "verbose"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "growth_praise_incomes", force: :cascade do |t|
    t.integer "reward_id"
    t.integer "user_id"
    t.integer "earner_id"
    t.string "source_type"
    t.integer "source_id"
    t.decimal "amount"
    t.decimal "profit_amount"
    t.decimal "royalty_amount"
    t.decimal "reward_amount"
    t.string "state"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["earner_id"], name: "index_growth_praise_incomes_on_earner_id"
    t.index ["reward_id"], name: "index_growth_praise_incomes_on_reward_id"
    t.index ["source_type", "source_id"], name: "index_growth_praise_incomes_on_source"
    t.index ["user_id"], name: "index_growth_praise_incomes_on_user_id"
  end

  create_table "growth_praise_users", force: :cascade do |t|
    t.integer "user_id"
    t.integer "reward_id"
    t.string "entity_type"
    t.integer "entity_id"
    t.decimal "amount"
    t.integer "position"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["entity_type", "entity_id"], name: "index_growth_praise_users_on_entity"
    t.index ["reward_id"], name: "index_growth_praise_users_on_reward_id"
    t.index ["user_id"], name: "index_growth_praise_users_on_user_id"
  end

  create_table "growth_reward_expenses", force: :cascade do |t|
    t.integer "user_id"
    t.integer "reward_id"
    t.integer "aim_id"
    t.decimal "amount"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["aim_id"], name: "index_growth_reward_expenses_on_aim_id"
    t.index ["reward_id"], name: "index_growth_reward_expenses_on_reward_id"
    t.index ["user_id"], name: "index_growth_reward_expenses_on_user_id"
  end

  create_table "growth_reward_incomes", force: :cascade do |t|
    t.integer "reward_id"
    t.integer "user_id"
    t.decimal "reward_amount"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["reward_id"], name: "index_growth_reward_incomes_on_reward_id"
    t.index ["user_id"], name: "index_growth_reward_incomes_on_user_id"
  end

  create_table "growth_rewards", force: :cascade do |t|
    t.string "entity_type"
    t.integer "entity_id"
    t.decimal "min_piece"
    t.decimal "max_piece"
    t.decimal "amount"
    t.decimal "income_amount"
    t.decimal "expense_amount"
    t.datetime "start_at"
    t.datetime "finish_at"
    t.boolean "enabled"
    t.integer "lock_version"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["entity_type", "entity_id"], name: "index_growth_rewards_on_entity"
  end

  create_table "interact_abuses", force: :cascade do |t|
    t.integer "user_id"
    t.string "abusement_type"
    t.integer "abusement_id"
    t.string "note"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["abusement_type", "abusement_id"], name: "index_interact_abuses_on_abusement"
    t.index ["user_id"], name: "index_interact_abuses_on_user_id"
  end

  create_table "interact_attitudes", force: :cascade do |t|
    t.integer "user_id"
    t.string "attitudinal_type"
    t.integer "attitudinal_id"
    t.string "opinion"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["attitudinal_type", "attitudinal_id"], name: "index_interact_attitudes_on_attitudinal"
    t.index ["user_id"], name: "index_interact_attitudes_on_user_id"
  end

  create_table "interact_comments", force: :cascade do |t|
    t.integer "user_id"
    t.integer "parent_id"
    t.string "commentable_type"
    t.integer "commentable_id"
    t.string "title"
    t.string "content"
    t.string "state"
    t.float "score"
    t.integer "liked_count"
    t.integer "star_count"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["commentable_type", "commentable_id"], name: "index_interact_comments_on_commentable"
    t.index ["parent_id"], name: "index_interact_comments_on_parent_id"
    t.index ["user_id"], name: "index_interact_comments_on_user_id"
  end

  create_table "interact_stars", force: :cascade do |t|
    t.string "starred_type"
    t.integer "starred_id"
    t.integer "user_id"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["starred_type", "starred_id"], name: "index_interact_stars_on_starred"
    t.index ["user_id"], name: "index_interact_stars_on_user_id"
  end

  create_table "log_queries", force: :cascade do |t|
    t.string "uuid"
    t.string "commit_uuid"
    t.string "name"
    t.boolean "async"
    t.string "sql"
    t.float "duration"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "log_query_dailies", force: :cascade do |t|
    t.integer "year"
    t.integer "month"
    t.integer "day"
    t.date "date"
    t.string "year_month"
    t.string "identifier"
    t.float "duration_avg"
    t.float "duration_max"
    t.float "duration_min"
    t.integer "total"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "log_request_dailies", force: :cascade do |t|
    t.integer "year"
    t.integer "month"
    t.integer "day"
    t.date "date"
    t.string "year_month"
    t.string "identifier"
    t.float "duration_avg"
    t.float "duration_max"
    t.float "duration_min"
    t.integer "total"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "log_request_weeklies", force: :cascade do |t|
    t.integer "year"
    t.integer "cweek"
    t.string "identifier"
    t.float "duration_avg"
    t.float "duration_max"
    t.float "duration_min"
    t.integer "total"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "log_requests", force: :cascade do |t|
    t.string "uuid"
    t.string "path"
    t.string "controller_name"
    t.string "action_name"
    t.json "params"
    t.json "headers"
    t.json "cookie"
    t.json "session"
    t.string "ip"
    t.string "session_id"
    t.string "format"
    t.string "commit_uuid"
    t.integer "status"
    t.integer "duration"
    t.float "view_duration"
    t.float "db_duration"
    t.integer "query_count"
    t.integer "query_cached_count"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "log_summary_dailies", force: :cascade do |t|
    t.integer "year"
    t.integer "month"
    t.integer "day"
    t.date "date"
    t.string "year_month"
    t.float "duration_avg"
    t.float "duration_max"
    t.float "duration_min"
    t.integer "total"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "markdown_assets", force: :cascade do |t|
    t.integer "git_id"
    t.string "name"
    t.string "path"
    t.string "download_url"
    t.string "sha"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["git_id"], name: "index_markdown_assets_on_git_id"
  end

  create_table "markdown_catalogs", force: :cascade do |t|
    t.integer "organ_id"
    t.integer "git_id"
    t.string "name"
    t.string "path"
    t.string "parent_path"
    t.integer "position"
    t.integer "depth"
    t.string "home_path"
    t.boolean "nav"
    t.boolean "published"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["git_id"], name: "index_markdown_catalogs_on_git_id"
    t.index ["organ_id"], name: "index_markdown_catalogs_on_organ_id"
  end

  create_table "markdown_github_apps", force: :cascade do |t|
    t.integer "organ_id"
    t.string "client_id"
    t.string "client_secret"
    t.string "state"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["organ_id"], name: "index_markdown_github_apps_on_organ_id"
  end

  create_table "markdown_gits", force: :cascade do |t|
    t.integer "organ_id"
    t.integer "github_user_id"
    t.string "type"
    t.string "base_name"
    t.string "working_directory"
    t.string "remote_url"
    t.string "last_commit_message"
    t.datetime "last_commit_at"
    t.string "secret"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["github_user_id"], name: "index_markdown_gits_on_github_user_id"
    t.index ["organ_id"], name: "index_markdown_gits_on_organ_id"
  end

  create_table "markdown_posts", force: :cascade do |t|
    t.integer "git_id"
    t.integer "organ_id"
    t.string "markdown"
    t.string "title"
    t.string "html"
    t.string "layout"
    t.string "path"
    t.string "slug"
    t.string "catalog_path"
    t.string "oid"
    t.integer "position"
    t.boolean "published"
    t.boolean "shared"
    t.boolean "nav"
    t.datetime "last_commit_at"
    t.string "target"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["git_id"], name: "index_markdown_posts_on_git_id"
    t.index ["organ_id"], name: "index_markdown_posts_on_organ_id"
  end

  create_table "meta_actions", force: :cascade do |t|
    t.string "namespace_identifier", null: false
    t.string "business_identifier", null: false
    t.string "controller_path", null: false
    t.string "controller_name", null: false
    t.string "action_name", null: false
    t.string "identifier"
    t.string "path"
    t.string "verb"
    t.integer "position"
    t.boolean "landmark"
    t.datetime "synced_at"
    t.boolean "testable"
    t.string "request_as"
    t.json "required_parts"
    t.string "operation"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "meta_businesses", force: :cascade do |t|
    t.string "name"
    t.string "identifier", null: false
    t.integer "position"
    t.datetime "synced_at"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "meta_columns", force: :cascade do |t|
    t.string "record_name"
    t.string "column_name"
    t.string "sql_type"
    t.string "column_type"
    t.integer "column_limit"
    t.string "comment"
    t.boolean "defined_db"
    t.boolean "defined_model"
    t.boolean "belongs_enable"
    t.string "belongs_table"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "meta_controllers", force: :cascade do |t|
    t.string "namespace_identifier", null: false
    t.string "business_identifier", null: false
    t.string "controller_path", null: false
    t.string "controller_name", null: false
    t.datetime "synced_at"
    t.integer "position"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "meta_namespaces", force: :cascade do |t|
    t.string "name"
    t.string "identifier", null: false
    t.boolean "verify_organ"
    t.boolean "verify_member"
    t.boolean "verify_user"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "meta_operations", force: :cascade do |t|
    t.string "action_name"
    t.string "operation"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "meta_records", force: :cascade do |t|
    t.string "name"
    t.string "record_name"
    t.string "table_name"
    t.string "description"
    t.boolean "defined_db"
    t.boolean "customizable"
    t.string "business_identifier"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "mqtt_acl", force: :cascade do |t|
    t.string "username"
    t.string "permission"
    t.string "action"
    t.string "topic"
    t.string "ip"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "mqtt_user", force: :cascade do |t|
    t.string "username"
    t.string "ip"
    t.string "password_hash"
    t.string "password"
    t.string "note"
    t.boolean "is_superuser"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "notice_announcement_departments", force: :cascade do |t|
    t.integer "announcement_id"
    t.integer "department_id"
    t.integer "organ_id"
    t.integer "notifications_count"
    t.string "state"
    t.datetime "announce_at"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["announcement_id"], name: "index_notice_announcement_departments_on_announcement_id"
    t.index ["department_id"], name: "index_notice_announcement_departments_on_department_id"
    t.index ["organ_id"], name: "index_notice_announcement_departments_on_organ_id"
  end

  create_table "notice_announcement_job_titles", force: :cascade do |t|
    t.integer "announcement_id"
    t.integer "job_title_id"
    t.integer "department_id"
    t.integer "organ_id"
    t.integer "notifications_count"
    t.string "state"
    t.datetime "announce_at"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["announcement_id"], name: "index_notice_announcement_job_titles_on_announcement_id"
    t.index ["department_id"], name: "index_notice_announcement_job_titles_on_department_id"
    t.index ["job_title_id"], name: "index_notice_announcement_job_titles_on_job_title_id"
    t.index ["organ_id"], name: "index_notice_announcement_job_titles_on_organ_id"
  end

  create_table "notice_announcement_organs", force: :cascade do |t|
    t.integer "announcement_id"
    t.integer "organ_id"
    t.integer "notifications_count"
    t.string "state"
    t.datetime "announce_at"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["announcement_id"], name: "index_notice_announcement_organs_on_announcement_id"
    t.index ["organ_id"], name: "index_notice_announcement_organs_on_organ_id"
  end

  create_table "notice_announcement_user_tags", force: :cascade do |t|
    t.integer "announcement_id"
    t.integer "user_tag_id"
    t.integer "notifications_count"
    t.string "state"
    t.datetime "announce_at"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["announcement_id"], name: "index_notice_announcement_user_tags_on_announcement_id"
    t.index ["user_tag_id"], name: "index_notice_announcement_user_tags_on_user_tag_id"
  end

  create_table "notice_announcements", force: :cascade do |t|
    t.integer "organ_id"
    t.string "publisher_type"
    t.integer "publisher_id"
    t.string "type"
    t.string "title"
    t.string "body"
    t.string "link"
    t.integer "notifications_count"
    t.integer "readed_count"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["organ_id"], name: "index_notice_announcements_on_organ_id"
    t.index ["publisher_type", "publisher_id"], name: "index_notice_announcements_on_publisher"
  end

  create_table "notice_notification_sendings", force: :cascade do |t|
    t.integer "notification_id"
    t.string "way"
    t.string "sent_to"
    t.datetime "sent_at"
    t.string "sent_result"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["notification_id"], name: "index_notice_notification_sendings_on_notification_id"
  end

  create_table "notice_notifications", force: :cascade do |t|
    t.integer "organ_id"
    t.string "sender_type"
    t.integer "sender_id"
    t.string "notifiable_type"
    t.integer "notifiable_id"
    t.string "linked_type"
    t.integer "linked_id"
    t.string "type"
    t.string "state"
    t.string "title"
    t.string "body"
    t.string "link"
    t.datetime "sending_at"
    t.datetime "read_at"
    t.string "code"
    t.boolean "official"
    t.boolean "archived"
    t.datetime "created_at", null: false
    t.integer "receiver_id"
    t.index ["linked_type", "linked_id"], name: "index_notice_notifications_on_linked"
    t.index ["notifiable_type", "notifiable_id"], name: "index_notice_notifications_on_notifiable"
    t.index ["organ_id"], name: "index_notice_notifications_on_organ_id"
    t.index ["sender_type", "sender_id"], name: "index_notice_notifications_on_sender"
  end

  create_table "one_ai_app_models", force: :cascade do |t|
    t.integer "app_id"
    t.string "name"
    t.boolean "default"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["app_id"], name: "index_one_ai_app_models_on_app_id"
  end

  create_table "one_ai_apps", force: :cascade do |t|
    t.integer "organ_id"
    t.string "base_url"
    t.string "type"
    t.string "name"
    t.string "appid"
    t.string "secret"
    t.integer "position"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["organ_id"], name: "index_one_ai_apps_on_organ_id"
  end

  create_table "one_ai_chats", force: :cascade do |t|
    t.string "title"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "one_ai_messages", force: :cascade do |t|
    t.integer "chat_id"
    t.string "type"
    t.string "content"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["chat_id"], name: "index_one_ai_messages_on_chat_id"
  end

  create_table "one_ai_system_apps", force: :cascade do |t|
    t.integer "system_id"
    t.integer "app_id"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["app_id"], name: "index_one_ai_system_apps_on_app_id"
    t.index ["system_id"], name: "index_one_ai_system_apps_on_system_id"
  end

  create_table "one_ai_systems", force: :cascade do |t|
    t.string "name"
    t.string "content"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "org_department_grants", force: :cascade do |t|
    t.integer "organ_id"
    t.integer "organ_handle_id"
    t.integer "department_id"
    t.integer "job_title_id"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["department_id"], name: "index_org_department_grants_on_department_id"
    t.index ["job_title_id"], name: "index_org_department_grants_on_job_title_id"
    t.index ["organ_handle_id"], name: "index_org_department_grants_on_organ_handle_id"
    t.index ["organ_id"], name: "index_org_department_grants_on_organ_id"
  end

  create_table "org_department_hierarchies", id: false, force: :cascade do |t|
    t.integer "ancestor_id", null: false
    t.integer "descendant_id", null: false
    t.integer "generations", null: false
    t.datetime "created_at"
    t.datetime "updated_at"
    t.index ["ancestor_id", "descendant_id", "generations"], name: "org/department_anc_desc_idx", unique: true
    t.index ["ancestor_id"], name: "index_org_department_hierarchies_on_ancestor_id"
    t.index ["descendant_id"], name: "index_org_department_hierarchies_on_descendant_id"
  end

  create_table "org_departments", force: :cascade do |t|
    t.integer "parent_id"
    t.integer "organ_id"
    t.integer "superior_id"
    t.json "parent_ancestors"
    t.string "name"
    t.integer "needed_number"
    t.integer "member_departments_count"
    t.integer "all_member_departments_count"
    t.json "superior_ancestors"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["organ_id"], name: "index_org_departments_on_organ_id"
    t.index ["parent_id"], name: "index_org_departments_on_parent_id"
    t.index ["superior_id"], name: "index_org_departments_on_superior_id"
  end

  create_table "org_job_titles", force: :cascade do |t|
    t.integer "department_id"
    t.integer "department_root_id"
    t.integer "super_job_title_id"
    t.integer "grade"
    t.integer "super_grade"
    t.string "name"
    t.string "description"
    t.integer "limit_member"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["department_id"], name: "index_org_job_titles_on_department_id"
    t.index ["department_root_id"], name: "index_org_job_titles_on_department_root_id"
    t.index ["super_job_title_id"], name: "index_org_job_titles_on_super_job_title_id"
  end

  create_table "org_job_transfers", force: :cascade do |t|
    t.integer "member_id"
    t.integer "to_department_id"
    t.integer "to_job_title_id"
    t.integer "from_department_id"
    t.integer "from_job_title_id"
    t.string "state"
    t.date "transfer_on"
    t.string "reason_note"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["from_department_id"], name: "index_org_job_transfers_on_from_department_id"
    t.index ["from_job_title_id"], name: "index_org_job_transfers_on_from_job_title_id"
    t.index ["member_id"], name: "index_org_job_transfers_on_member_id"
    t.index ["to_department_id"], name: "index_org_job_transfers_on_to_department_id"
    t.index ["to_job_title_id"], name: "index_org_job_transfers_on_to_job_title_id"
  end

  create_table "org_member_departments", force: :cascade do |t|
    t.integer "member_id"
    t.integer "department_id"
    t.integer "job_title_id"
    t.json "department_ancestors"
    t.integer "department_root_id"
    t.integer "superior_id"
    t.integer "grade"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["department_id"], name: "index_org_member_departments_on_department_id"
    t.index ["job_title_id"], name: "index_org_member_departments_on_job_title_id"
    t.index ["member_id"], name: "index_org_member_departments_on_member_id"
  end

  create_table "org_members", force: :cascade do |t|
    t.integer "organ_id"
    t.integer "cache_id"
    t.integer "mock_cache_id"
    t.integer "member_inviter_id"
    t.string "identity"
    t.string "experience"
    t.string "attendance_number"
    t.integer "organ_root_id"
    t.string "name"
    t.string "number"
    t.date "join_on"
    t.boolean "enabled"
    t.boolean "inviter"
    t.boolean "owned"
    t.string "state"
    t.json "department_ancestors"
    t.integer "pomodoro"
    t.integer "maintains_count"
    t.integer "promote_goods_count"
    t.string "notifiable_types"
    t.json "counters"
    t.integer "showtime"
    t.boolean "accept_email"
    t.string "corp_userid"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["cache_id"], name: "index_org_members_on_cache_id"
    t.index ["member_inviter_id"], name: "index_org_members_on_member_inviter_id"
    t.index ["mock_cache_id"], name: "index_org_members_on_mock_cache_id"
    t.index ["organ_id"], name: "index_org_members_on_organ_id"
  end

  create_table "org_organ_domains", force: :cascade do |t|
    t.integer "organ_id"
    t.string "subdomain"
    t.string "domain"
    t.string "host"
    t.boolean "default"
    t.string "beian"
    t.string "redirect_controller"
    t.string "redirect_action"
    t.string "scheme"
    t.string "kind"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["organ_id"], name: "index_org_organ_domains_on_organ_id"
  end

  create_table "org_organ_handles", force: :cascade do |t|
    t.string "record_class"
    t.string "record_column"
    t.string "name"
    t.string "description"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "org_organ_hierarchies", id: false, force: :cascade do |t|
    t.integer "ancestor_id", null: false
    t.integer "descendant_id", null: false
    t.integer "generations", null: false
    t.datetime "created_at"
    t.datetime "updated_at"
    t.index ["ancestor_id", "descendant_id", "generations"], name: "org/organ_anc_desc_idx", unique: true
    t.index ["ancestor_id"], name: "index_org_organ_hierarchies_on_ancestor_id"
    t.index ["descendant_id"], name: "index_org_organ_hierarchies_on_descendant_id"
  end

  create_table "org_organs", force: :cascade do |t|
    t.integer "area_id"
    t.integer "provider_id"
    t.integer "parent_id"
    t.integer "cache_id"
    t.integer "mock_cache_id"
    t.integer "corp_user_id"
    t.string "name"
    t.string "name_short"
    t.string "address"
    t.string "address_short"
    t.boolean "official"
    t.boolean "joinable"
    t.boolean "partnership"
    t.string "code"
    t.string "license"
    t.string "service_url"
    t.string "provider_token"
    t.json "theme_settings"
    t.integer "members_count"
    t.integer "children_count"
    t.json "area_ancestors"
    t.json "parent_ancestors"
    t.json "counters"
    t.string "dispatches"
    t.string "dispatch"
    t.string "print_note"
    t.boolean "auto_purchase"
    t.boolean "admin"
    t.boolean "production_enabled"
    t.boolean "debug_enabled"
    t.integer "limit_wechat"
    t.integer "limit_wechat_menu"
    t.string "appid"
    t.integer "desks_count"
    t.time "start_at"
    t.time "finish_at"
    t.integer "printer_aims_count"
    t.boolean "printer_online"
    t.boolean "auto_prepare"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["area_id"], name: "index_org_organs_on_area_id"
    t.index ["cache_id"], name: "index_org_organs_on_cache_id"
    t.index ["corp_user_id"], name: "index_org_organs_on_corp_user_id"
    t.index ["mock_cache_id"], name: "index_org_organs_on_mock_cache_id"
    t.index ["parent_id"], name: "index_org_organs_on_parent_id"
    t.index ["provider_id"], name: "index_org_organs_on_provider_id"
  end

  create_table "org_resign_reasons", force: :cascade do |t|
    t.string "name"
    t.integer "position"
    t.integer "resigns_count"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "org_resign_references", force: :cascade do |t|
    t.integer "resign_id"
    t.integer "resign_reason_id"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["resign_id"], name: "index_org_resign_references_on_resign_id"
    t.index ["resign_reason_id"], name: "index_org_resign_references_on_resign_reason_id"
  end

  create_table "org_resigns", force: :cascade do |t|
    t.integer "member_id"
    t.date "leave_on"
    t.string "reason_note"
    t.string "handover_note"
    t.string "comment"
    t.string "state"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["member_id"], name: "index_org_resigns_on_member_id"
  end

  create_table "org_shortcuts", force: :cascade do |t|
    t.integer "member_id"
    t.string "controller"
    t.string "action"
    t.string "business"
    t.string "namespace"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["member_id"], name: "index_org_shortcuts_on_member_id"
  end

  create_table "org_super_job_titles", force: :cascade do |t|
    t.integer "organ_id"
    t.integer "grade"
    t.string "name"
    t.string "description"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["organ_id"], name: "index_org_super_job_titles_on_organ_id"
  end

  create_table "org_supports", force: :cascade do |t|
    t.integer "member_id"
    t.integer "department_id"
    t.integer "organ_id"
    t.integer "supporter_id"
    t.string "name"
    t.integer "grade"
    t.string "code"
    t.json "department_ancestors"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["department_id"], name: "index_org_supports_on_department_id"
    t.index ["member_id"], name: "index_org_supports_on_member_id"
    t.index ["organ_id"], name: "index_org_supports_on_organ_id"
    t.index ["supporter_id"], name: "index_org_supports_on_supporter_id"
  end

  create_table "org_tutorials", force: :cascade do |t|
    t.integer "member_id"
    t.integer "tutor_id"
    t.string "state"
    t.string "accepted_status"
    t.string "verified"
    t.string "kind"
    t.date "start_on"
    t.date "finish_on"
    t.string "performance"
    t.integer "allowance"
    t.string "note"
    t.string "comment"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["member_id"], name: "index_org_tutorials_on_member_id"
    t.index ["tutor_id"], name: "index_org_tutorials_on_tutor_id"
  end

  create_table "print_errs", force: :cascade do |t|
    t.integer "organ_id"
    t.string "name"
    t.string "err_msg"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["organ_id"], name: "index_print_errs_on_organ_id"
  end

  create_table "print_mqtt_apps", force: :cascade do |t|
    t.string "key"
    t.string "secret"
    t.string "base_url"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "print_printer_aims", force: :cascade do |t|
    t.integer "organ_id"
    t.integer "printer_id"
    t.string "aim"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["organ_id"], name: "index_print_printer_aims_on_organ_id"
    t.index ["printer_id"], name: "index_print_printer_aims_on_printer_id"
  end

  create_table "print_printer_logs", force: :cascade do |t|
    t.integer "printer_id"
    t.string "note"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["printer_id"], name: "index_print_printer_logs_on_printer_id"
  end

  create_table "print_printers", force: :cascade do |t|
    t.string "dev_network"
    t.string "dev_ip"
    t.boolean "online"
    t.datetime "registered_at"
    t.datetime "authorized_at"
    t.datetime "ready_at"
    t.datetime "offline_at"
    t.datetime "except_at"
    t.string "username"
    t.string "password"
    t.string "bluetooth_addr"
    t.string "type"
    t.string "name"
    t.string "encoding"
    t.string "dev_imei"
    t.string "dev_vendor"
    t.string "dev_tel"
    t.string "dev_spec"
    t.boolean "dev_cut"
    t.boolean "dev_step"
    t.string "dev_desc"
    t.string "dev_version"
    t.string "dev_type"
    t.string "dev_cut_type"
    t.json "extra"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "print_tasks", force: :cascade do |t|
    t.integer "organ_id"
    t.integer "template_id"
    t.integer "printer_id"
    t.json "payload"
    t.string "gid"
    t.string "type"
    t.string "aim"
    t.string "uid"
    t.datetime "print_at"
    t.datetime "completed_at"
    t.string "raw"
    t.string "note"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["organ_id"], name: "index_print_tasks_on_organ_id"
    t.index ["printer_id"], name: "index_print_tasks_on_printer_id"
    t.index ["template_id"], name: "index_print_tasks_on_template_id"
  end

  create_table "print_template_items", force: :cascade do |t|
    t.integer "template_id"
    t.string "unit"
    t.string "kind"
    t.string "align"
    t.string "expr"
    t.string "type"
    t.string "name"
    t.string "code"
    t.integer "position"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["template_id"], name: "index_print_template_items_on_template_id"
  end

  create_table "print_template_table_items", force: :cascade do |t|
    t.integer "template_table_id"
    t.string "name"
    t.integer "width"
    t.string "prefix"
    t.string "suffix"
    t.integer "position"
    t.string "input"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["template_table_id"], name: "index_print_template_table_items_on_template_table_id"
  end

  create_table "print_templates", force: :cascade do |t|
    t.integer "organ_id"
    t.string "name"
    t.string "spec"
    t.boolean "global"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["organ_id"], name: "index_print_templates_on_organ_id"
  end

  create_table "roled_cache_roles", force: :cascade do |t|
    t.integer "role_id"
    t.integer "cache_id"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["cache_id"], name: "index_roled_cache_roles_on_cache_id"
    t.index ["role_id"], name: "index_roled_cache_roles_on_role_id"
  end

  create_table "roled_caches", force: :cascade do |t|
    t.string "str_role_ids"
    t.json "roles_arr"
    t.json "role_hash"
    t.json "business_hash"
    t.string "who_type"
    t.boolean "mock"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "roled_menus", force: :cascade do |t|
    t.integer "role_id"
    t.string "controller_path"
    t.string "action_name"
    t.string "identifier"
    t.string "icon"
    t.integer "position"
    t.string "namespace"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["role_id"], name: "index_roled_menus_on_role_id"
  end

  create_table "roled_role_rules", force: :cascade do |t|
    t.integer "role_id"
    t.string "business_identifier"
    t.string "namespace_identifier"
    t.string "controller_path"
    t.string "action_name"
    t.string "identifier"
    t.string "params_name"
    t.string "params_identifier"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["role_id"], name: "index_roled_role_rules_on_role_id"
  end

  create_table "roled_role_types", force: :cascade do |t|
    t.integer "role_id"
    t.string "who_type"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["role_id"], name: "index_roled_role_types_on_role_id"
  end

  create_table "roled_role_whos", force: :cascade do |t|
    t.integer "role_id"
    t.string "who_type"
    t.integer "who_id"
    t.boolean "mock"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["role_id"], name: "index_roled_role_whos_on_role_id"
    t.index ["who_type", "who_id"], name: "index_roled_role_whos_on_who"
  end

  create_table "roled_roles", force: :cascade do |t|
    t.string "name"
    t.string "tip"
    t.string "description"
    t.boolean "visible"
    t.json "role_hash"
    t.json "business_hash"
    t.string "subdomain"
    t.string "with_mock_id"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "roled_tabs", force: :cascade do |t|
    t.integer "role_id"
    t.string "name"
    t.string "path"
    t.string "icon"
    t.integer "position"
    t.string "namespace"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["role_id"], name: "index_roled_tabs_on_role_id"
  end

  create_table "ship_address_uses", force: :cascade do |t|
    t.integer "address_id"
    t.string "kind"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["address_id"], name: "index_ship_address_uses_on_address_id"
  end

  create_table "ship_addresses", force: :cascade do |t|
    t.integer "area_id"
    t.integer "organ_id"
    t.integer "user_id"
    t.integer "member_id"
    t.integer "member_organ_id"
    t.integer "station_id"
    t.integer "client_id"
    t.integer "contact_id"
    t.integer "agent_id"
    t.string "name"
    t.string "detail"
    t.string "contact_person"
    t.string "tel"
    t.string "post_code"
    t.string "source"
    t.string "cached_key"
    t.boolean "principal"
    t.integer "pending_count"
    t.json "area_ancestors"
    t.string "floor"
    t.string "room"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["agent_id"], name: "index_ship_addresses_on_agent_id"
    t.index ["area_id"], name: "index_ship_addresses_on_area_id"
    t.index ["client_id"], name: "index_ship_addresses_on_client_id"
    t.index ["contact_id"], name: "index_ship_addresses_on_contact_id"
    t.index ["member_id"], name: "index_ship_addresses_on_member_id"
    t.index ["member_organ_id"], name: "index_ship_addresses_on_member_organ_id"
    t.index ["organ_id"], name: "index_ship_addresses_on_organ_id"
    t.index ["station_id"], name: "index_ship_addresses_on_station_id"
    t.index ["user_id"], name: "index_ship_addresses_on_user_id"
  end

  create_table "ship_area_hierarchies", id: false, force: :cascade do |t|
    t.integer "ancestor_id", null: false
    t.integer "descendant_id", null: false
    t.integer "generations", null: false
    t.datetime "created_at"
    t.datetime "updated_at"
    t.index ["ancestor_id", "descendant_id", "generations"], name: "ship/area_anc_desc_idx", unique: true
    t.index ["ancestor_id"], name: "index_ship_area_hierarchies_on_ancestor_id"
    t.index ["descendant_id"], name: "index_ship_area_hierarchies_on_descendant_id"
  end

  create_table "ship_areas", force: :cascade do |t|
    t.integer "parent_id"
    t.string "name"
    t.string "full"
    t.boolean "published"
    t.boolean "popular"
    t.json "names"
    t.integer "level"
    t.string "timezone"
    t.string "locale"
    t.string "code"
    t.json "parent_ancestors"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["parent_id"], name: "index_ship_areas_on_parent_id"
  end

  create_table "ship_box_holds", force: :cascade do |t|
    t.integer "box_specification_id"
    t.integer "organ_id"
    t.integer "user_id"
    t.integer "member_id"
    t.integer "member_organ_id"
    t.integer "boxes_count"
    t.integer "rented_amount"
    t.integer "owned_amount"
    t.integer "box_host_id"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["box_specification_id"], name: "index_ship_box_holds_on_box_specification_id"
    t.index ["member_id"], name: "index_ship_box_holds_on_member_id"
    t.index ["member_organ_id"], name: "index_ship_box_holds_on_member_organ_id"
    t.index ["organ_id"], name: "index_ship_box_holds_on_organ_id"
    t.index ["user_id"], name: "index_ship_box_holds_on_user_id"
  end

  create_table "ship_box_hosts", force: :cascade do |t|
    t.integer "organ_id"
    t.integer "box_specification_id"
    t.integer "boxes_count"
    t.integer "tradable_count"
    t.virtual "traded_count", type: :integer, as: "boxes_count - tradable_count", stored: true
    t.integer "rent_charges_count"
    t.string "rent_unit"
    t.string "name"
    t.decimal "price"
    t.decimal "advance_price"
    t.json "card_price"
    t.json "wallet_price"
    t.json "extra"
    t.string "unit"
    t.decimal "quantity"
    t.decimal "unified_quantity"
    t.decimal "invest_ratio"
    t.string "good_type"
    t.decimal "step"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["box_specification_id"], name: "index_ship_box_hosts_on_box_specification_id"
    t.index ["organ_id"], name: "index_ship_box_hosts_on_organ_id"
  end

  create_table "ship_box_logs", force: :cascade do |t|
    t.integer "box_id"
    t.string "boxed_type"
    t.integer "boxed_id"
    t.datetime "boxed_in_at"
    t.datetime "boxed_out_at"
    t.integer "duration"
    t.string "confirm_mode"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["box_id"], name: "index_ship_box_logs_on_box_id"
    t.index ["boxed_type", "boxed_id"], name: "index_ship_box_logs_on_boxed"
  end

  create_table "ship_box_proxy_buys", force: :cascade do |t|
    t.integer "organ_id"
    t.integer "box_specification_id"
    t.integer "box_host_id"
    t.integer "buyable_count"
    t.decimal "price"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["box_host_id"], name: "index_ship_box_proxy_buys_on_box_host_id"
    t.index ["box_specification_id"], name: "index_ship_box_proxy_buys_on_box_specification_id"
    t.index ["organ_id"], name: "index_ship_box_proxy_buys_on_organ_id"
  end

  create_table "ship_box_proxy_sells", force: :cascade do |t|
    t.integer "box_specification_id"
    t.integer "organ_id"
    t.integer "sellable_count"
    t.decimal "price"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["box_specification_id"], name: "index_ship_box_proxy_sells_on_box_specification_id"
    t.index ["organ_id"], name: "index_ship_box_proxy_sells_on_organ_id"
  end

  create_table "ship_box_sells", force: :cascade do |t|
    t.integer "box_specification_id"
    t.integer "organ_id"
    t.integer "user_id"
    t.integer "member_id"
    t.integer "member_organ_id"
    t.decimal "price"
    t.integer "amount"
    t.integer "done_amount"
    t.integer "rest_amount"
    t.string "state"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["box_specification_id"], name: "index_ship_box_sells_on_box_specification_id"
    t.index ["member_id"], name: "index_ship_box_sells_on_member_id"
    t.index ["member_organ_id"], name: "index_ship_box_sells_on_member_organ_id"
    t.index ["organ_id"], name: "index_ship_box_sells_on_organ_id"
    t.index ["user_id"], name: "index_ship_box_sells_on_user_id"
  end

  create_table "ship_box_specifications", force: :cascade do |t|
    t.string "name"
    t.integer "width"
    t.integer "length"
    t.integer "height"
    t.integer "boxes_count"
    t.string "unit"
    t.string "code"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "ship_boxes", force: :cascade do |t|
    t.integer "organ_id"
    t.integer "box_specification_id"
    t.string "code"
    t.integer "shipment_items_count"
    t.integer "box_logs_count"
    t.string "status"
    t.string "state"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["box_specification_id"], name: "index_ship_boxes_on_box_specification_id"
    t.index ["organ_id"], name: "index_ship_boxes_on_organ_id"
  end

  create_table "ship_car_drivers", force: :cascade do |t|
    t.integer "car_id"
    t.integer "driver_id"
    t.json "repeat_days"
    t.string "event_type"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["car_id"], name: "index_ship_car_drivers_on_car_id"
    t.index ["driver_id"], name: "index_ship_car_drivers_on_driver_id"
  end

  create_table "ship_cars", force: :cascade do |t|
    t.integer "organ_id"
    t.integer "user_id"
    t.string "brand"
    t.string "location"
    t.string "number"
    t.string "tel"
    t.json "detail"
    t.string "carriage"
    t.string "kind"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["organ_id"], name: "index_ship_cars_on_organ_id"
    t.index ["user_id"], name: "index_ship_cars_on_user_id"
  end

  create_table "ship_drivers", force: :cascade do |t|
    t.integer "organ_id"
    t.integer "user_id"
    t.integer "member_id"
    t.string "name"
    t.string "number"
    t.json "detail"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["member_id"], name: "index_ship_drivers_on_member_id"
    t.index ["organ_id"], name: "index_ship_drivers_on_organ_id"
    t.index ["user_id"], name: "index_ship_drivers_on_user_id"
  end

  create_table "ship_favorites", force: :cascade do |t|
    t.integer "user_id"
    t.integer "driver_id"
    t.string "remark"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["driver_id"], name: "index_ship_favorites_on_driver_id"
    t.index ["user_id"], name: "index_ship_favorites_on_user_id"
  end

  create_table "ship_ips", force: :cascade do |t|
    t.string "ip_address"
    t.string "ip_city"
    t.decimal "lat"
    t.decimal "lng"
    t.string "code"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "ship_line_similars", force: :cascade do |t|
    t.integer "line_id"
    t.integer "similar_id"
    t.decimal "score"
    t.integer "position"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["line_id"], name: "index_ship_line_similars_on_line_id"
    t.index ["similar_id"], name: "index_ship_line_similars_on_similar_id"
  end

  create_table "ship_line_stations", force: :cascade do |t|
    t.integer "organ_id"
    t.integer "line_id"
    t.integer "station_id"
    t.integer "position"
    t.integer "expected_minutes"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["line_id"], name: "index_ship_line_stations_on_line_id"
    t.index ["organ_id"], name: "index_ship_line_stations_on_organ_id"
    t.index ["station_id"], name: "index_ship_line_stations_on_station_id"
  end

  create_table "ship_lines", force: :cascade do |t|
    t.string "name"
    t.string "start_name"
    t.string "finish_name"
    t.integer "line_stations_count"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "ship_locations", force: :cascade do |t|
    t.integer "area_id"
    t.integer "way_id"
    t.integer "station_id"
    t.string "name"
    t.integer "position"
    t.string "poiname"
    t.string "poiaddress"
    t.string "cityname"
    t.decimal "lat"
    t.decimal "lng"
    t.string "coordinate"
    t.json "area_ancestors"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["area_id"], name: "index_ship_locations_on_area_id"
    t.index ["station_id"], name: "index_ship_locations_on_station_id"
    t.index ["way_id"], name: "index_ship_locations_on_way_id"
  end

  create_table "ship_packageds", force: :cascade do |t|
    t.integer "item_id"
    t.string "good_type"
    t.integer "good_id"
    t.integer "package_id"
    t.string "item_status"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["good_type", "good_id"], name: "index_ship_packageds_on_good"
    t.index ["item_id"], name: "index_ship_packageds_on_item_id"
    t.index ["package_id"], name: "index_ship_packageds_on_package_id"
  end

  create_table "ship_packages", force: :cascade do |t|
    t.integer "organ_id"
    t.integer "user_id"
    t.integer "produce_plan_id"
    t.integer "from_station_id"
    t.integer "from_address_id"
    t.integer "station_id"
    t.integer "address_id"
    t.integer "box_id"
    t.integer "current_shipment_id"
    t.string "state"
    t.date "expected_on"
    t.string "pick_mode"
    t.string "confirm_mode"
    t.datetime "boxed_in_at"
    t.datetime "boxed_out_at"
    t.integer "packageds_count"
    t.integer "shipment_items_count"
    t.string "tracking_number"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["address_id"], name: "index_ship_packages_on_address_id"
    t.index ["box_id"], name: "index_ship_packages_on_box_id"
    t.index ["current_shipment_id"], name: "index_ship_packages_on_current_shipment_id"
    t.index ["from_address_id"], name: "index_ship_packages_on_from_address_id"
    t.index ["from_station_id"], name: "index_ship_packages_on_from_station_id"
    t.index ["organ_id"], name: "index_ship_packages_on_organ_id"
    t.index ["produce_plan_id"], name: "index_ship_packages_on_produce_plan_id"
    t.index ["station_id"], name: "index_ship_packages_on_station_id"
    t.index ["user_id"], name: "index_ship_packages_on_user_id"
  end

  create_table "ship_shipment_items", force: :cascade do |t|
    t.integer "loaded_station_id"
    t.integer "unloaded_station_id"
    t.integer "shipment_id"
    t.integer "package_id"
    t.integer "station_id"
    t.integer "box_id"
    t.datetime "loaded_at"
    t.datetime "unloaded_at"
    t.string "confirm_mode"
    t.string "state"
    t.string "status"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["box_id"], name: "index_ship_shipment_items_on_box_id"
    t.index ["loaded_station_id"], name: "index_ship_shipment_items_on_loaded_station_id"
    t.index ["package_id"], name: "index_ship_shipment_items_on_package_id"
    t.index ["shipment_id"], name: "index_ship_shipment_items_on_shipment_id"
    t.index ["station_id"], name: "index_ship_shipment_items_on_station_id"
    t.index ["unloaded_station_id"], name: "index_ship_shipment_items_on_unloaded_station_id"
  end

  create_table "ship_shipment_logs", force: :cascade do |t|
    t.integer "shipment_id"
    t.integer "station_id"
    t.datetime "expected_leave_at"
    t.datetime "left_at"
    t.datetime "arrived_at"
    t.datetime "prepared_at"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["shipment_id"], name: "index_ship_shipment_logs_on_shipment_id"
    t.index ["station_id"], name: "index_ship_shipment_logs_on_station_id"
  end

  create_table "ship_shipments", force: :cascade do |t|
    t.integer "organ_id"
    t.integer "line_id"
    t.integer "car_id"
    t.integer "driver_id"
    t.integer "current_line_station_id"
    t.string "shipping_type"
    t.integer "shipping_id"
    t.string "type"
    t.datetime "expected_leave_at"
    t.datetime "expected_arrive_at"
    t.datetime "left_at"
    t.datetime "arrived_at"
    t.date "load_on"
    t.integer "shipment_items_count"
    t.integer "expected_minutes"
    t.string "state"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["car_id"], name: "index_ship_shipments_on_car_id"
    t.index ["current_line_station_id"], name: "index_ship_shipments_on_current_line_station_id"
    t.index ["driver_id"], name: "index_ship_shipments_on_driver_id"
    t.index ["line_id"], name: "index_ship_shipments_on_line_id"
    t.index ["organ_id"], name: "index_ship_shipments_on_organ_id"
    t.index ["shipping_type", "shipping_id"], name: "index_ship_shipments_on_shipping"
  end

  create_table "ship_ways", force: :cascade do |t|
    t.integer "organ_id"
    t.integer "user_id"
    t.integer "line_id"
    t.string "name"
    t.string "start_name"
    t.string "finish_name"
    t.integer "locations_count"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["line_id"], name: "index_ship_ways_on_line_id"
    t.index ["organ_id"], name: "index_ship_ways_on_organ_id"
    t.index ["user_id"], name: "index_ship_ways_on_user_id"
  end

  create_table "solid_queue_job_counter_caches", force: :cascade do |t|
    t.date "begin_on"
    t.date "end_on"
    t.string "note"
    t.integer "count"
    t.json "values"
    t.date "today"
    t.string "today_begin_id"
    t.integer "version"
    t.integer "counter_years_count"
    t.integer "counter_months_count"
    t.integer "counter_days_count"
    t.string "queue_name"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "space_buildings", force: :cascade do |t|
    t.integer "station_id"
    t.string "name"
    t.string "code"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["station_id"], name: "index_space_buildings_on_station_id"
  end

  create_table "space_desks", force: :cascade do |t|
    t.integer "room_id"
    t.integer "organ_id"
    t.string "name"
    t.string "code"
    t.integer "width"
    t.integer "height"
    t.integer "length"
    t.integer "people"
    t.json "counters"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["organ_id"], name: "index_space_desks_on_organ_id"
    t.index ["room_id"], name: "index_space_desks_on_room_id"
  end

  create_table "space_grids", force: :cascade do |t|
    t.integer "room_id"
    t.string "name"
    t.string "code"
    t.integer "width"
    t.integer "height"
    t.integer "length"
    t.integer "floor"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["room_id"], name: "index_space_grids_on_room_id"
  end

  create_table "space_rooms", force: :cascade do |t|
    t.integer "station_id"
    t.integer "building_id"
    t.integer "organ_id"
    t.string "name"
    t.string "code"
    t.integer "floor"
    t.integer "grids_count"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["building_id"], name: "index_space_rooms_on_building_id"
    t.index ["organ_id"], name: "index_space_rooms_on_organ_id"
    t.index ["station_id"], name: "index_space_rooms_on_station_id"
  end

  create_table "space_stations", force: :cascade do |t|
    t.integer "organ_id"
    t.integer "area_id"
    t.string "poiname"
    t.string "poiaddress"
    t.string "cityname"
    t.decimal "lat"
    t.decimal "lng"
    t.string "coordinate"
    t.string "name"
    t.string "code"
    t.string "detail"
    t.integer "buildings_count"
    t.integer "rooms_count"
    t.json "area_ancestors"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["area_id"], name: "index_space_stations_on_area_id"
    t.index ["organ_id"], name: "index_space_stations_on_organ_id"
  end

  create_table "statis_counter_days", force: :cascade do |t|
    t.string "config_type"
    t.integer "config_id"
    t.integer "count"
    t.json "values"
    t.string "version"
    t.integer "year"
    t.integer "month"
    t.integer "day"
    t.date "date"
    t.string "year_month"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["config_type", "config_id"], name: "index_statis_counter_days_on_config"
  end

  create_table "statis_counter_months", force: :cascade do |t|
    t.string "config_type"
    t.integer "config_id"
    t.integer "count"
    t.json "values"
    t.string "version"
    t.integer "year"
    t.integer "month"
    t.string "year_month"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["config_type", "config_id"], name: "index_statis_counter_months_on_config"
  end

  create_table "statis_counter_years", force: :cascade do |t|
    t.string "config_type"
    t.integer "config_id"
    t.integer "count"
    t.json "values"
    t.string "version"
    t.integer "year"
    t.date "begin_on"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["config_type", "config_id"], name: "index_statis_counter_years_on_config"
  end

  create_table "sync_apps", force: :cascade do |t|
    t.integer "organ_id"
    t.string "type"
    t.string "name"
    t.string "appid"
    t.string "secret"
    t.string "access_token"
    t.datetime "access_token_expires_at"
    t.string "refresh_token"
    t.datetime "refresh_token_expires_at"
    t.string "base_url"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["organ_id"], name: "index_sync_apps_on_organ_id"
  end

  create_table "sync_audits", force: :cascade do |t|
    t.string "synchro_type"
    t.integer "synchro_id"
    t.string "operator_type"
    t.integer "operator_id"
    t.integer "destined_id"
    t.json "synchro_params"
    t.json "audited_changes"
    t.string "operation"
    t.string "note"
    t.string "state"
    t.datetime "apply_at"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["destined_id"], name: "index_sync_audits_on_destined_id"
    t.index ["operator_type", "operator_id"], name: "index_sync_audits_on_operator"
    t.index ["synchro_type", "synchro_id"], name: "index_sync_audits_on_synchro"
  end

  create_table "sync_form_hierarchies", id: false, force: :cascade do |t|
    t.integer "ancestor_id", null: false
    t.integer "descendant_id", null: false
    t.integer "generations", null: false
    t.datetime "created_at"
    t.datetime "updated_at"
    t.index ["ancestor_id", "descendant_id", "generations"], name: "sync/form_anc_desc_idx", unique: true
    t.index ["ancestor_id"], name: "index_sync_form_hierarchies_on_ancestor_id"
    t.index ["descendant_id"], name: "index_sync_form_hierarchies_on_descendant_id"
  end

  create_table "sync_forms", force: :cascade do |t|
    t.integer "parent_id"
    t.integer "organ_id"
    t.integer "record_id"
    t.integer "meta_column_id"
    t.json "parent_ancestors"
    t.string "name"
    t.string "column_name"
    t.string "record_name"
    t.string "external_column_name"
    t.string "external_record_name"
    t.boolean "display"
    t.boolean "primary"
    t.boolean "modeling"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["meta_column_id"], name: "index_sync_forms_on_meta_column_id"
    t.index ["organ_id"], name: "index_sync_forms_on_organ_id"
    t.index ["parent_id"], name: "index_sync_forms_on_parent_id"
    t.index ["record_id"], name: "index_sync_forms_on_record_id"
  end

  create_table "sync_items", force: :cascade do |t|
    t.integer "organ_id"
    t.integer "record_id"
    t.string "identifier"
    t.json "values"
    t.integer "logs_count"
    t.string "source"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["organ_id"], name: "index_sync_items_on_organ_id"
    t.index ["record_id"], name: "index_sync_items_on_record_id"
  end

  create_table "sync_logs", force: :cascade do |t|
    t.integer "item_id"
    t.string "related_type"
    t.integer "related_id"
    t.string "exception"
    t.json "exception_backtrace"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["item_id"], name: "index_sync_logs_on_item_id"
    t.index ["related_type", "related_id"], name: "index_sync_logs_on_related"
  end

  create_table "sync_records", force: :cascade do |t|
    t.integer "organ_id"
    t.integer "app_id"
    t.string "name"
    t.string "key"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["app_id"], name: "index_sync_records_on_app_id"
    t.index ["organ_id"], name: "index_sync_records_on_organ_id"
  end

  create_table "trade_addition_charges", force: :cascade do |t|
    t.integer "addition_id"
    t.decimal "min"
    t.decimal "max"
    t.decimal "filter_min"
    t.decimal "filter_max"
    t.boolean "contain_min"
    t.boolean "contain_max"
    t.decimal "parameter"
    t.json "wallet_price"
    t.decimal "base_price"
    t.json "wallet_base_price"
    t.json "extra"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["addition_id"], name: "index_trade_addition_charges_on_addition_id"
  end

  create_table "trade_additions", force: :cascade do |t|
    t.integer "organ_id"
    t.string "deal_type"
    t.integer "deal_id"
    t.string "name"
    t.string "short_name"
    t.string "code"
    t.string "unit_code"
    t.string "description"
    t.string "metering"
    t.boolean "editable"
    t.boolean "verified"
    t.json "extra"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["deal_type", "deal_id"], name: "index_trade_additions_on_deal"
    t.index ["organ_id"], name: "index_trade_additions_on_organ_id"
  end

  create_table "trade_advances", force: :cascade do |t|
    t.integer "organ_id"
    t.integer "wallet_template_id"
    t.integer "card_template_id"
    t.string "name"
    t.decimal "price"
    t.decimal "advance_price"
    t.json "card_price"
    t.json "wallet_price"
    t.json "extra"
    t.string "unit"
    t.decimal "quantity"
    t.decimal "unified_quantity"
    t.decimal "invest_ratio"
    t.string "good_type"
    t.decimal "step"
    t.decimal "amount"
    t.string "apple_product_id"
    t.boolean "open"
    t.boolean "lawful"
    t.boolean "enabled"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["card_template_id"], name: "index_trade_advances_on_card_template_id"
    t.index ["organ_id"], name: "index_trade_advances_on_organ_id"
    t.index ["wallet_template_id"], name: "index_trade_advances_on_wallet_template_id"
  end

  create_table "trade_card_prepayments", force: :cascade do |t|
    t.integer "organ_id"
    t.integer "user_id"
    t.integer "member_id"
    t.integer "member_organ_id"
    t.integer "card_template_id"
    t.string "token"
    t.integer "days"
    t.integer "months"
    t.integer "years"
    t.datetime "expire_at"
    t.datetime "used_at"
    t.boolean "activated"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["card_template_id"], name: "index_trade_card_prepayments_on_card_template_id"
    t.index ["member_id"], name: "index_trade_card_prepayments_on_member_id"
    t.index ["member_organ_id"], name: "index_trade_card_prepayments_on_member_organ_id"
    t.index ["organ_id"], name: "index_trade_card_prepayments_on_organ_id"
    t.index ["user_id"], name: "index_trade_card_prepayments_on_user_id"
  end

  create_table "trade_card_purchases", force: :cascade do |t|
    t.integer "card_id"
    t.integer "purchase_id"
    t.integer "item_id"
    t.integer "card_prepayment_id"
    t.decimal "price"
    t.integer "days"
    t.integer "months"
    t.integer "years"
    t.string "note"
    t.datetime "last_expire_at"
    t.string "kind"
    t.string "state"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["card_id"], name: "index_trade_card_purchases_on_card_id"
    t.index ["card_prepayment_id"], name: "index_trade_card_purchases_on_card_prepayment_id"
    t.index ["item_id"], name: "index_trade_card_purchases_on_item_id"
    t.index ["purchase_id"], name: "index_trade_card_purchases_on_purchase_id"
  end

  create_table "trade_card_templates", force: :cascade do |t|
    t.integer "organ_id"
    t.integer "promote_id"
    t.integer "parent_id"
    t.string "name"
    t.string "description"
    t.string "text_color"
    t.integer "cards_count"
    t.string "code"
    t.integer "grade"
    t.boolean "enabled"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["organ_id"], name: "index_trade_card_templates_on_organ_id"
    t.index ["parent_id"], name: "index_trade_card_templates_on_parent_id"
    t.index ["promote_id"], name: "index_trade_card_templates_on_promote_id"
  end

  create_table "trade_cards", force: :cascade do |t|
    t.integer "organ_id"
    t.integer "user_id"
    t.integer "member_id"
    t.integer "member_organ_id"
    t.integer "card_template_id"
    t.integer "agency_id"
    t.integer "client_id"
    t.integer "contact_id"
    t.integer "agent_id"
    t.string "card_uuid"
    t.datetime "effect_at"
    t.datetime "expire_at"
    t.boolean "temporary"
    t.integer "lock_version"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["agency_id"], name: "index_trade_cards_on_agency_id"
    t.index ["agent_id"], name: "index_trade_cards_on_agent_id"
    t.index ["card_template_id"], name: "index_trade_cards_on_card_template_id"
    t.index ["client_id"], name: "index_trade_cards_on_client_id"
    t.index ["contact_id"], name: "index_trade_cards_on_contact_id"
    t.index ["member_id"], name: "index_trade_cards_on_member_id"
    t.index ["member_organ_id"], name: "index_trade_cards_on_member_organ_id"
    t.index ["organ_id"], name: "index_trade_cards_on_organ_id"
    t.index ["user_id"], name: "index_trade_cards_on_user_id"
  end

  create_table "trade_cart_promotes", force: :cascade do |t|
    t.integer "organ_id"
    t.integer "cart_id"
    t.integer "order_id"
    t.integer "promote_id"
    t.integer "promote_charge_id"
    t.string "promote_name"
    t.integer "sequence"
    t.decimal "value"
    t.decimal "original_amount"
    t.decimal "based_amount"
    t.decimal "computed_amount"
    t.json "unit_prices"
    t.decimal "amount"
    t.string "note"
    t.boolean "edited"
    t.string "status"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["cart_id"], name: "index_trade_cart_promotes_on_cart_id"
    t.index ["order_id"], name: "index_trade_cart_promotes_on_order_id"
    t.index ["organ_id"], name: "index_trade_cart_promotes_on_organ_id"
    t.index ["promote_charge_id"], name: "index_trade_cart_promotes_on_promote_charge_id"
    t.index ["promote_id"], name: "index_trade_cart_promotes_on_promote_id"
  end

  create_table "trade_carts", force: :cascade do |t|
    t.integer "organ_id"
    t.integer "user_id"
    t.integer "member_id"
    t.integer "member_organ_id"
    t.integer "address_id"
    t.integer "payment_strategy_id"
    t.integer "client_id"
    t.integer "contact_id"
    t.integer "agent_id"
    t.integer "desk_id"
    t.integer "station_id"
    t.decimal "item_amount"
    t.decimal "overall_additional_amount"
    t.decimal "overall_reduced_amount"
    t.decimal "original_amount"
    t.decimal "amount"
    t.decimal "advance_amount"
    t.json "extra"
    t.integer "lock_version"
    t.string "good_type"
    t.decimal "retail_price"
    t.decimal "discount_price"
    t.decimal "bulk_price"
    t.decimal "total_quantity"
    t.integer "deposit_ratio"
    t.boolean "auto"
    t.boolean "fresh"
    t.boolean "purchasable"
    t.integer "items_count"
    t.string "scope"
    t.string "aim"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["address_id"], name: "index_trade_carts_on_address_id"
    t.index ["agent_id"], name: "index_trade_carts_on_agent_id"
    t.index ["client_id"], name: "index_trade_carts_on_client_id"
    t.index ["contact_id"], name: "index_trade_carts_on_contact_id"
    t.index ["desk_id"], name: "index_trade_carts_on_desk_id"
    t.index ["member_id"], name: "index_trade_carts_on_member_id"
    t.index ["member_organ_id"], name: "index_trade_carts_on_member_organ_id"
    t.index ["organ_id"], name: "index_trade_carts_on_organ_id"
    t.index ["payment_strategy_id"], name: "index_trade_carts_on_payment_strategy_id"
    t.index ["station_id"], name: "index_trade_carts_on_station_id"
    t.index ["user_id"], name: "index_trade_carts_on_user_id"
  end

  create_table "trade_deliveries", force: :cascade do |t|
    t.integer "user_id"
    t.integer "member_id"
    t.integer "member_organ_id"
    t.integer "organ_id"
    t.integer "scene_id"
    t.integer "order_id"
    t.integer "client_id"
    t.integer "contact_id"
    t.integer "agent_id"
    t.boolean "fetch_oneself"
    t.datetime "fetch_start_at"
    t.datetime "fetch_finish_at"
    t.date "produce_on"
    t.string "state"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["agent_id"], name: "index_trade_deliveries_on_agent_id"
    t.index ["client_id"], name: "index_trade_deliveries_on_client_id"
    t.index ["contact_id"], name: "index_trade_deliveries_on_contact_id"
    t.index ["member_id"], name: "index_trade_deliveries_on_member_id"
    t.index ["member_organ_id"], name: "index_trade_deliveries_on_member_organ_id"
    t.index ["order_id"], name: "index_trade_deliveries_on_order_id"
    t.index ["organ_id"], name: "index_trade_deliveries_on_organ_id"
    t.index ["scene_id"], name: "index_trade_deliveries_on_scene_id"
    t.index ["user_id"], name: "index_trade_deliveries_on_user_id"
  end

  create_table "trade_exchange_rates", force: :cascade do |t|
    t.string "from"
    t.string "to"
    t.decimal "rate"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "trade_holds", force: :cascade do |t|
    t.integer "user_id"
    t.integer "member_id"
    t.integer "member_organ_id"
    t.integer "item_id"
    t.string "rentable_type"
    t.integer "rentable_id"
    t.decimal "number"
    t.date "produce_on"
    t.datetime "rent_start_at"
    t.datetime "rent_finish_at"
    t.datetime "rent_present_finish_at"
    t.datetime "rent_estimate_finish_at"
    t.integer "rent_duration"
    t.integer "rent_estimate_duration"
    t.decimal "amount"
    t.json "wallet_amount"
    t.decimal "estimate_amount"
    t.json "estimate_wallet_amount"
    t.decimal "invest_amount"
    t.json "extra"
    t.string "job_id"
    t.string "status"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["item_id"], name: "index_trade_holds_on_item_id"
    t.index ["member_id"], name: "index_trade_holds_on_member_id"
    t.index ["member_organ_id"], name: "index_trade_holds_on_member_organ_id"
    t.index ["rentable_type", "rentable_id"], name: "index_trade_holds_on_rentable"
    t.index ["user_id"], name: "index_trade_holds_on_user_id"
  end

  create_table "trade_item_counter_caches", force: :cascade do |t|
    t.integer "organ_id"
    t.date "begin_on"
    t.date "end_on"
    t.string "note"
    t.integer "count"
    t.json "values"
    t.date "today"
    t.string "today_begin_id"
    t.integer "version"
    t.integer "counter_years_count"
    t.integer "counter_months_count"
    t.integer "counter_days_count"
    t.string "status"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["organ_id"], name: "index_trade_item_counter_caches_on_organ_id"
  end

  create_table "trade_item_promotes", force: :cascade do |t|
    t.integer "item_id"
    t.integer "promote_good_id"
    t.integer "promote_id"
    t.integer "promote_charge_id"
    t.string "promote_name"
    t.decimal "value"
    t.decimal "amount"
    t.decimal "original_amount"
    t.decimal "unit_price"
    t.string "status"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["item_id"], name: "index_trade_item_promotes_on_item_id"
    t.index ["promote_charge_id"], name: "index_trade_item_promotes_on_promote_charge_id"
    t.index ["promote_good_id"], name: "index_trade_item_promotes_on_promote_good_id"
    t.index ["promote_id"], name: "index_trade_item_promotes_on_promote_id"
  end

  create_table "trade_items", force: :cascade do |t|
    t.integer "organ_id"
    t.integer "user_id"
    t.integer "member_id"
    t.integer "member_organ_id"
    t.integer "address_id"
    t.integer "operator_id"
    t.integer "from_station_id"
    t.integer "from_address_id"
    t.integer "provide_id"
    t.string "good_type"
    t.integer "good_id"
    t.integer "current_cart_id"
    t.integer "order_id"
    t.integer "source_id"
    t.integer "unit_id"
    t.integer "scene_id"
    t.string "purchase_type"
    t.integer "purchase_id"
    t.integer "desk_id"
    t.integer "station_id"
    t.integer "client_id"
    t.integer "contact_id"
    t.integer "agent_id"
    t.string "uuid"
    t.integer "collect_id"
    t.string "good_name"
    t.decimal "number"
    t.decimal "done_number"
    t.virtual "rest_number", type: :decimal, as: "number - done_number", stored: true
    t.integer "weight"
    t.integer "volume"
    t.string "vip_code"
    t.decimal "single_price"
    t.decimal "additional_amount"
    t.decimal "reduced_amount"
    t.decimal "amount"
    t.json "wallet_amount"
    t.decimal "advance_amount"
    t.datetime "expire_at"
    t.string "note"
    t.json "extra"
    t.json "purchase_res"
    t.integer "holds_count"
    t.integer "purchase_items_count"
    t.string "scope"
    t.string "status"
    t.string "delivery_status"
    t.string "dispatch"
    t.string "aim"
    t.string "job_id"
    t.date "produce_on"
    t.string "purchase_status"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["address_id"], name: "index_trade_items_on_address_id"
    t.index ["agent_id"], name: "index_trade_items_on_agent_id"
    t.index ["client_id"], name: "index_trade_items_on_client_id"
    t.index ["contact_id"], name: "index_trade_items_on_contact_id"
    t.index ["current_cart_id"], name: "index_trade_items_on_current_cart_id"
    t.index ["desk_id"], name: "index_trade_items_on_desk_id"
    t.index ["from_address_id"], name: "index_trade_items_on_from_address_id"
    t.index ["from_station_id"], name: "index_trade_items_on_from_station_id"
    t.index ["good_type", "good_id"], name: "index_trade_items_on_good"
    t.index ["member_id"], name: "index_trade_items_on_member_id"
    t.index ["member_organ_id"], name: "index_trade_items_on_member_organ_id"
    t.index ["operator_id"], name: "index_trade_items_on_operator_id"
    t.index ["order_id"], name: "index_trade_items_on_order_id"
    t.index ["organ_id"], name: "index_trade_items_on_organ_id"
    t.index ["provide_id"], name: "index_trade_items_on_provide_id"
    t.index ["purchase_type", "purchase_id"], name: "index_trade_items_on_purchase"
    t.index ["scene_id"], name: "index_trade_items_on_scene_id"
    t.index ["source_id"], name: "index_trade_items_on_source_id"
    t.index ["station_id"], name: "index_trade_items_on_station_id"
    t.index ["unit_id"], name: "index_trade_items_on_unit_id"
    t.index ["user_id"], name: "index_trade_items_on_user_id"
  end

  create_table "trade_order_counter_caches", force: :cascade do |t|
    t.integer "organ_id"
    t.date "begin_on"
    t.date "end_on"
    t.string "note"
    t.integer "count"
    t.json "values"
    t.date "today"
    t.string "today_begin_id"
    t.integer "version"
    t.integer "counter_years_count"
    t.integer "counter_months_count"
    t.integer "counter_days_count"
    t.json "state"
    t.string "payment_status"
    t.integer "agent_id"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["organ_id"], name: "index_trade_order_counter_caches_on_organ_id"
  end

  create_table "trade_orders", force: :cascade do |t|
    t.integer "organ_id"
    t.integer "user_id"
    t.integer "member_id"
    t.integer "member_organ_id"
    t.integer "address_id"
    t.integer "operator_id"
    t.integer "from_user_id"
    t.integer "from_member_id"
    t.integer "from_member_organ_id"
    t.integer "from_address_id"
    t.integer "from_station_id"
    t.integer "produce_plan_id"
    t.integer "provide_id"
    t.integer "current_cart_id"
    t.integer "payment_strategy_id"
    t.integer "client_id"
    t.integer "contact_id"
    t.integer "agent_id"
    t.integer "desk_id"
    t.integer "station_id"
    t.decimal "item_amount"
    t.decimal "overall_additional_amount"
    t.decimal "overall_reduced_amount"
    t.decimal "original_amount"
    t.decimal "amount"
    t.decimal "advance_amount"
    t.json "extra"
    t.integer "lock_version"
    t.string "uuid"
    t.string "note"
    t.datetime "expire_at"
    t.integer "serial_number"
    t.string "currency"
    t.integer "deposit_ratio"
    t.integer "items_count"
    t.integer "payment_orders_count"
    t.datetime "pay_deadline_at"
    t.boolean "pay_auto"
    t.decimal "adjust_amount"
    t.decimal "received_amount"
    t.decimal "refunded_amount"
    t.decimal "unreceived_amount"
    t.decimal "payable_amount"
    t.decimal "verifying_amount"
    t.datetime "paid_at"
    t.datetime "created_at"
    t.string "aim"
    t.string "generate_mode"
    t.string "state"
    t.string "payment_status"
    t.json "print_info"
    t.index ["address_id"], name: "index_trade_orders_on_address_id"
    t.index ["agent_id"], name: "index_trade_orders_on_agent_id"
    t.index ["client_id"], name: "index_trade_orders_on_client_id"
    t.index ["contact_id"], name: "index_trade_orders_on_contact_id"
    t.index ["current_cart_id"], name: "index_trade_orders_on_current_cart_id"
    t.index ["desk_id"], name: "index_trade_orders_on_desk_id"
    t.index ["from_address_id"], name: "index_trade_orders_on_from_address_id"
    t.index ["from_member_id"], name: "index_trade_orders_on_from_member_id"
    t.index ["from_member_organ_id"], name: "index_trade_orders_on_from_member_organ_id"
    t.index ["from_station_id"], name: "index_trade_orders_on_from_station_id"
    t.index ["from_user_id"], name: "index_trade_orders_on_from_user_id"
    t.index ["member_id"], name: "index_trade_orders_on_member_id"
    t.index ["member_organ_id"], name: "index_trade_orders_on_member_organ_id"
    t.index ["operator_id"], name: "index_trade_orders_on_operator_id"
    t.index ["organ_id"], name: "index_trade_orders_on_organ_id"
    t.index ["payment_strategy_id"], name: "index_trade_orders_on_payment_strategy_id"
    t.index ["produce_plan_id"], name: "index_trade_orders_on_produce_plan_id"
    t.index ["provide_id"], name: "index_trade_orders_on_provide_id"
    t.index ["station_id"], name: "index_trade_orders_on_station_id"
    t.index ["user_id"], name: "index_trade_orders_on_user_id"
  end

  create_table "trade_payment_counter_caches", force: :cascade do |t|
    t.integer "organ_id"
    t.date "begin_on"
    t.date "end_on"
    t.string "note"
    t.integer "count"
    t.json "values"
    t.date "today"
    t.string "today_begin_id"
    t.integer "version"
    t.integer "counter_years_count"
    t.integer "counter_months_count"
    t.integer "counter_days_count"
    t.string "state"
    t.string "pay_state"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["organ_id"], name: "index_trade_payment_counter_caches_on_organ_id"
  end

  create_table "trade_payment_methods", force: :cascade do |t|
    t.integer "creator_id"
    t.string "type"
    t.string "account_name"
    t.string "account_num"
    t.string "bank"
    t.boolean "verified"
    t.boolean "myself"
    t.json "extra"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["creator_id"], name: "index_trade_payment_methods_on_creator_id"
  end

  create_table "trade_payment_orders", force: :cascade do |t|
    t.integer "order_id"
    t.integer "payment_id"
    t.integer "wallet_id"
    t.decimal "payment_amount"
    t.decimal "order_amount"
    t.string "batch_no"
    t.string "kind"
    t.string "state"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["order_id"], name: "index_trade_payment_orders_on_order_id"
    t.index ["payment_id"], name: "index_trade_payment_orders_on_payment_id"
    t.index ["wallet_id"], name: "index_trade_payment_orders_on_wallet_id"
  end

  create_table "trade_payment_references", force: :cascade do |t|
    t.integer "organ_id"
    t.integer "user_id"
    t.integer "member_id"
    t.integer "member_organ_id"
    t.integer "payment_method_id"
    t.string "state"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["member_id"], name: "index_trade_payment_references_on_member_id"
    t.index ["member_organ_id"], name: "index_trade_payment_references_on_member_organ_id"
    t.index ["organ_id"], name: "index_trade_payment_references_on_organ_id"
    t.index ["payment_method_id"], name: "index_trade_payment_references_on_payment_method_id"
    t.index ["user_id"], name: "index_trade_payment_references_on_user_id"
  end

  create_table "trade_payment_strategies", force: :cascade do |t|
    t.integer "organ_id"
    t.string "name"
    t.integer "period"
    t.boolean "from_pay"
    t.string "strategy"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["organ_id"], name: "index_trade_payment_strategies_on_organ_id"
  end

  create_table "trade_payments", force: :cascade do |t|
    t.integer "organ_id"
    t.integer "user_id"
    t.string "operator_type"
    t.integer "operator_id"
    t.integer "payment_method_id"
    t.integer "wallet_id"
    t.string "appid"
    t.integer "payment_id"
    t.string "type"
    t.string "payment_uuid"
    t.string "pay_status"
    t.string "currency"
    t.decimal "total_amount"
    t.decimal "orders_amount"
    t.decimal "checked_amount"
    t.decimal "adjust_amount"
    t.decimal "fee_amount"
    t.decimal "refunded_amount"
    t.decimal "income_amount"
    t.string "notify_type"
    t.datetime "notified_at"
    t.string "seller_identifier"
    t.string "buyer_identifier"
    t.string "buyer_name"
    t.string "buyer_bank"
    t.string "comment"
    t.boolean "verified"
    t.integer "lock_version"
    t.json "extra"
    t.json "extra_params"
    t.integer "payment_orders_count"
    t.integer "refunds_count"
    t.string "state"
    t.string "pay_state"
    t.json "print_info"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["operator_type", "operator_id"], name: "index_trade_payments_on_operator"
    t.index ["organ_id"], name: "index_trade_payments_on_organ_id"
    t.index ["payment_method_id"], name: "index_trade_payments_on_payment_method_id"
    t.index ["user_id"], name: "index_trade_payments_on_user_id"
    t.index ["wallet_id"], name: "index_trade_payments_on_wallet_id"
  end

  create_table "trade_payouts", force: :cascade do |t|
    t.integer "wallet_id"
    t.integer "operator_id"
    t.string "payable_type"
    t.integer "payable_id"
    t.string "payout_uuid"
    t.string "type"
    t.decimal "requested_amount"
    t.decimal "actual_amount"
    t.datetime "paid_at"
    t.boolean "advance"
    t.string "account_bank"
    t.string "account_name"
    t.string "account_num"
    t.string "state"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["operator_id"], name: "index_trade_payouts_on_operator_id"
    t.index ["payable_type", "payable_id"], name: "index_trade_payouts_on_payable"
    t.index ["wallet_id"], name: "index_trade_payouts_on_wallet_id"
  end

  create_table "trade_privileges", force: :cascade do |t|
    t.integer "card_template_id"
    t.integer "promote_id"
    t.string "name"
    t.integer "amount"
    t.decimal "price"
    t.string "code"
    t.integer "position"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["card_template_id"], name: "index_trade_privileges_on_card_template_id"
    t.index ["promote_id"], name: "index_trade_privileges_on_promote_id"
  end

  create_table "trade_promote_charges", force: :cascade do |t|
    t.integer "promote_id"
    t.decimal "min"
    t.decimal "max"
    t.decimal "filter_min"
    t.decimal "filter_max"
    t.boolean "contain_min"
    t.boolean "contain_max"
    t.decimal "parameter"
    t.json "wallet_price"
    t.decimal "base_price"
    t.json "wallet_base_price"
    t.json "extra"
    t.string "type"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["promote_id"], name: "index_trade_promote_charges_on_promote_id"
  end

  create_table "trade_promote_extras", force: :cascade do |t|
    t.integer "promote_id"
    t.string "extra_name"
    t.string "column_name"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["promote_id"], name: "index_trade_promote_extras_on_promote_id"
  end

  create_table "trade_promote_goods", force: :cascade do |t|
    t.integer "organ_id"
    t.integer "user_id"
    t.integer "member_id"
    t.integer "member_organ_id"
    t.integer "card_template_id"
    t.integer "card_id"
    t.integer "promote_id"
    t.integer "taxon_id"
    t.integer "part_id"
    t.string "good_type"
    t.integer "good_id"
    t.integer "client_id"
    t.integer "contact_id"
    t.integer "agent_id"
    t.string "status"
    t.datetime "effect_at"
    t.datetime "expire_at"
    t.integer "item_promotes_count"
    t.string "identity"
    t.integer "use_limit"
    t.virtual "over_limit", type: :boolean, as: "item_promotes_count >= use_limit", stored: true
    t.integer "blacklists_count"
    t.string "aim"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["agent_id"], name: "index_trade_promote_goods_on_agent_id"
    t.index ["card_id"], name: "index_trade_promote_goods_on_card_id"
    t.index ["card_template_id"], name: "index_trade_promote_goods_on_card_template_id"
    t.index ["client_id"], name: "index_trade_promote_goods_on_client_id"
    t.index ["contact_id"], name: "index_trade_promote_goods_on_contact_id"
    t.index ["good_type", "good_id"], name: "index_trade_promote_goods_on_good"
    t.index ["member_id"], name: "index_trade_promote_goods_on_member_id"
    t.index ["member_organ_id"], name: "index_trade_promote_goods_on_member_organ_id"
    t.index ["organ_id"], name: "index_trade_promote_goods_on_organ_id"
    t.index ["part_id"], name: "index_trade_promote_goods_on_part_id"
    t.index ["promote_id"], name: "index_trade_promote_goods_on_promote_id"
    t.index ["taxon_id"], name: "index_trade_promote_goods_on_taxon_id"
    t.index ["user_id"], name: "index_trade_promote_goods_on_user_id"
  end

  create_table "trade_promotes", force: :cascade do |t|
    t.integer "organ_id"
    t.string "deal_type"
    t.integer "deal_id"
    t.string "name"
    t.string "short_name"
    t.string "code"
    t.string "unit_code"
    t.string "description"
    t.string "metering"
    t.boolean "editable"
    t.json "extra"
    t.integer "sequence"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["deal_type", "deal_id"], name: "index_trade_promotes_on_deal"
    t.index ["organ_id"], name: "index_trade_promotes_on_organ_id"
  end

  create_table "trade_purchases", force: :cascade do |t|
    t.integer "card_template_id"
    t.string "name"
    t.decimal "price"
    t.decimal "advance_price"
    t.json "card_price"
    t.json "wallet_price"
    t.json "extra"
    t.string "unit"
    t.decimal "quantity"
    t.decimal "unified_quantity"
    t.decimal "invest_ratio"
    t.string "good_type"
    t.decimal "step"
    t.string "title"
    t.string "note"
    t.integer "years"
    t.integer "months"
    t.integer "days"
    t.boolean "default"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["card_template_id"], name: "index_trade_purchases_on_card_template_id"
  end

  create_table "trade_refund_orders", force: :cascade do |t|
    t.integer "order_id"
    t.integer "payment_id"
    t.integer "refund_id"
    t.decimal "payment_amount"
    t.decimal "order_amount"
    t.string "state"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["order_id"], name: "index_trade_refund_orders_on_order_id"
    t.index ["payment_id"], name: "index_trade_refund_orders_on_payment_id"
    t.index ["refund_id"], name: "index_trade_refund_orders_on_refund_id"
  end

  create_table "trade_refunds", force: :cascade do |t|
    t.integer "operator_id"
    t.integer "payment_id"
    t.integer "wallet_id"
    t.string "type"
    t.string "currency"
    t.decimal "total_amount"
    t.string "buyer_identifier"
    t.string "comment"
    t.datetime "refunded_at"
    t.string "reason"
    t.string "refund_uuid"
    t.json "response"
    t.string "state"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["operator_id"], name: "index_trade_refunds_on_operator_id"
    t.index ["payment_id"], name: "index_trade_refunds_on_payment_id"
    t.index ["wallet_id"], name: "index_trade_refunds_on_wallet_id"
  end

  create_table "trade_rent_charges", force: :cascade do |t|
    t.string "rentable_type"
    t.integer "rentable_id"
    t.integer "min"
    t.integer "max"
    t.integer "filter_min"
    t.integer "filter_max"
    t.boolean "contain_min"
    t.boolean "contain_max"
    t.decimal "parameter"
    t.json "wallet_price"
    t.decimal "base_price"
    t.json "wallet_base_price"
    t.json "extra"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["rentable_type", "rentable_id"], name: "index_trade_rent_charges_on_rentable"
  end

  create_table "trade_units", force: :cascade do |t|
    t.boolean "default"
    t.decimal "rate"
    t.string "name"
    t.string "code"
    t.string "metering"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "trade_wallet_advances", force: :cascade do |t|
    t.integer "wallet_id"
    t.integer "advance_id"
    t.integer "item_id"
    t.integer "wallet_prepayment_id"
    t.decimal "price"
    t.decimal "amount"
    t.decimal "used_amount"
    t.decimal "remaining_amount"
    t.string "note"
    t.datetime "expire_at"
    t.string "kind"
    t.string "state"
    t.decimal "total"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["advance_id"], name: "index_trade_wallet_advances_on_advance_id"
    t.index ["item_id"], name: "index_trade_wallet_advances_on_item_id"
    t.index ["wallet_id"], name: "index_trade_wallet_advances_on_wallet_id"
    t.index ["wallet_prepayment_id"], name: "index_trade_wallet_advances_on_wallet_prepayment_id"
  end

  create_table "trade_wallet_frozens", force: :cascade do |t|
    t.integer "operator_id"
    t.integer "wallet_id"
    t.integer "wallet_advance_id"
    t.integer "item_id"
    t.decimal "amount"
    t.string "note"
    t.string "state"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["item_id"], name: "index_trade_wallet_frozens_on_item_id"
    t.index ["operator_id"], name: "index_trade_wallet_frozens_on_operator_id"
    t.index ["wallet_advance_id"], name: "index_trade_wallet_frozens_on_wallet_advance_id"
    t.index ["wallet_id"], name: "index_trade_wallet_frozens_on_wallet_id"
  end

  create_table "trade_wallet_goods", force: :cascade do |t|
    t.integer "wallet_template_id"
    t.string "wallet_code"
    t.string "good_type"
    t.decimal "ratio"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["wallet_template_id"], name: "index_trade_wallet_goods_on_wallet_template_id"
  end

  create_table "trade_wallet_logs", force: :cascade do |t|
    t.integer "operator_id"
    t.integer "wallet_id"
    t.integer "wallet_advance_id"
    t.integer "wallet_payment_id"
    t.string "source_type"
    t.integer "source_id"
    t.string "title"
    t.string "tag_str"
    t.decimal "amount"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["operator_id"], name: "index_trade_wallet_logs_on_operator_id"
    t.index ["source_type", "source_id"], name: "index_trade_wallet_logs_on_source"
    t.index ["wallet_advance_id"], name: "index_trade_wallet_logs_on_wallet_advance_id"
    t.index ["wallet_id"], name: "index_trade_wallet_logs_on_wallet_id"
    t.index ["wallet_payment_id"], name: "index_trade_wallet_logs_on_wallet_payment_id"
  end

  create_table "trade_wallet_prepayments", force: :cascade do |t|
    t.integer "wallet_template_id"
    t.string "token"
    t.string "secret"
    t.decimal "amount"
    t.datetime "expire_at"
    t.datetime "used_at"
    t.boolean "lawful"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["wallet_template_id"], name: "index_trade_wallet_prepayments_on_wallet_template_id"
  end

  create_table "trade_wallet_sells", force: :cascade do |t|
    t.integer "operator_id"
    t.integer "wallet_id"
    t.integer "item_id"
    t.string "selled_type"
    t.integer "selled_id"
    t.decimal "amount"
    t.string "note"
    t.string "state"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["item_id"], name: "index_trade_wallet_sells_on_item_id"
    t.index ["operator_id"], name: "index_trade_wallet_sells_on_operator_id"
    t.index ["selled_type", "selled_id"], name: "index_trade_wallet_sells_on_selled"
    t.index ["wallet_id"], name: "index_trade_wallet_sells_on_wallet_id"
  end

  create_table "trade_wallet_templates", force: :cascade do |t|
    t.integer "organ_id"
    t.string "name"
    t.string "description"
    t.string "unit_name"
    t.string "rate"
    t.string "code"
    t.string "platform"
    t.boolean "enabled"
    t.boolean "hot"
    t.string "unit"
    t.integer "digit"
    t.decimal "limit"
    t.decimal "prepay_min"
    t.decimal "prepay_max"
    t.datetime "expire_min"
    t.datetime "expire_max"
    t.integer "wallets_count"
    t.integer "wallet_prepayments_count"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["organ_id"], name: "index_trade_wallet_templates_on_organ_id"
  end

  create_table "trade_wallets", force: :cascade do |t|
    t.integer "organ_id"
    t.integer "user_id"
    t.integer "member_id"
    t.integer "member_organ_id"
    t.integer "wallet_template_id"
    t.integer "client_id"
    t.integer "contact_id"
    t.integer "agent_id"
    t.decimal "withdrawable_amount"
    t.string "account_bank"
    t.string "account_name"
    t.string "account_number"
    t.string "type"
    t.string "name"
    t.string "code"
    t.decimal "amount"
    t.decimal "limit"
    t.decimal "adjust_amount"
    t.decimal "frozen_amount"
    t.decimal "payout_amount"
    t.decimal "payment_amount"
    t.decimal "refunded_amount"
    t.decimal "advances_amount"
    t.decimal "sells_amount"
    t.decimal "income_amount"
    t.decimal "expense_amount"
    t.boolean "enabled"
    t.integer "lock_version"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["agent_id"], name: "index_trade_wallets_on_agent_id"
    t.index ["client_id"], name: "index_trade_wallets_on_client_id"
    t.index ["contact_id"], name: "index_trade_wallets_on_contact_id"
    t.index ["member_id"], name: "index_trade_wallets_on_member_id"
    t.index ["member_organ_id"], name: "index_trade_wallets_on_member_organ_id"
    t.index ["organ_id"], name: "index_trade_wallets_on_organ_id"
    t.index ["user_id"], name: "index_trade_wallets_on_user_id"
    t.index ["wallet_template_id"], name: "index_trade_wallets_on_wallet_template_id"
  end

  create_table "ui_docs", force: :cascade do |t|
    t.string "markdown"
    t.string "title"
    t.string "html"
    t.string "path"
    t.string "controller_name"
    t.string "action_name"
    t.string "note"
    t.datetime "synced_at"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "wechat_apps", force: :cascade do |t|
    t.integer "organ_id"
    t.integer "platform_id"
    t.integer "platform_template_id"
    t.string "weapp_id"
    t.boolean "oauth_enable"
    t.string "confirm_name"
    t.string "confirm_content"
    t.string "webview_domain"
    t.string "webview_path"
    t.string "ticket"
    t.integer "auditid"
    t.json "version_info"
    t.json "webview_domain_registered"
    t.string "audit_status"
    t.string "access_token"
    t.datetime "access_token_expires_at"
    t.string "jsapi_ticket"
    t.datetime "jsapi_ticket_expires_at"
    t.string "encoding_aes_key"
    t.string "type"
    t.string "appid"
    t.string "platform_appid"
    t.string "refresh_token"
    t.json "func_infos"
    t.string "nick_name"
    t.string "head_img"
    t.string "user_name"
    t.string "principal_name"
    t.string "alias_name"
    t.string "qrcode_url"
    t.json "business_info"
    t.string "service_type"
    t.string "verify_type"
    t.json "extra"
    t.string "logo_media_id"
    t.boolean "enabled"
    t.boolean "global"
    t.string "secret"
    t.string "token"
    t.boolean "encrypt_mode"
    t.string "url_link"
    t.boolean "debug"
    t.string "open_appid"
    t.string "oauth_domain"
    t.string "service_url"
    t.string "service_corp"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["organ_id"], name: "index_wechat_apps_on_organ_id"
    t.index ["platform_id"], name: "index_wechat_apps_on_platform_id"
    t.index ["platform_template_id"], name: "index_wechat_apps_on_platform_template_id"
  end

  create_table "wechat_auths", force: :cascade do |t|
    t.integer "platform_id"
    t.integer "request_id"
    t.string "auth_code"
    t.datetime "auth_code_expires_at"
    t.boolean "testcase"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["platform_id"], name: "index_wechat_auths_on_platform_id"
    t.index ["request_id"], name: "index_wechat_auths_on_request_id"
  end

  create_table "wechat_categories", force: :cascade do |t|
    t.integer "parent_id"
    t.string "name"
    t.integer "level"
    t.string "scope"
    t.string "kind"
    t.json "extra"
    t.json "parent_ancestors"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["parent_id"], name: "index_wechat_categories_on_parent_id"
  end

  create_table "wechat_category_hierarchies", id: false, force: :cascade do |t|
    t.integer "ancestor_id", null: false
    t.integer "descendant_id", null: false
    t.integer "generations", null: false
    t.datetime "created_at"
    t.datetime "updated_at"
    t.index ["ancestor_id", "descendant_id", "generations"], name: "wechat/category_anc_desc_idx", unique: true
    t.index ["ancestor_id"], name: "index_wechat_category_hierarchies_on_ancestor_id"
    t.index ["descendant_id"], name: "index_wechat_category_hierarchies_on_descendant_id"
  end

  create_table "wechat_channels", force: :cascade do |t|
    t.string "feed_id"
    t.string "finder_user_name"
    t.string "feed_token"
    t.boolean "autoplay"
    t.boolean "looped"
    t.string "appid"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "wechat_contacts", force: :cascade do |t|
    t.string "corpid"
    t.string "userid"
    t.string "part_id"
    t.string "config_id"
    t.string "qr_code"
    t.string "remark"
    t.string "state"
    t.boolean "skip_verify"
    t.string "suite_id"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "wechat_corp_external_users", force: :cascade do |t|
    t.string "uid"
    t.string "unionid"
    t.string "external_userid"
    t.string "pending_id"
    t.string "corpid"
    t.string "subject_type"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "wechat_corp_users", force: :cascade do |t|
    t.integer "organ_id"
    t.string "corpid"
    t.string "suite_id"
    t.string "userid"
    t.string "device_id"
    t.string "user_ticket"
    t.datetime "ticket_expires_at"
    t.string "open_userid"
    t.string "open_id"
    t.string "identity"
    t.string "name"
    t.string "avatar_url"
    t.string "qr_code"
    t.json "department"
    t.integer "follows_count"
    t.string "gender"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["organ_id"], name: "index_wechat_corp_users_on_organ_id"
  end

  create_table "wechat_corps", force: :cascade do |t|
    t.integer "organ_id"
    t.string "access_token"
    t.datetime "access_token_expires_at"
    t.string "jsapi_ticket"
    t.datetime "jsapi_ticket_expires_at"
    t.string "type"
    t.string "name"
    t.string "corpid"
    t.string "open_corpid"
    t.string "agentid"
    t.string "corp_type"
    t.string "subject_type"
    t.datetime "verified_end_at"
    t.string "square_logo_url"
    t.integer "user_max"
    t.string "full_name"
    t.string "wxqrcode"
    t.string "industry"
    t.string "sub_industry"
    t.string "location"
    t.json "auth_corp_info"
    t.json "auth_user_info"
    t.json "register_code_info"
    t.json "agent"
    t.string "agent_ticket"
    t.datetime "agent_ticket_expires_at"
    t.string "permanent_code"
    t.string "suite_id"
    t.string "secret"
    t.string "token"
    t.string "encoding_aes_key"
    t.boolean "debug"
    t.boolean "inviting"
    t.string "user_name"
    t.string "domain"
    t.string "url_link"
    t.string "confirm_name"
    t.string "confirm_content"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["organ_id"], name: "index_wechat_corps_on_organ_id"
  end

  create_table "wechat_extractions", force: :cascade do |t|
    t.integer "request_id"
    t.integer "extractor_id"
    t.string "name"
    t.string "matched"
    t.integer "serial_number"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["extractor_id"], name: "index_wechat_extractions_on_extractor_id"
    t.index ["request_id"], name: "index_wechat_extractions_on_request_id"
  end

  create_table "wechat_extractors", force: :cascade do |t|
    t.integer "response_id"
    t.string "name"
    t.string "prefix"
    t.string "suffix"
    t.boolean "more"
    t.boolean "serial"
    t.integer "serial_start"
    t.time "start_at"
    t.time "finish_at"
    t.string "valid_response"
    t.string "invalid_response"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["response_id"], name: "index_wechat_extractors_on_response_id"
  end

  create_table "wechat_hooks", force: :cascade do |t|
    t.integer "response_id"
    t.string "hooked_type"
    t.integer "hooked_id"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["hooked_type", "hooked_id"], name: "index_wechat_hooks_on_hooked"
    t.index ["response_id"], name: "index_wechat_hooks_on_response_id"
  end

  create_table "wechat_medias", force: :cascade do |t|
    t.string "source_type"
    t.integer "source_id"
    t.integer "user_id"
    t.string "media_id"
    t.string "appid"
    t.string "attachment_name"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["source_type", "source_id"], name: "index_wechat_medias_on_source"
    t.index ["user_id"], name: "index_wechat_medias_on_user_id"
  end

  create_table "wechat_menu_apps", force: :cascade do |t|
    t.integer "scene_id"
    t.integer "tag_id"
    t.string "type"
    t.string "name"
    t.string "value"
    t.string "mp_appid"
    t.string "mp_pagepath"
    t.string "appid"
    t.integer "root_position"
    t.integer "menu_position"
    t.integer "position"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["scene_id"], name: "index_wechat_menu_apps_on_scene_id"
    t.index ["tag_id"], name: "index_wechat_menu_apps_on_tag_id"
  end

  create_table "wechat_menu_disables", force: :cascade do |t|
    t.integer "menu_id"
    t.string "appid"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["menu_id"], name: "index_wechat_menu_disables_on_menu_id"
  end

  create_table "wechat_menu_root_apps", force: :cascade do |t|
    t.string "name"
    t.string "appid"
    t.integer "position"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "wechat_menu_roots", force: :cascade do |t|
    t.string "name"
    t.integer "position"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "wechat_menus", force: :cascade do |t|
    t.string "type"
    t.string "name"
    t.string "value"
    t.string "mp_appid"
    t.string "mp_pagepath"
    t.integer "root_position"
    t.integer "position"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "wechat_messages", force: :cascade do |t|
    t.integer "platform_id"
    t.string "type"
    t.string "appid"
    t.string "open_id"
    t.string "msg_id"
    t.string "msg_type"
    t.string "content"
    t.string "encrypt_data"
    t.json "message_hash"
    t.string "info_type"
    t.string "msg_format"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["platform_id"], name: "index_wechat_messages_on_platform_id"
  end

  create_table "wechat_news_reply_items", force: :cascade do |t|
    t.integer "news_reply_id"
    t.string "title"
    t.string "description"
    t.string "url"
    t.string "raw_pic_url"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["news_reply_id"], name: "index_wechat_news_reply_items_on_news_reply_id"
  end

  create_table "wechat_notices", force: :cascade do |t|
    t.integer "notification_id"
    t.integer "template_id"
    t.integer "msg_request_id"
    t.string "link"
    t.string "msg_id"
    t.string "status"
    t.string "type"
    t.string "appid"
    t.string "open_id"
    t.json "result"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["msg_request_id"], name: "index_wechat_notices_on_msg_request_id"
    t.index ["notification_id"], name: "index_wechat_notices_on_notification_id"
    t.index ["template_id"], name: "index_wechat_notices_on_template_id"
  end

  create_table "wechat_partners", force: :cascade do |t|
    t.string "name"
    t.string "appid"
    t.string "mch_id"
    t.string "key"
    t.string "key_v3"
    t.string "serial_no"
    t.string "apiclient_cert"
    t.string "apiclient_key"
    t.datetime "platform_effective_at"
    t.datetime "platform_expire_at"
    t.string "platform_serial_no"
    t.json "encrypt_certificate"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "wechat_payee_apps", force: :cascade do |t|
    t.integer "organ_id"
    t.string "mch_id"
    t.string "appid"
    t.boolean "enabled"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["organ_id"], name: "index_wechat_payee_apps_on_organ_id"
  end

  create_table "wechat_payee_domains", force: :cascade do |t|
    t.integer "organ_id"
    t.integer "domain_organ_id"
    t.string "mch_id"
    t.string "domain"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["domain_organ_id"], name: "index_wechat_payee_domains_on_domain_organ_id"
    t.index ["organ_id"], name: "index_wechat_payee_domains_on_organ_id"
  end

  create_table "wechat_payees", force: :cascade do |t|
    t.integer "organ_id"
    t.integer "partner_id"
    t.string "type"
    t.string "name"
    t.string "mch_id"
    t.string "key"
    t.string "key_v3"
    t.string "serial_no"
    t.string "apiclient_cert"
    t.string "apiclient_key"
    t.datetime "platform_effective_at"
    t.datetime "platform_expire_at"
    t.string "platform_serial_no"
    t.json "encrypt_certificate"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["organ_id"], name: "index_wechat_payees_on_organ_id"
    t.index ["partner_id"], name: "index_wechat_payees_on_partner_id"
  end

  create_table "wechat_platform_templates", force: :cascade do |t|
    t.integer "platform_id"
    t.string "user_version"
    t.string "user_desc"
    t.integer "template_id"
    t.string "audit_status"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["platform_id"], name: "index_wechat_platform_templates_on_platform_id"
  end

  create_table "wechat_platform_tickets", force: :cascade do |t|
    t.string "signature"
    t.integer "timestamp"
    t.string "nonce"
    t.string "msg_signature"
    t.string "appid"
    t.string "ticket_data"
    t.json "message_hash"
    t.string "info_type"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "wechat_platforms", force: :cascade do |t|
    t.integer "public_agency_id"
    t.integer "program_agency_id"
    t.string "encoding_aes_key"
    t.string "name"
    t.string "appid"
    t.string "secret"
    t.string "token"
    t.string "verify_ticket"
    t.string "access_token"
    t.datetime "access_token_expires_at"
    t.string "pre_auth_code"
    t.datetime "pre_auth_code_expires_at"
    t.string "domain"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["program_agency_id"], name: "index_wechat_platforms_on_program_agency_id"
    t.index ["public_agency_id"], name: "index_wechat_platforms_on_public_agency_id"
  end

  create_table "wechat_provider_organs", force: :cascade do |t|
    t.integer "provider_id"
    t.string "corpid"
    t.string "open_corpid"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["provider_id"], name: "index_wechat_provider_organs_on_provider_id"
  end

  create_table "wechat_providers", force: :cascade do |t|
    t.string "name"
    t.string "corp_id"
    t.string "provider_secret"
    t.string "token"
    t.string "encoding_aes_key"
    t.string "access_token"
    t.datetime "access_token_expires_at"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "wechat_qy_medias", force: :cascade do |t|
    t.string "medium_type"
    t.integer "medium_id"
    t.string "corpid"
    t.string "suite_id"
    t.string "media_id"
    t.string "url"
    t.string "medium_attach"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["medium_type", "medium_id"], name: "index_wechat_qy_medias_on_medium"
  end

  create_table "wechat_receivers", force: :cascade do |t|
    t.integer "app_payee_id"
    t.string "account"
    t.string "name"
    t.string "custom_relation"
    t.json "res"
    t.string "receiver_type"
    t.string "relation_type"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["app_payee_id"], name: "index_wechat_receivers_on_app_payee_id"
  end

  create_table "wechat_registers", force: :cascade do |t|
    t.integer "user_id"
    t.integer "organ_id"
    t.string "id_name"
    t.string "id_number"
    t.string "email"
    t.string "email_code"
    t.string "state"
    t.string "appid"
    t.string "password"
    t.string "mobile"
    t.string "mobile_code"
    t.string "personal_wechat"
    t.string "organ_name"
    t.string "organ_code"
    t.string "bank_number"
    t.string "bank_name"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["organ_id"], name: "index_wechat_registers_on_organ_id"
    t.index ["user_id"], name: "index_wechat_registers_on_user_id"
  end

  create_table "wechat_replies", force: :cascade do |t|
    t.integer "platform_id"
    t.string "messaging_type"
    t.integer "messaging_id"
    t.integer "request_id"
    t.integer "message_send_id"
    t.string "type"
    t.string "value"
    t.string "title"
    t.string "description"
    t.json "body"
    t.string "appid"
    t.string "open_id"
    t.string "nonce"
    t.datetime "created_at"
    t.index ["message_send_id"], name: "index_wechat_replies_on_message_send_id"
    t.index ["messaging_type", "messaging_id"], name: "index_wechat_replies_on_messaging"
    t.index ["platform_id"], name: "index_wechat_replies_on_platform_id"
    t.index ["request_id"], name: "index_wechat_replies_on_request_id"
  end

  create_table "wechat_request_responses", force: :cascade do |t|
    t.integer "response_id"
    t.string "request_type"
    t.string "appid"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["response_id"], name: "index_wechat_request_responses_on_response_id"
  end

  create_table "wechat_requests", force: :cascade do |t|
    t.integer "scene_organ_id"
    t.integer "receive_id"
    t.integer "platform_id"
    t.datetime "sent_at"
    t.string "type"
    t.string "body"
    t.string "tag_name"
    t.json "raw_body"
    t.string "msg_type"
    t.string "event"
    t.string "event_key"
    t.string "appid"
    t.string "open_id"
    t.string "userid"
    t.string "handle_id"
    t.json "reply_body"
    t.string "aim"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["platform_id"], name: "index_wechat_requests_on_platform_id"
    t.index ["receive_id"], name: "index_wechat_requests_on_receive_id"
    t.index ["scene_organ_id"], name: "index_wechat_requests_on_scene_organ_id"
  end

  create_table "wechat_responses", force: :cascade do |t|
    t.integer "reply_id"
    t.string "match_value"
    t.boolean "contain"
    t.boolean "enabled"
    t.datetime "expire_at"
    t.string "appid"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["reply_id"], name: "index_wechat_responses_on_reply_id"
  end

  create_table "wechat_scenes", force: :cascade do |t|
    t.integer "organ_id"
    t.string "handle_type"
    t.integer "handle_id"
    t.string "match_value"
    t.string "tag_name"
    t.integer "expire_seconds"
    t.datetime "expire_at"
    t.string "qrcode_ticket"
    t.string "qrcode_url"
    t.string "uuid"
    t.string "appid"
    t.string "menu_id"
    t.string "note"
    t.string "state_uuid"
    t.string "broadcast_to"
    t.string "env_version"
    t.string "aim"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["handle_type", "handle_id"], name: "index_wechat_scenes_on_handle"
    t.index ["organ_id"], name: "index_wechat_scenes_on_organ_id"
  end

  create_table "wechat_services", force: :cascade do |t|
    t.integer "request_id"
    t.string "msgtype"
    t.string "type"
    t.string "value"
    t.string "appid"
    t.string "open_id"
    t.json "body"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["request_id"], name: "index_wechat_services_on_request_id"
  end

  create_table "wechat_suite_receives", force: :cascade do |t|
    t.integer "provider_id"
    t.string "suiteid"
    t.string "corpid"
    t.string "auth_corp_id"
    t.string "user_id"
    t.string "agent_id"
    t.string "msg_id"
    t.string "msg_type"
    t.string "event"
    t.string "event_key"
    t.string "encrypt_data"
    t.json "message_hash"
    t.string "info_type"
    t.string "msg_format"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["provider_id"], name: "index_wechat_suite_receives_on_provider_id"
  end

  create_table "wechat_suites", force: :cascade do |t|
    t.string "name"
    t.string "corp_id"
    t.string "suite_id"
    t.string "secret"
    t.string "token"
    t.string "encoding_aes_key"
    t.string "suite_ticket"
    t.string "suite_ticket_pre"
    t.string "access_token"
    t.datetime "access_token_expires_at"
    t.string "pre_auth_code"
    t.datetime "pre_auth_code_expires_at"
    t.string "redirect_controller"
    t.string "redirect_action"
    t.string "kind"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "wechat_supporters", force: :cascade do |t|
    t.integer "corp_id"
    t.string "avatar"
    t.string "name"
    t.string "open_kfid"
    t.boolean "manage_privilege"
    t.string "corpid"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["corp_id"], name: "index_wechat_supporters_on_corp_id"
  end

  create_table "wechat_tags", force: :cascade do |t|
    t.string "tagging_type"
    t.integer "tagging_id"
    t.integer "user_tag_id"
    t.string "appid"
    t.string "name"
    t.integer "count"
    t.integer "user_tags_count"
    t.integer "tag_id"
    t.string "kind"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["tagging_type", "tagging_id"], name: "index_wechat_tags_on_tagging"
    t.index ["user_tag_id"], name: "index_wechat_tags_on_user_tag_id"
  end

  create_table "wechat_template_configs", force: :cascade do |t|
    t.string "type"
    t.string "title"
    t.string "tid"
    t.string "description"
    t.string "notifiable_type"
    t.string "code"
    t.string "content"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "wechat_template_key_words", force: :cascade do |t|
    t.integer "template_config_id"
    t.integer "position"
    t.integer "kid"
    t.string "name"
    t.string "note"
    t.string "example"
    t.string "rule"
    t.string "mapping"
    t.string "color"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["template_config_id"], name: "index_wechat_template_key_words_on_template_config_id"
  end

  create_table "wechat_templates", force: :cascade do |t|
    t.string "template_id"
    t.string "title"
    t.string "content"
    t.string "example"
    t.integer "template_type"
    t.string "appid"
    t.string "template_kind"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "wechat_user_tags", force: :cascade do |t|
    t.integer "member_inviter_id"
    t.integer "user_tagged_id"
    t.string "tag_name"
    t.string "appid"
    t.string "open_id"
    t.boolean "synced"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["member_inviter_id"], name: "index_wechat_user_tags_on_member_inviter_id"
    t.index ["user_tagged_id"], name: "index_wechat_user_tags_on_user_tagged_id"
  end
end
