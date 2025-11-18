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

ActiveRecord::Schema[7.2].define(version: 2025_08_26_110821) do
  # These are extensions that must be enabled in order to support this database
  enable_extension "pg_stat_statements"
  enable_extension "pgcrypto"
  enable_extension "plpgsql"

  create_table "active_storage_attachments", id: :uuid, default: -> { "gen_random_uuid()" }, force: :cascade do |t|
    t.string "name", null: false
    t.string "record_type", null: false
    t.uuid "record_id", null: false
    t.uuid "blob_id", null: false
    t.datetime "created_at", null: false
    t.index ["blob_id"], name: "index_active_storage_attachments_on_blob_id"
    t.index ["record_type", "record_id", "name", "blob_id"], name: "index_active_storage_attachments_uniqueness", unique: true
  end

  create_table "active_storage_blobs", id: :uuid, default: -> { "gen_random_uuid()" }, force: :cascade do |t|
    t.string "key", null: false
    t.string "filename", null: false
    t.string "content_type"
    t.text "metadata"
    t.string "service_name", null: false
    t.bigint "byte_size", null: false
    t.string "checksum"
    t.datetime "created_at", null: false
    t.index ["key"], name: "index_active_storage_blobs_on_key", unique: true
  end

  create_table "active_storage_variant_records", id: :uuid, default: -> { "gen_random_uuid()" }, force: :cascade do |t|
    t.uuid "blob_id", null: false
    t.string "variation_digest", null: false
    t.index ["blob_id", "variation_digest"], name: "index_active_storage_variant_records_uniqueness", unique: true
  end

  create_table "app_configs", id: :uuid, default: -> { "gen_random_uuid()" }, force: :cascade do |t|
    t.uuid "app_id", null: false
    t.json "code_repository"
    t.json "notification_channel"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.jsonb "bitrise_project_id"
    t.jsonb "firebase_ios_config"
    t.jsonb "firebase_android_config"
    t.jsonb "bugsnag_project_id"
    t.jsonb "bugsnag_ios_config"
    t.jsonb "bugsnag_android_config"
    t.string "bitbucket_workspace"
    t.jsonb "ci_cd_workflows"
    t.jsonb "jira_config", default: {}, null: false
    t.jsonb "firebase_crashlytics_ios_config"
    t.jsonb "firebase_crashlytics_android_config"
    t.jsonb "linear_config", default: {}, null: false
    t.index ["app_id"], name: "index_app_configs_on_app_id", unique: true
  end

  create_table "app_store_integrations", id: :uuid, default: -> { "gen_random_uuid()" }, force: :cascade do |t|
    t.string "key_id"
    t.string "p8_key"
    t.string "issuer_id"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "app_variants", id: :uuid, default: -> { "gen_random_uuid()" }, force: :cascade do |t|
    t.uuid "app_config_id", null: false
    t.string "name", null: false
    t.string "bundle_identifier", null: false
    t.jsonb "firebase_ios_config"
    t.jsonb "firebase_android_config"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["app_config_id"], name: "index_app_variants_on_app_config_id"
    t.index ["bundle_identifier", "app_config_id"], name: "index_app_variants_on_bundle_identifier_and_app_config_id", unique: true
  end

  create_table "approval_assignees", force: :cascade do |t|
    t.bigint "approval_item_id", null: false
    t.uuid "assignee_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["approval_item_id"], name: "index_approval_assignees_on_approval_item_id"
    t.index ["assignee_id"], name: "index_approval_assignees_on_assignee_id"
  end

  create_table "approval_items", force: :cascade do |t|
    t.string "content", null: false
    t.string "status", default: "not_started"
    t.datetime "status_changed_at"
    t.uuid "status_changed_by_id"
    t.uuid "author_id", null: false
    t.uuid "release_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["author_id"], name: "index_approval_items_on_author_id"
    t.index ["release_id"], name: "index_approval_items_on_release_id"
    t.index ["status_changed_at"], name: "index_approval_items_on_status_changed_at"
    t.index ["status_changed_by_id"], name: "index_approval_items_on_status_changed_by_id"
  end

  create_table "apps", id: :uuid, default: -> { "gen_random_uuid()" }, force: :cascade do |t|
    t.uuid "organization_id", null: false
    t.string "name", null: false
    t.string "description"
    t.string "platform", null: false
    t.string "bundle_identifier", null: false
    t.bigint "build_number", null: false
    t.string "timezone", null: false
    t.string "slug"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.string "external_id"
    t.boolean "draft"
    t.boolean "build_number_managed_internally", default: true, null: false
    t.index ["organization_id"], name: "index_apps_on_organization_id"
    t.index ["platform", "bundle_identifier", "organization_id"], name: "index_apps_on_platform_and_bundle_id_and_org_id", unique: true
  end

  create_table "bitbucket_integrations", id: :uuid, default: -> { "gen_random_uuid()" }, force: :cascade do |t|
    t.string "oauth_access_token"
    t.string "oauth_refresh_token"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "bitrise_integrations", id: :uuid, default: -> { "gen_random_uuid()" }, force: :cascade do |t|
    t.string "access_token"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "bugsnag_integrations", id: :uuid, default: -> { "gen_random_uuid()" }, force: :cascade do |t|
    t.string "access_token"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "build_artifacts", id: :uuid, default: -> { "gen_random_uuid()" }, force: :cascade do |t|
    t.uuid "step_run_id"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.datetime "generated_at", precision: nil
    t.datetime "uploaded_at", precision: nil
    t.uuid "build_id"
    t.string "storage_service"
    t.index ["build_id"], name: "index_build_artifacts_on_build_id"
    t.index ["step_run_id"], name: "index_build_artifacts_on_step_run_id"
    t.index ["storage_service"], name: "index_build_artifacts_on_storage_service"
  end

  create_table "build_queues", id: :uuid, default: -> { "gen_random_uuid()" }, force: :cascade do |t|
    t.uuid "release_id", null: false
    t.datetime "scheduled_at", null: false
    t.datetime "applied_at"
    t.boolean "is_active", default: true
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["is_active"], name: "index_build_queues_on_is_active"
    t.index ["release_id"], name: "index_build_queues_on_release_id"
  end

  create_table "builds", id: :uuid, default: -> { "gen_random_uuid()" }, force: :cascade do |t|
    t.uuid "release_platform_run_id", null: false
    t.uuid "commit_id", null: false
    t.string "version_name"
    t.string "build_number"
    t.datetime "generated_at", precision: nil
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.uuid "workflow_run_id"
    t.string "external_id"
    t.string "external_name"
    t.bigint "size_in_bytes"
    t.integer "sequence_number", limit: 2, default: 0, null: false
    t.string "slack_file_id"
    t.index ["commit_id"], name: "index_builds_on_commit_id"
    t.index ["release_platform_run_id"], name: "index_builds_on_release_platform_run_id"
    t.index ["sequence_number"], name: "index_builds_on_sequence_number"
    t.index ["workflow_run_id"], name: "index_builds_on_workflow_run_id"
  end

  create_table "commit_listeners", id: :uuid, default: -> { "gen_random_uuid()" }, force: :cascade do |t|
    t.uuid "release_platform_id"
    t.string "branch_name", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.uuid "train_id"
    t.index ["release_platform_id"], name: "index_commit_listeners_on_release_platform_id"
  end

  create_table "commits", id: :uuid, default: -> { "gen_random_uuid()" }, force: :cascade do |t|
    t.string "commit_hash", null: false
    t.uuid "release_platform_id"
    t.string "message"
    t.datetime "timestamp", null: false
    t.string "author_name", null: false
    t.string "author_email", null: false
    t.string "url"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.uuid "release_platform_run_id"
    t.uuid "release_id"
    t.uuid "build_queue_id"
    t.boolean "backmerge_failure", default: false
    t.string "author_login"
    t.jsonb "parents"
    t.tsvector "search_vector"
    t.uuid "release_changelog_id"
    t.index ["build_queue_id"], name: "index_commits_on_build_queue_id"
    t.index ["commit_hash", "release_id", "release_changelog_id"], name: "idx_on_commit_hash_release_id_release_changelog_id_29200d00c2", unique: true
    t.index ["release_changelog_id"], name: "index_commits_on_release_changelog_id"
    t.index ["release_id", "timestamp"], name: "index_commits_on_release_id_and_timestamp"
    t.index ["release_platform_id"], name: "index_commits_on_release_platform_id"
    t.index ["release_platform_run_id"], name: "index_commits_on_release_platform_run_id"
    t.index ["search_vector"], name: "index_commits_on_search_vector", using: :gin
  end

  create_table "crashlytics_integrations", id: :uuid, default: -> { "gen_random_uuid()" }, force: :cascade do |t|
    t.string "json_key"
    t.string "project_number"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "custom_storages", force: :cascade do |t|
    t.uuid "organization_id", null: false
    t.string "bucket", null: false
    t.string "bucket_region", null: false
    t.string "service", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["organization_id"], name: "index_custom_storages_on_organization_id", unique: true
  end

  create_table "deployment_runs", id: :uuid, default: -> { "gen_random_uuid()" }, force: :cascade do |t|
    t.uuid "deployment_id", null: false
    t.uuid "step_run_id", null: false
    t.datetime "scheduled_at", precision: nil, null: false
    t.string "status"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.decimal "initial_rollout_percentage", precision: 8, scale: 5
    t.string "failure_reason"
    t.index ["deployment_id", "step_run_id"], name: "index_deployment_runs_on_deployment_id_and_step_run_id", unique: true
    t.index ["step_run_id"], name: "index_deployment_runs_on_step_run_id"
  end

  create_table "deployments", id: :uuid, default: -> { "gen_random_uuid()" }, force: :cascade do |t|
    t.uuid "integration_id"
    t.uuid "step_id", null: false
    t.jsonb "build_artifact_channel"
    t.integer "deployment_number", limit: 2, default: 0, null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.decimal "staged_rollout_config", default: [], array: true
    t.boolean "is_staged_rollout", default: false
    t.datetime "discarded_at"
    t.boolean "send_build_notes"
    t.string "notes", default: "no_notes", null: false
    t.index ["build_artifact_channel", "integration_id", "step_id"], name: "idx_kept_deployments_on_artifact_chan_and_integration_and_step", unique: true, where: "(discarded_at IS NULL)"
    t.index ["deployment_number", "step_id"], name: "index_deployments_on_deployment_number_and_step_id", unique: true
    t.index ["discarded_at"], name: "index_deployments_on_discarded_at"
    t.index ["integration_id"], name: "index_deployments_on_integration_id"
    t.index ["step_id"], name: "index_deployments_on_step_id"
  end

  create_table "email_authentications", id: :uuid, default: -> { "gen_random_uuid()" }, force: :cascade do |t|
    t.string "email", default: "", null: false
    t.string "encrypted_password", default: "", null: false
    t.string "reset_password_token"
    t.datetime "reset_password_sent_at"
    t.datetime "remember_created_at"
    t.integer "sign_in_count", default: 0, null: false
    t.datetime "current_sign_in_at"
    t.datetime "last_sign_in_at"
    t.string "current_sign_in_ip"
    t.string "last_sign_in_ip"
    t.string "confirmation_token"
    t.datetime "confirmed_at"
    t.datetime "confirmation_sent_at"
    t.string "unconfirmed_email"
    t.integer "failed_attempts", default: 0, null: false
    t.string "unlock_token"
    t.datetime "locked_at"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["confirmation_token"], name: "index_email_authentications_on_confirmation_token", unique: true
    t.index ["email"], name: "index_email_authentications_on_email", unique: true
    t.index ["reset_password_token"], name: "index_email_authentications_on_reset_password_token", unique: true
    t.index ["unlock_token"], name: "index_email_authentications_on_unlock_token", unique: true
  end

  create_table "external_apps", id: :uuid, default: -> { "gen_random_uuid()" }, force: :cascade do |t|
    t.uuid "app_id", null: false
    t.datetime "fetched_at", precision: nil
    t.jsonb "channel_data"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.string "platform"
    t.string "default_locale"
    t.index ["app_id"], name: "index_external_apps_on_app_id"
    t.index ["fetched_at"], name: "index_external_apps_on_fetched_at"
  end

