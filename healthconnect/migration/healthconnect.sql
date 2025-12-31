CREATE TYPE "user_role_enum" AS ENUM (
  'fitness_enthusiast',
  'personal_trainer',
  'group_fitness_instructor',
  'nutritionist',
  'wellness_coach',
  'fitness_entrepreneur',
  'content_creator'
);

CREATE TYPE "account_status_enum" AS ENUM (
  'active',
  'inactive',
  'suspended',
  'deleted'
);

CREATE TYPE "availability_enum" AS ENUM (
  'available',
  'busy',
  'not_available'
);

CREATE TYPE "proficiency_enum" AS ENUM (
  'beginner',
  'intermediate',
  'advanced',
  'expert'
);

CREATE TYPE "source_type_enum" AS ENUM (
  'blog',
  'journal',
  'magazine',
  'news_site',
  'youtube',
  'podcast',
  'organization',
  'user_generated'
);

CREATE TYPE "content_type_enum" AS ENUM (
  'article',
  'video',
  'podcast',
  'infographic',
  'research_paper',
  'tutorial',
  'case_study',
  'user_post'
);

CREATE TYPE "difficulty_enum" AS ENUM (
  'beginner',
  'intermediate',
  'advanced'
);

CREATE TYPE "interaction_type_enum" AS ENUM (
  'view',
  'read',
  'like',
  'share',
  'save',
  'comment'
);

CREATE TYPE "interest_level_enum" AS ENUM (
  'low',
  'medium',
  'high'
);

CREATE TYPE "connection_status_enum" AS ENUM (
  'pending',
  'accepted',
  'declined',
  'blocked'
);

CREATE TYPE "post_type_enum" AS ENUM (
  'text',
  'article',
  'video',
  'image',
  'poll',
  'workout_plan'
);

CREATE TYPE "visibility_enum" AS ENUM (
  'public',
  'connections',
  'private'
);

CREATE TYPE "group_type_enum" AS ENUM (
  'specialization',
  'location',
  'interest',
  'business',
  'learning'
);

CREATE TYPE "privacy_enum" AS ENUM (
  'public',
  'private',
  'invite_only'
);

CREATE TYPE "group_role_enum" AS ENUM (
  'admin',
  'moderator',
  'member'
);

CREATE TYPE "employment_type_enum" AS ENUM (
  'full_time',
  'part_time',
  'contract',
  'freelance',
  'internship'
);

CREATE TYPE "experience_level_enum" AS ENUM (
  'entry',
  'mid',
  'senior',
  'expert'
);

CREATE TYPE "job_status_enum" AS ENUM (
  'draft',
  'active',
  'closed',
  'filled'
);

CREATE TYPE "application_status_enum" AS ENUM (
  'submitted',
  'reviewing',
  'interviewed',
  'offered',
  'rejected',
  'withdrawn'
);

CREATE TYPE "enrollment_status_enum" AS ENUM (
  'enrolled',
  'in_progress',
  'completed',
  'dropped'
);

CREATE TYPE "conversation_type_enum" AS ENUM (
  'direct',
  'group'
);

CREATE TYPE "participant_role_enum" AS ENUM (
  'admin',
  'member'
);

CREATE TYPE "message_type_enum" AS ENUM (
  'text',
  'file',
  'image',
  'video'
);

CREATE TYPE "notification_type_enum" AS ENUM (
  'connection_request',
  'connection_accepted',
  'new_follower',
  'post_like',
  'post_comment',
  'comment_reply',
  'post_share',
  'mention',
  'job_recommendation',
  'course_recommendation',
  'new_message',
  'group_invite',
  'content_recommendation'
);

CREATE TABLE "users" (
  "id" uuid PRIMARY KEY DEFAULT (gen_random_uuid()),
  "email" varchar(255) UNIQUE NOT NULL,
  "password_hash" varchar(255) NOT NULL,
  "username" varchar(50) UNIQUE NOT NULL,
  "first_name" varchar(100),
  "last_name" varchar(100),
  "profile_photo_url" text,
  "role" user_role_enum NOT NULL DEFAULT 'fitness_enthusiast',
  "account_status" account_status_enum DEFAULT 'active',
  "email_verified" boolean DEFAULT false,
  "phone_number" varchar(20),
  "location" varchar(255),
  "timezone" varchar(50),
  "language_preference" varchar(10) DEFAULT 'en',
  "created_at" timestamp DEFAULT (now()),
  "updated_at" timestamp DEFAULT (now()),
  "last_login_at" timestamp
);

CREATE TABLE "user_profiles" (
  "id" uuid PRIMARY KEY DEFAULT (gen_random_uuid()),
  "user_id" uuid UNIQUE NOT NULL,
  "bio" text,
  "headline" varchar(255),
  "training_philosophy" text,
  "years_of_experience" integer,
  "website_url" text,
  "linkedin_url" text,
  "instagram_url" text,
  "youtube_url" text,
  "availability_status" availability_enum DEFAULT 'available',
  "hourly_rate" decimal(10,2),
  "accepts_online_clients" boolean DEFAULT false,
  "created_at" timestamp DEFAULT (now()),
  "updated_at" timestamp DEFAULT (now())
);

CREATE TABLE "user_certifications" (
  "id" uuid PRIMARY KEY DEFAULT (gen_random_uuid()),
  "user_id" uuid NOT NULL,
  "certification_name" varchar(255) NOT NULL,
  "issuing_organization" varchar(255) NOT NULL,
  "certification_number" varchar(100),
  "issue_date" date,
  "expiration_date" date,
  "is_verified" boolean DEFAULT false,
  "verification_document_url" text,
  "created_at" timestamp DEFAULT (now())
);

CREATE TABLE "user_specializations" (
  "id" uuid PRIMARY KEY DEFAULT (gen_random_uuid()),
  "user_id" uuid NOT NULL,
  "specialization_id" uuid NOT NULL,
  "proficiency_level" proficiency_enum DEFAULT 'intermediate',
  "years_experience" integer,
  "is_primary" boolean DEFAULT false,
  "created_at" timestamp DEFAULT (now())
);

CREATE TABLE "specializations" (
  "id" uuid PRIMARY KEY DEFAULT (gen_random_uuid()),
  "name" varchar(100) UNIQUE NOT NULL,
  "category" varchar(50) NOT NULL,
  "description" text,
  "icon_url" text,
  "is_active" boolean DEFAULT true,
  "created_at" timestamp DEFAULT (now())
);

CREATE TABLE "user_skills" (
  "id" uuid PRIMARY KEY DEFAULT (gen_random_uuid()),
  "user_id" uuid NOT NULL,
  "skill_name" varchar(100) NOT NULL,
  "endorsement_count" integer DEFAULT 0,
  "created_at" timestamp DEFAULT (now())
);

CREATE TABLE "skill_endorsements" (
  "id" uuid PRIMARY KEY DEFAULT (gen_random_uuid()),
  "skill_id" uuid NOT NULL,
  "endorser_user_id" uuid NOT NULL,
  "created_at" timestamp DEFAULT (now())
);

CREATE TABLE "content_sources" (
  "id" uuid PRIMARY KEY DEFAULT (gen_random_uuid()),
  "name" varchar(255) NOT NULL,
  "url" text NOT NULL,
  "logo_url" text,
  "source_type" source_type_enum NOT NULL,
  "credibility_score" decimal(3,2) DEFAULT 0,
  "is_verified" boolean DEFAULT false,
  "rss_feed_url" text,
  "description" text,
  "category" varchar(50),
  "created_at" timestamp DEFAULT (now()),
  "updated_at" timestamp DEFAULT (now())
);

CREATE TABLE "content_items" (
  "id" uuid PRIMARY KEY DEFAULT (gen_random_uuid()),
  "source_id" uuid,
  "author_user_id" uuid,
  "title" varchar(500) NOT NULL,
  "description" text,
  "content_url" text UNIQUE NOT NULL,
  "thumbnail_url" text,
  "content_type" content_type_enum NOT NULL,
  "difficulty_level" difficulty_enum,
  "estimated_read_time" integer,
  "publish_date" timestamp,
  "is_featured" boolean DEFAULT false,
  "is_verified" boolean DEFAULT false,
  "credibility_score" decimal(3,2) DEFAULT 0,
  "view_count" integer DEFAULT 0,
  "share_count" integer DEFAULT 0,
  "save_count" integer DEFAULT 0,
  "created_at" timestamp DEFAULT (now()),
  "updated_at" timestamp DEFAULT (now())
);

CREATE TABLE "content_tags" (
  "id" uuid PRIMARY KEY DEFAULT (gen_random_uuid()),
  "content_id" uuid NOT NULL,
  "tag_id" uuid NOT NULL,
  "created_at" timestamp DEFAULT (now())
);

CREATE TABLE "tags" (
  "id" uuid PRIMARY KEY DEFAULT (gen_random_uuid()),
  "name" varchar(100) UNIQUE NOT NULL,
  "category" varchar(50),
  "usage_count" integer DEFAULT 0,
  "is_trending" boolean DEFAULT false,
  "created_at" timestamp DEFAULT (now())
);

CREATE TABLE "user_content_interactions" (
  "id" uuid PRIMARY KEY DEFAULT (gen_random_uuid()),
  "user_id" uuid NOT NULL,
  "content_id" uuid NOT NULL,
  "interaction_type" interaction_type_enum NOT NULL,
  "read_time_seconds" integer,
  "read_percentage" integer,
  "created_at" timestamp DEFAULT (now())
);

CREATE TABLE "user_saved_content" (
  "id" uuid PRIMARY KEY DEFAULT (gen_random_uuid()),
  "user_id" uuid NOT NULL,
  "content_id" uuid NOT NULL,
  "collection_id" uuid,
  "notes" text,
  "created_at" timestamp DEFAULT (now())
);

CREATE TABLE "user_collections" (
  "id" uuid PRIMARY KEY DEFAULT (gen_random_uuid()),
  "user_id" uuid NOT NULL,
  "name" varchar(255) NOT NULL,
  "description" text,
  "is_public" boolean DEFAULT false,
  "item_count" integer DEFAULT 0,
  "created_at" timestamp DEFAULT (now()),
  "updated_at" timestamp DEFAULT (now())
);

CREATE TABLE "user_interests" (
  "id" uuid PRIMARY KEY DEFAULT (gen_random_uuid()),
  "user_id" uuid NOT NULL,
  "tag_id" uuid NOT NULL,
  "interest_level" interest_level_enum DEFAULT 'medium',
  "created_at" timestamp DEFAULT (now()),
  "updated_at" timestamp DEFAULT (now())
);

CREATE TABLE "user_preferences" (
  "id" uuid PRIMARY KEY DEFAULT (gen_random_uuid()),
  "user_id" uuid UNIQUE NOT NULL,
  "content_format_preferences" jsonb,
  "difficulty_preferences" jsonb,
  "content_freshness_preference" varchar(20) DEFAULT 'balanced',
  "notification_frequency" varchar(20) DEFAULT 'daily',
  "email_digest_enabled" boolean DEFAULT true,
  "digest_frequency" varchar(20) DEFAULT 'weekly',
  "push_notifications_enabled" boolean DEFAULT true,
  "feed_mode" varchar(20) DEFAULT 'personalized',
  "reading_mode_theme" varchar(20) DEFAULT 'light',
  "created_at" timestamp DEFAULT (now()),
  "updated_at" timestamp DEFAULT (now())
);

CREATE TABLE "user_feed_history" (
  "id" uuid PRIMARY KEY DEFAULT (gen_random_uuid()),
  "user_id" uuid NOT NULL,
  "content_id" uuid NOT NULL,
  "shown_at" timestamp DEFAULT (now()),
  "position_in_feed" integer,
  "engagement_score" decimal(5,2)
);

CREATE TABLE "user_search_history" (
  "id" uuid PRIMARY KEY DEFAULT (gen_random_uuid()),
  "user_id" uuid NOT NULL,
  "search_query" varchar(500) NOT NULL,
  "search_filters" jsonb,
  "result_count" integer,
  "created_at" timestamp DEFAULT (now())
);

CREATE TABLE "connections" (
  "id" uuid PRIMARY KEY DEFAULT (gen_random_uuid()),
  "requester_user_id" uuid NOT NULL,
  "receiver_user_id" uuid NOT NULL,
  "status" connection_status_enum DEFAULT 'pending',
  "message" text,
  "created_at" timestamp DEFAULT (now()),
  "accepted_at" timestamp
);

CREATE TABLE "follows" (
  "id" uuid PRIMARY KEY DEFAULT (gen_random_uuid()),
  "follower_user_id" uuid NOT NULL,
  "following_user_id" uuid NOT NULL,
  "notification_enabled" boolean DEFAULT true,
  "created_at" timestamp DEFAULT (now())
);

CREATE TABLE "user_posts" (
  "id" uuid PRIMARY KEY DEFAULT (gen_random_uuid()),
  "user_id" uuid NOT NULL,
  "content" text NOT NULL,
  "post_type" post_type_enum DEFAULT 'text',
  "media_urls" jsonb,
  "visibility" visibility_enum DEFAULT 'public',
  "is_published" boolean DEFAULT true,
  "like_count" integer DEFAULT 0,
  "comment_count" integer DEFAULT 0,
  "share_count" integer DEFAULT 0,
  "view_count" integer DEFAULT 0,
  "published_at" timestamp DEFAULT (now()),
  "created_at" timestamp DEFAULT (now()),
  "updated_at" timestamp DEFAULT (now())
);

CREATE TABLE "post_tags" (
  "id" uuid PRIMARY KEY DEFAULT (gen_random_uuid()),
  "post_id" uuid NOT NULL,
  "tag_id" uuid NOT NULL,
  "created_at" timestamp DEFAULT (now())
);

CREATE TABLE "post_likes" (
  "id" uuid PRIMARY KEY DEFAULT (gen_random_uuid()),
  "post_id" uuid NOT NULL,
  "user_id" uuid NOT NULL,
  "created_at" timestamp DEFAULT (now())
);

CREATE TABLE "post_comments" (
  "id" uuid PRIMARY KEY DEFAULT (gen_random_uuid()),
  "post_id" uuid NOT NULL,
  "user_id" uuid NOT NULL,
  "parent_comment_id" uuid,
  "content" text NOT NULL,
  "like_count" integer DEFAULT 0,
  "is_edited" boolean DEFAULT false,
  "created_at" timestamp DEFAULT (now()),
  "updated_at" timestamp DEFAULT (now())
);

CREATE TABLE "comment_likes" (
  "id" uuid PRIMARY KEY DEFAULT (gen_random_uuid()),
  "comment_id" uuid NOT NULL,
  "user_id" uuid NOT NULL,
  "created_at" timestamp DEFAULT (now())
);

CREATE TABLE "groups" (
  "id" uuid PRIMARY KEY DEFAULT (gen_random_uuid()),
  "name" varchar(255) NOT NULL,
  "description" text,
  "group_type" group_type_enum NOT NULL,
  "privacy_level" privacy_enum DEFAULT 'public',
  "cover_image_url" text,
  "creator_user_id" uuid NOT NULL,
  "member_count" integer DEFAULT 0,
  "is_active" boolean DEFAULT true,
  "created_at" timestamp DEFAULT (now()),
  "updated_at" timestamp DEFAULT (now())
);

CREATE TABLE "group_members" (
  "id" uuid PRIMARY KEY DEFAULT (gen_random_uuid()),
  "group_id" uuid NOT NULL,
  "user_id" uuid NOT NULL,
  "role" group_role_enum DEFAULT 'member',
  "joined_at" timestamp DEFAULT (now())
);

CREATE TABLE "group_tags" (
  "id" uuid PRIMARY KEY DEFAULT (gen_random_uuid()),
  "group_id" uuid NOT NULL,
  "tag_id" uuid NOT NULL,
  "created_at" timestamp DEFAULT (now())
);

CREATE TABLE "job_postings" (
  "id" uuid PRIMARY KEY DEFAULT (gen_random_uuid()),
  "employer_user_id" uuid NOT NULL,
  "company_name" varchar(255) NOT NULL,
  "job_title" varchar(255) NOT NULL,
  "description" text NOT NULL,
  "requirements" text,
  "employment_type" employment_type_enum NOT NULL,
  "experience_level" experience_level_enum,
  "location" varchar(255),
  "is_remote" boolean DEFAULT false,
  "salary_min" decimal(10,2),
  "salary_max" decimal(10,2),
  "salary_currency" varchar(3) DEFAULT 'USD',
  "application_url" text,
  "application_email" varchar(255),
  "status" job_status_enum DEFAULT 'active',
  "view_count" integer DEFAULT 0,
  "application_count" integer DEFAULT 0,
  "expires_at" timestamp,
  "created_at" timestamp DEFAULT (now()),
  "updated_at" timestamp DEFAULT (now())
);

CREATE TABLE "job_tags" (
  "id" uuid PRIMARY KEY DEFAULT (gen_random_uuid()),
  "job_id" uuid NOT NULL,
  "tag_id" uuid NOT NULL,
  "created_at" timestamp DEFAULT (now())
);

CREATE TABLE "job_applications" (
  "id" uuid PRIMARY KEY DEFAULT (gen_random_uuid()),
  "job_id" uuid NOT NULL,
  "applicant_user_id" uuid NOT NULL,
  "cover_letter" text,
  "resume_url" text,
  "status" application_status_enum DEFAULT 'submitted',
  "applied_at" timestamp DEFAULT (now()),
  "updated_at" timestamp DEFAULT (now())
);

CREATE TABLE "job_recommendations" (
  "id" uuid PRIMARY KEY DEFAULT (gen_random_uuid()),
  "user_id" uuid NOT NULL,
  "job_id" uuid NOT NULL,
  "recommendation_score" decimal(5,2),
  "reason_tags" jsonb,
  "created_at" timestamp DEFAULT (now())
);

CREATE TABLE "courses" (
  "id" uuid PRIMARY KEY DEFAULT (gen_random_uuid()),
  "title" varchar(255) NOT NULL,
  "description" text,
  "provider_name" varchar(255),
  "provider_url" text,
  "instructor_name" varchar(255),
  "difficulty_level" difficulty_enum,
  "duration_hours" integer,
  "price" decimal(10,2),
  "currency" varchar(3) DEFAULT 'USD',
  "thumbnail_url" text,
  "is_accredited" boolean DEFAULT false,
  "ceu_credits" decimal(4,2),
  "rating" decimal(3,2),
  "enrollment_count" integer DEFAULT 0,
  "is_active" boolean DEFAULT true,
  "created_at" timestamp DEFAULT (now()),
  "updated_at" timestamp DEFAULT (now())
);

CREATE TABLE "course_tags" (
  "id" uuid PRIMARY KEY DEFAULT (gen_random_uuid()),
  "course_id" uuid NOT NULL,
  "tag_id" uuid NOT NULL,
  "created_at" timestamp DEFAULT (now())
);

CREATE TABLE "user_course_enrollments" (
  "id" uuid PRIMARY KEY DEFAULT (gen_random_uuid()),
  "user_id" uuid NOT NULL,
  "course_id" uuid NOT NULL,
  "enrollment_status" enrollment_status_enum DEFAULT 'enrolled',
  "progress_percentage" integer DEFAULT 0,
  "completion_date" timestamp,
  "certificate_url" text,
  "enrolled_at" timestamp DEFAULT (now()),
  "updated_at" timestamp DEFAULT (now())
);

CREATE TABLE "course_recommendations" (
  "id" uuid PRIMARY KEY DEFAULT (gen_random_uuid()),
  "user_id" uuid NOT NULL,
  "course_id" uuid NOT NULL,
  "recommendation_score" decimal(5,2),
  "reason_tags" jsonb,
  "created_at" timestamp DEFAULT (now())
);

CREATE TABLE "conversations" (
  "id" uuid PRIMARY KEY DEFAULT (gen_random_uuid()),
  "conversation_type" conversation_type_enum DEFAULT 'direct',
  "title" varchar(255),
  "last_message_at" timestamp,
  "created_at" timestamp DEFAULT (now()),
  "updated_at" timestamp DEFAULT (now())
);

CREATE TABLE "conversation_participants" (
  "id" uuid PRIMARY KEY DEFAULT (gen_random_uuid()),
  "conversation_id" uuid NOT NULL,
  "user_id" uuid NOT NULL,
  "role" participant_role_enum DEFAULT 'member',
  "joined_at" timestamp DEFAULT (now()),
  "last_read_at" timestamp,
  "is_muted" boolean DEFAULT false
);

CREATE TABLE "messages" (
  "id" uuid PRIMARY KEY DEFAULT (gen_random_uuid()),
  "conversation_id" uuid NOT NULL,
  "sender_user_id" uuid NOT NULL,
  "content" text NOT NULL,
  "message_type" message_type_enum DEFAULT 'text',
  "attachment_urls" jsonb,
  "is_edited" boolean DEFAULT false,
  "is_deleted" boolean DEFAULT false,
  "sent_at" timestamp DEFAULT (now()),
  "edited_at" timestamp
);

CREATE TABLE "notifications" (
  "id" uuid PRIMARY KEY DEFAULT (gen_random_uuid()),
  "user_id" uuid NOT NULL,
  "notification_type" notification_type_enum NOT NULL,
  "title" varchar(255) NOT NULL,
  "message" text,
  "related_entity_type" varchar(50),
  "related_entity_id" uuid,
  "actor_user_id" uuid,
  "is_read" boolean DEFAULT false,
  "read_at" timestamp,
  "created_at" timestamp DEFAULT (now())
);

CREATE TABLE "user_engagement_metrics" (
  "id" uuid PRIMARY KEY DEFAULT (gen_random_uuid()),
  "user_id" uuid UNIQUE NOT NULL,
  "total_connections" integer DEFAULT 0,
  "total_followers" integer DEFAULT 0,
  "total_following" integer DEFAULT 0,
  "total_posts" integer DEFAULT 0,
  "total_comments" integer DEFAULT 0,
  "total_likes_received" integer DEFAULT 0,
  "total_content_views" integer DEFAULT 0,
  "profile_views" integer DEFAULT 0,
  "average_engagement_rate" decimal(5,2),
  "last_active_at" timestamp,
  "updated_at" timestamp DEFAULT (now())
);

CREATE TABLE "content_performance_metrics" (
  "id" uuid PRIMARY KEY DEFAULT (gen_random_uuid()),
  "content_id" uuid UNIQUE NOT NULL,
  "unique_viewers" integer DEFAULT 0,
  "average_read_time_seconds" integer,
  "completion_rate" decimal(5,2),
  "engagement_score" decimal(5,2),
  "trending_score" decimal(5,2),
  "last_calculated_at" timestamp,
  "updated_at" timestamp DEFAULT (now())
);

CREATE TABLE "daily_active_users" (
  "id" uuid PRIMARY KEY DEFAULT (gen_random_uuid()),
  "date" date UNIQUE NOT NULL,
  "active_user_count" integer DEFAULT 0,
  "new_user_count" integer DEFAULT 0,
  "created_at" timestamp DEFAULT (now())
);

CREATE INDEX ON "users" ("email");

CREATE INDEX ON "users" ("username");

CREATE INDEX ON "users" ("role");

CREATE INDEX ON "users" ("location", "role");

CREATE INDEX ON "user_certifications" ("user_id");

CREATE INDEX ON "user_certifications" ("user_id", "expiration_date");

CREATE INDEX ON "user_specializations" ("user_id");

CREATE INDEX ON "user_specializations" ("specialization_id");

CREATE INDEX ON "user_specializations" ("user_id", "is_primary");

CREATE INDEX ON "specializations" ("category");

CREATE INDEX ON "specializations" ("name");

CREATE INDEX ON "user_skills" ("user_id");

CREATE INDEX ON "user_skills" ("user_id", "endorsement_count");

CREATE INDEX ON "skill_endorsements" ("skill_id");

CREATE INDEX ON "skill_endorsements" ("endorser_user_id");

CREATE UNIQUE INDEX ON "skill_endorsements" ("skill_id", "endorser_user_id");

CREATE INDEX ON "content_sources" ("source_type");

CREATE INDEX ON "content_sources" ("credibility_score");

CREATE INDEX ON "content_sources" ("is_verified");

CREATE INDEX ON "content_items" ("source_id");

CREATE INDEX ON "content_items" ("author_user_id");

CREATE INDEX ON "content_items" ("content_type");

CREATE INDEX ON "content_items" ("publish_date");

CREATE INDEX ON "content_items" ("is_featured", "credibility_score");

CREATE INDEX ON "content_items" ("view_count");

CREATE INDEX ON "content_tags" ("content_id");

CREATE INDEX ON "content_tags" ("tag_id");

CREATE UNIQUE INDEX ON "content_tags" ("content_id", "tag_id");

CREATE INDEX ON "tags" ("name");

CREATE INDEX ON "tags" ("category");

CREATE INDEX ON "tags" ("is_trending", "usage_count");

CREATE INDEX ON "user_content_interactions" ("user_id");

CREATE INDEX ON "user_content_interactions" ("content_id");

CREATE INDEX ON "user_content_interactions" ("interaction_type");

CREATE INDEX ON "user_content_interactions" ("user_id", "content_id");

CREATE INDEX ON "user_content_interactions" ("user_id", "created_at");

CREATE INDEX ON "user_saved_content" ("user_id");

CREATE INDEX ON "user_saved_content" ("content_id");

CREATE INDEX ON "user_saved_content" ("collection_id");

CREATE UNIQUE INDEX ON "user_saved_content" ("user_id", "content_id");

CREATE INDEX ON "user_collections" ("user_id");

CREATE INDEX ON "user_collections" ("user_id", "is_public");

CREATE INDEX ON "user_interests" ("user_id");

CREATE INDEX ON "user_interests" ("tag_id");

CREATE UNIQUE INDEX ON "user_interests" ("user_id", "tag_id");

CREATE INDEX ON "user_interests" ("user_id", "interest_level");

CREATE INDEX ON "user_feed_history" ("user_id");

CREATE INDEX ON "user_feed_history" ("content_id");

CREATE INDEX ON "user_feed_history" ("shown_at");

CREATE INDEX ON "user_feed_history" ("user_id", "shown_at");

CREATE INDEX ON "user_search_history" ("user_id");

CREATE INDEX ON "user_search_history" ("user_id", "created_at");

CREATE INDEX ON "connections" ("requester_user_id");

CREATE INDEX ON "connections" ("receiver_user_id");

CREATE INDEX ON "connections" ("status");

CREATE UNIQUE INDEX ON "connections" ("requester_user_id", "receiver_user_id");

CREATE INDEX ON "connections" ("receiver_user_id", "status");

CREATE INDEX ON "follows" ("follower_user_id");

CREATE INDEX ON "follows" ("following_user_id");

CREATE UNIQUE INDEX ON "follows" ("follower_user_id", "following_user_id");

CREATE INDEX ON "user_posts" ("user_id");

CREATE INDEX ON "user_posts" ("post_type");

CREATE INDEX ON "user_posts" ("visibility");

CREATE INDEX ON "user_posts" ("published_at");

CREATE INDEX ON "user_posts" ("user_id", "published_at");

CREATE INDEX ON "post_tags" ("post_id");

CREATE INDEX ON "post_tags" ("tag_id");

CREATE UNIQUE INDEX ON "post_tags" ("post_id", "tag_id");

CREATE INDEX ON "post_likes" ("post_id");

CREATE INDEX ON "post_likes" ("user_id");

CREATE UNIQUE INDEX ON "post_likes" ("post_id", "user_id");

CREATE INDEX ON "post_comments" ("post_id");

CREATE INDEX ON "post_comments" ("user_id");

CREATE INDEX ON "post_comments" ("parent_comment_id");

CREATE INDEX ON "post_comments" ("post_id", "created_at");

CREATE INDEX ON "comment_likes" ("comment_id");

CREATE INDEX ON "comment_likes" ("user_id");

CREATE UNIQUE INDEX ON "comment_likes" ("comment_id", "user_id");

CREATE INDEX ON "groups" ("group_type");

CREATE INDEX ON "groups" ("privacy_level");

CREATE INDEX ON "groups" ("creator_user_id");

CREATE INDEX ON "groups" ("is_active", "member_count");

CREATE INDEX ON "group_members" ("group_id");

CREATE INDEX ON "group_members" ("user_id");

CREATE UNIQUE INDEX ON "group_members" ("group_id", "user_id");

CREATE INDEX ON "group_members" ("user_id", "role");

CREATE INDEX ON "group_tags" ("group_id");

CREATE INDEX ON "group_tags" ("tag_id");

CREATE UNIQUE INDEX ON "group_tags" ("group_id", "tag_id");

CREATE INDEX ON "job_postings" ("employer_user_id");

CREATE INDEX ON "job_postings" ("employment_type");

CREATE INDEX ON "job_postings" ("experience_level");

CREATE INDEX ON "job_postings" ("location");

CREATE INDEX ON "job_postings" ("is_remote");

CREATE INDEX ON "job_postings" ("status");

CREATE INDEX ON "job_postings" ("status", "created_at");

CREATE INDEX ON "job_tags" ("job_id");

CREATE INDEX ON "job_tags" ("tag_id");

CREATE UNIQUE INDEX ON "job_tags" ("job_id", "tag_id");

CREATE INDEX ON "job_applications" ("job_id");

CREATE INDEX ON "job_applications" ("applicant_user_id");

CREATE INDEX ON "job_applications" ("status");

CREATE UNIQUE INDEX ON "job_applications" ("job_id", "applicant_user_id");

CREATE INDEX ON "job_recommendations" ("user_id");

CREATE INDEX ON "job_recommendations" ("job_id");

CREATE INDEX ON "job_recommendations" ("user_id", "recommendation_score");

CREATE UNIQUE INDEX ON "job_recommendations" ("user_id", "job_id");

CREATE INDEX ON "courses" ("difficulty_level");

CREATE INDEX ON "courses" ("is_accredited");

CREATE INDEX ON "courses" ("is_active");

CREATE INDEX ON "courses" ("rating", "enrollment_count");

CREATE INDEX ON "course_tags" ("course_id");

CREATE INDEX ON "course_tags" ("tag_id");

CREATE UNIQUE INDEX ON "course_tags" ("course_id", "tag_id");

CREATE INDEX ON "user_course_enrollments" ("user_id");

CREATE INDEX ON "user_course_enrollments" ("course_id");

CREATE INDEX ON "user_course_enrollments" ("enrollment_status");

CREATE UNIQUE INDEX ON "user_course_enrollments" ("user_id", "course_id");

CREATE INDEX ON "course_recommendations" ("user_id");

CREATE INDEX ON "course_recommendations" ("course_id");

CREATE INDEX ON "course_recommendations" ("user_id", "recommendation_score");

CREATE UNIQUE INDEX ON "course_recommendations" ("user_id", "course_id");

CREATE INDEX ON "conversations" ("conversation_type");

CREATE INDEX ON "conversations" ("last_message_at");

CREATE INDEX ON "conversation_participants" ("conversation_id");

CREATE INDEX ON "conversation_participants" ("user_id");

CREATE UNIQUE INDEX ON "conversation_participants" ("conversation_id", "user_id");

CREATE INDEX ON "messages" ("conversation_id");

CREATE INDEX ON "messages" ("sender_user_id");

CREATE INDEX ON "messages" ("conversation_id", "sent_at");

CREATE INDEX ON "notifications" ("user_id");

CREATE INDEX ON "notifications" ("notification_type");

CREATE INDEX ON "notifications" ("is_read");

CREATE INDEX ON "notifications" ("user_id", "is_read", "created_at");

CREATE INDEX ON "daily_active_users" ("date");

ALTER TABLE "user_profiles" ADD FOREIGN KEY ("user_id") REFERENCES "users" ("id");

ALTER TABLE "user_certifications" ADD FOREIGN KEY ("user_id") REFERENCES "users" ("id");

ALTER TABLE "user_specializations" ADD FOREIGN KEY ("user_id") REFERENCES "users" ("id");

ALTER TABLE "user_specializations" ADD FOREIGN KEY ("specialization_id") REFERENCES "specializations" ("id");

ALTER TABLE "user_skills" ADD FOREIGN KEY ("user_id") REFERENCES "users" ("id");

ALTER TABLE "skill_endorsements" ADD FOREIGN KEY ("skill_id") REFERENCES "user_skills" ("id");

ALTER TABLE "skill_endorsements" ADD FOREIGN KEY ("endorser_user_id") REFERENCES "users" ("id");

ALTER TABLE "content_items" ADD FOREIGN KEY ("source_id") REFERENCES "content_sources" ("id");

ALTER TABLE "content_items" ADD FOREIGN KEY ("author_user_id") REFERENCES "users" ("id");

ALTER TABLE "content_tags" ADD FOREIGN KEY ("content_id") REFERENCES "content_items" ("id");

ALTER TABLE "content_tags" ADD FOREIGN KEY ("tag_id") REFERENCES "tags" ("id");

ALTER TABLE "user_content_interactions" ADD FOREIGN KEY ("user_id") REFERENCES "users" ("id");

ALTER TABLE "user_content_interactions" ADD FOREIGN KEY ("content_id") REFERENCES "content_items" ("id");

ALTER TABLE "user_saved_content" ADD FOREIGN KEY ("user_id") REFERENCES "users" ("id");

ALTER TABLE "user_saved_content" ADD FOREIGN KEY ("content_id") REFERENCES "content_items" ("id");

ALTER TABLE "user_saved_content" ADD FOREIGN KEY ("collection_id") REFERENCES "user_collections" ("id");

ALTER TABLE "user_collections" ADD FOREIGN KEY ("user_id") REFERENCES "users" ("id");

ALTER TABLE "user_interests" ADD FOREIGN KEY ("user_id") REFERENCES "users" ("id");

ALTER TABLE "user_interests" ADD FOREIGN KEY ("tag_id") REFERENCES "tags" ("id");

ALTER TABLE "user_preferences" ADD FOREIGN KEY ("user_id") REFERENCES "users" ("id");

ALTER TABLE "user_feed_history" ADD FOREIGN KEY ("user_id") REFERENCES "users" ("id");

ALTER TABLE "user_feed_history" ADD FOREIGN KEY ("content_id") REFERENCES "content_items" ("id");

ALTER TABLE "user_search_history" ADD FOREIGN KEY ("user_id") REFERENCES "users" ("id");

ALTER TABLE "connections" ADD FOREIGN KEY ("requester_user_id") REFERENCES "users" ("id");

ALTER TABLE "connections" ADD FOREIGN KEY ("receiver_user_id") REFERENCES "users" ("id");

ALTER TABLE "follows" ADD FOREIGN KEY ("follower_user_id") REFERENCES "users" ("id");

ALTER TABLE "follows" ADD FOREIGN KEY ("following_user_id") REFERENCES "users" ("id");

ALTER TABLE "user_posts" ADD FOREIGN KEY ("user_id") REFERENCES "users" ("id");

ALTER TABLE "post_tags" ADD FOREIGN KEY ("post_id") REFERENCES "user_posts" ("id");

ALTER TABLE "post_tags" ADD FOREIGN KEY ("tag_id") REFERENCES "tags" ("id");

ALTER TABLE "post_likes" ADD FOREIGN KEY ("post_id") REFERENCES "user_posts" ("id");

ALTER TABLE "post_likes" ADD FOREIGN KEY ("user_id") REFERENCES "users" ("id");

ALTER TABLE "post_comments" ADD FOREIGN KEY ("post_id") REFERENCES "user_posts" ("id");

ALTER TABLE "post_comments" ADD FOREIGN KEY ("user_id") REFERENCES "users" ("id");

ALTER TABLE "post_comments" ADD FOREIGN KEY ("parent_comment_id") REFERENCES "post_comments" ("id");

ALTER TABLE "comment_likes" ADD FOREIGN KEY ("comment_id") REFERENCES "post_comments" ("id");

ALTER TABLE "comment_likes" ADD FOREIGN KEY ("user_id") REFERENCES "users" ("id");

ALTER TABLE "groups" ADD FOREIGN KEY ("creator_user_id") REFERENCES "users" ("id");

ALTER TABLE "group_members" ADD FOREIGN KEY ("group_id") REFERENCES "groups" ("id");

ALTER TABLE "group_members" ADD FOREIGN KEY ("user_id") REFERENCES "users" ("id");

ALTER TABLE "group_tags" ADD FOREIGN KEY ("group_id") REFERENCES "groups" ("id");

ALTER TABLE "group_tags" ADD FOREIGN KEY ("tag_id") REFERENCES "tags" ("id");

ALTER TABLE "job_postings" ADD FOREIGN KEY ("employer_user_id") REFERENCES "users" ("id");

ALTER TABLE "job_tags" ADD FOREIGN KEY ("job_id") REFERENCES "job_postings" ("id");

ALTER TABLE "job_tags" ADD FOREIGN KEY ("tag_id") REFERENCES "tags" ("id");

ALTER TABLE "job_applications" ADD FOREIGN KEY ("job_id") REFERENCES "job_postings" ("id");

ALTER TABLE "job_applications" ADD FOREIGN KEY ("applicant_user_id") REFERENCES "users" ("id");

ALTER TABLE "job_recommendations" ADD FOREIGN KEY ("user_id") REFERENCES "users" ("id");

ALTER TABLE "job_recommendations" ADD FOREIGN KEY ("job_id") REFERENCES "job_postings" ("id");

ALTER TABLE "course_tags" ADD FOREIGN KEY ("course_id") REFERENCES "courses" ("id");

ALTER TABLE "course_tags" ADD FOREIGN KEY ("tag_id") REFERENCES "tags" ("id");

ALTER TABLE "user_course_enrollments" ADD FOREIGN KEY ("user_id") REFERENCES "users" ("id");

ALTER TABLE "user_course_enrollments" ADD FOREIGN KEY ("course_id") REFERENCES "courses" ("id");

ALTER TABLE "course_recommendations" ADD FOREIGN KEY ("user_id") REFERENCES "users" ("id");

ALTER TABLE "course_recommendations" ADD FOREIGN KEY ("course_id") REFERENCES "courses" ("id");

ALTER TABLE "conversation_participants" ADD FOREIGN KEY ("conversation_id") REFERENCES "conversations" ("id");

ALTER TABLE "conversation_participants" ADD FOREIGN KEY ("user_id") REFERENCES "users" ("id");

ALTER TABLE "messages" ADD FOREIGN KEY ("conversation_id") REFERENCES "conversations" ("id");

ALTER TABLE "messages" ADD FOREIGN KEY ("sender_user_id") REFERENCES "users" ("id");

ALTER TABLE "notifications" ADD FOREIGN KEY ("user_id") REFERENCES "users" ("id");

ALTER TABLE "notifications" ADD FOREIGN KEY ("actor_user_id") REFERENCES "users" ("id");

ALTER TABLE "user_engagement_metrics" ADD FOREIGN KEY ("user_id") REFERENCES "users" ("id");

ALTER TABLE "content_performance_metrics" ADD FOREIGN KEY ("content_id") REFERENCES "content_items" ("id");
