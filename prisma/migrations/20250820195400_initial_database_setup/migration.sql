-- CreateEnum
CREATE TYPE "public"."EnumAddressesKind" AS ENUM ('HOME', 'REPATRIATION', 'CURRENT', 'BRANCH', 'OTHER');

-- CreateEnum
CREATE TYPE "public"."EnumContactMethodsType" AS ENUM ('MOBILE', 'WHATSAPP', 'LANDLINE', 'ACCOUNT_EMAIL', 'BACKUP_EMAIL', 'WEBSITE');

-- CreateEnum
CREATE TYPE "public"."EnumContactMethodsVerificationMethod" AS ENUM ('SMS', 'WHATSAPP', 'EMAIL', 'NONE');

-- CreateEnum
CREATE TYPE "public"."EnumContactMethodsVerificationStatus" AS ENUM ('NOT_APPLICABLE', 'PENDING', 'CODE_SENT', 'VERIFIED', 'EXPIRED', 'FAILED', 'REVOKED');

-- CreateEnum
CREATE TYPE "public"."EnumLanguagesSpokenLevel" AS ENUM ('NATIVE', 'A1', 'A2', 'B1', 'B2', 'C1', 'C2');

-- CreateEnum
CREATE TYPE "public"."EnumEngagementOpportunitiesAudience" AS ENUM ('VOLUNTEER', 'DONATION', 'AWARENESS', 'ONBOARD_COLLABORATION', 'CORPORATE', 'CITIZEN_SCIENCE');

-- CreateEnum
CREATE TYPE "public"."EnumIndustryCertificationsStatus" AS ENUM ('VALID', 'EXPIRES_SOON', 'EXPIRED');

-- CreateEnum
CREATE TYPE "public"."EnumOrgResourcesKind" AS ENUM ('IMAGE', 'VIDEO', 'DOCUMENT');

-- CreateEnum
CREATE TYPE "public"."EnumPartiesPartyType" AS ENUM ('PERSON', 'ORGANIZATION');

-- CreateEnum
CREATE TYPE "public"."EnumPartyVesselsRelation" AS ENUM ('OWNER', 'PREVIOUS_OWNER', 'MANAGER');

-- CreateEnum
CREATE TYPE "public"."EnumPersonsRole" AS ENUM ('YACHT_OWNER', 'CAPTAIN', 'CREW', 'CHARTER_GUEST', 'YACHT_MANAGER');

-- CreateEnum
CREATE TYPE "public"."EnumSubstanceTestsTestType" AS ENUM ('ALCOHOL', 'DRUG');

-- CreateEnum
CREATE TYPE "public"."EquipmentCategory" AS ENUM ('INTERIOR', 'EXTERIOR', 'TOYS', 'TENDERS', 'SAFETY', 'ACCESSIBILITY');

-- CreateEnum
CREATE TYPE "public"."EnumWellnessProfilesProfileType" AS ENUM ('INDIVIDUAL', 'CLINIC', 'ORGANIZATION');

-- CreateEnum
CREATE TYPE "public"."EnumWellnessCredentialsExpComplianceKey" AS ENUM ('CERTIFICATIONS', 'ACCREDITATION', 'YEARS_EXPERIENCE', 'PARTNERSHIPS_AFFILIATIONS');

-- CreateEnum
CREATE TYPE "public"."EnumWellnessCoursesCourseType" AS ENUM ('SERVICE_PROGRAM', 'INFORMATIONAL_ARTICLE');

-- CreateTable
CREATE TABLE "public"."Accounts" (
    "id" UUID NOT NULL,
    "email" TEXT NOT NULL,
    "password_hash" TEXT NOT NULL,
    "is_active" BOOLEAN NOT NULL,
    "created_at" TIMESTAMP(3) NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "Accounts_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "public"."AdditionalCertifications" (
    "id" UUID NOT NULL,
    "party_id" UUID NOT NULL,
    "name" TEXT NOT NULL,
    "training_center" TEXT NOT NULL,
    "issuing_country" TEXT NOT NULL,
    "number" TEXT NOT NULL,
    "issue_date" DATE NOT NULL,
    "expiry_date" DATE NOT NULL,
    "file_id" UUID NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "AdditionalCertifications_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "public"."AdditionalSkills" (
    "id" UUID NOT NULL,
    "party_id" UUID NOT NULL,
    "name" TEXT NOT NULL,
    "training_center" TEXT NOT NULL,
    "issuing_country" TEXT NOT NULL,
    "number" TEXT NOT NULL,
    "issue_date" DATE NOT NULL,
    "expiry_date" DATE NOT NULL,
    "file_id" UUID NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "AdditionalSkills_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "public"."AdditionalTrainings" (
    "id" UUID NOT NULL,
    "party_id" UUID NOT NULL,
    "name" TEXT NOT NULL,
    "training_center" TEXT NOT NULL,
    "issuing_country" TEXT NOT NULL,
    "number" TEXT NOT NULL,
    "issue_date" DATE NOT NULL,
    "expiry_date" DATE NOT NULL,
    "file_id" UUID NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "AdditionalTrainings_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "public"."Addresses" (
    "id" UUID NOT NULL,
    "party_id" UUID NOT NULL,
    "kind" "public"."EnumAddressesKind" NOT NULL,
    "country" TEXT NOT NULL,
    "city" TEXT NOT NULL,
    "line1" TEXT NOT NULL,
    "line2" TEXT NOT NULL,
    "postal_code" TEXT NOT NULL,
    "google_pin" TEXT NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "Addresses_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "public"."Allergies" (
    "id" UUID NOT NULL,
    "party_id" UUID NOT NULL,
    "description" TEXT NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "Allergies_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "public"."Appraisals" (
    "id" UUID NOT NULL,
    "party_id" UUID NOT NULL,
    "company_name" TEXT NOT NULL,
    "description" TEXT NOT NULL,
    "issue_date" DATE NOT NULL,
    "file_id" UUID NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "Appraisals_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "public"."BoatLicenses" (
    "id" UUID NOT NULL,
    "party_id" UUID NOT NULL,
    "issuing_country" TEXT NOT NULL,
    "license_type" TEXT NOT NULL,
    "number" TEXT NOT NULL,
    "category_class" TEXT NOT NULL,
    "issue_date" DATE NOT NULL,
    "has_expiration" BOOLEAN NOT NULL,
    "expiry_date" DATE NOT NULL,
    "file_id" UUID NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "BoatLicenses_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "public"."CharterGuestProfiles" (
    "party_id" UUID NOT NULL,
    "previous_charters_count" INTEGER NOT NULL,
    "previous_destinations" TEXT[],
    "boating_experience_level" TEXT NOT NULL,
    "operated_vessel_before" BOOLEAN NOT NULL,
    "licenses_held" TEXT[],
    "comfort_level_at_sea" TEXT NOT NULL,
    "chartered_before" BOOLEAN NOT NULL,
    "nb_previous_charters" INTEGER NOT NULL,
    "Onboard" TEXT NOT NULL,
    "preferred_charter_style" TEXT[],
    "privacy_social_balance" TEXT NOT NULL,
    "entertainment_focus" TEXT[],
    "Accommodation" TEXT NOT NULL,
    "cabin_preference" TEXT NOT NULL,
    "bed_type_preference" TEXT NOT NULL,
    "ensuite_bathrooms" BOOLEAN NOT NULL,
    "deck_preferences" TEXT NOT NULL,
    "Water" TEXT NOT NULL,
    "water_sports_toys" TEXT[],
    "Culinary" TEXT NOT NULL,
    "cuisine_types" TEXT[],
    "dietary_accommodations" TEXT[],
    "dining_style" TEXT[],
    "alcohol_preferences" TEXT[],
    "Wellness" TEXT NOT NULL,
    "spa_treatments" BOOLEAN NOT NULL,
    "yoga_pilates_instructor" BOOLEAN NOT NULL,
    "personal_trainer" BOOLEAN NOT NULL,
    "wellness_retreat_style" BOOLEAN NOT NULL,
    "Accessibility" TEXT NOT NULL,
    "accessibility_needs" TEXT[],
    "Amenities" TEXT NOT NULL,
    "amenities" TEXT[],
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "CharterGuestProfiles_pkey" PRIMARY KEY ("party_id")
);

-- CreateTable
CREATE TABLE "public"."ContactMethods" (
    "id" UUID NOT NULL,
    "party_id" UUID NOT NULL,
    "type" "public"."EnumContactMethodsType" NOT NULL,
    "value" TEXT NOT NULL,
    "is_primary" BOOLEAN NOT NULL,
    "verification_method" "public"."EnumContactMethodsVerificationMethod" NOT NULL,
    "verification_status" "public"."EnumContactMethodsVerificationStatus" NOT NULL,
    "verification_sent_at" TIMESTAMP(3) NOT NULL,
    "verified_at" TIMESTAMP(3) NOT NULL,
    "verification_token_hash" TEXT NOT NULL,
    "verification_expires_at" TIMESTAMP(3) NOT NULL,
    "verification_provider_meta" JSONB NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "ContactMethods_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "public"."Courses" (
    "id" UUID NOT NULL,
    "educator_id" UUID NOT NULL,
    "name" TEXT NOT NULL,
    "code" TEXT NOT NULL,
    "category" TEXT NOT NULL,
    "format" TEXT NOT NULL,
    "languages" TEXT[],
    "price" DECIMAL NOT NULL,
    "tax" DECIMAL NOT NULL,
    "duration" TEXT NOT NULL,
    "start_date" TIMESTAMP(3) NOT NULL,
    "end_date" TIMESTAMP(3) NOT NULL,
    "capacity" INTEGER NOT NULL,
    "description" TEXT NOT NULL,
    "prerequisites" TEXT NOT NULL,
    "includes" TEXT[],
    "excludes" TEXT[],
    "certs_issued" TEXT[],
    "cancel_name" TEXT NOT NULL,
    "cancel_description" TEXT NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "Courses_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "public"."CourseMedia" (
    "id" UUID NOT NULL,
    "course_id" UUID NOT NULL,
    "kind" TEXT NOT NULL,
    "file_id" UUID NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "CourseMedia_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "public"."CrewWelfareProfiles" (
    "org_id" UUID NOT NULL,
    "mission_statement" TEXT NOT NULL,
    "industry_category" TEXT NOT NULL,
    "subcategory" TEXT NOT NULL,
    "years_operation" INTEGER NOT NULL,
    "crew_supported_annually" INTEGER NOT NULL,
    "awards_recognitions" TEXT[],
    "services_offered" TEXT[],
    "specialization_area" TEXT[],
    "regions_served" TEXT[],
    "service_delivery_format" TEXT[],
    "target_audience" TEXT[],
    "languages" TEXT[],
    "qualifications_certifications" TEXT NOT NULL,
    "accreditation" TEXT NOT NULL,
    "partnerships_affiliations" TEXT NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "CrewWelfareProfiles_pkey" PRIMARY KEY ("org_id")
);

-- CreateTable
CREATE TABLE "public"."CriminalRecords" (
    "id" UUID NOT NULL,
    "party_id" UUID NOT NULL,
    "issuing_country" TEXT NOT NULL,
    "issue_date" DATE NOT NULL,
    "file_id" UUID NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "CriminalRecords_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "public"."DocumentFiles" (
    "id" UUID NOT NULL,
    "storage_key" TEXT NOT NULL,
    "original_name" TEXT NOT NULL,
    "mime_type" TEXT NOT NULL,
    "size_bytes" BIGINT NOT NULL,
    "uploaded_by" UUID NOT NULL,
    "uploaded_at" TIMESTAMP(3) NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "DocumentFiles_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "public"."FoodPreferencesDropDown" (
    "id" UUID NOT NULL,
    "name" TEXT NOT NULL,

    CONSTRAINT "FoodPreferencesDropDown_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "public"."DietPreferencesDropDown" (
    "id" UUID NOT NULL,
    "name" TEXT NOT NULL,

    CONSTRAINT "DietPreferencesDropDown_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "public"."EcdisTrainings" (
    "id" UUID NOT NULL,
    "party_id" UUID NOT NULL,
    "training" TEXT NOT NULL,
    "training_center" TEXT NOT NULL,
    "issuing_country" TEXT NOT NULL,
    "number" TEXT NOT NULL,
    "issue_date" DATE NOT NULL,
    "expiry_date" DATE NOT NULL,
    "file_id" UUID NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "EcdisTrainings_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "public"."EducationRecords" (
    "id" UUID NOT NULL,
    "party_id" UUID NOT NULL,
    "school" TEXT NOT NULL,
    "subject" TEXT NOT NULL,
    "country" TEXT NOT NULL,
    "city" TEXT NOT NULL,
    "degree" TEXT NOT NULL,
    "final_grade" TEXT NOT NULL,
    "start_date" DATE NOT NULL,
    "end_date" DATE NOT NULL,
    "file_id" UUID NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "EducationRecords_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "public"."EmergencyContacts" (
    "id" UUID NOT NULL,
    "party_id" UUID NOT NULL,
    "contact_first_name" TEXT NOT NULL,
    "contact_last_name" TEXT NOT NULL,
    "relationship" TEXT NOT NULL,
    "phone" TEXT NOT NULL,
    "email" TEXT NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "EmergencyContacts_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "public"."Endorsements" (
    "id" UUID NOT NULL,
    "party_id" UUID NOT NULL,
    "not_issued_separately" BOOLEAN NOT NULL,
    "type" TEXT NOT NULL,
    "issuing_country" TEXT NOT NULL,
    "number" TEXT NOT NULL,
    "capacity" TEXT NOT NULL,
    "stcw_regulation" TEXT NOT NULL,
    "issue_date" DATE NOT NULL,
    "expiry_date" DATE NOT NULL,
    "file_id" UUID NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "Endorsements_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "public"."EngagementAudiences" (
    "slug" TEXT NOT NULL,
    "label" TEXT NOT NULL,
    "active" BOOLEAN NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "EngagementAudiences_pkey" PRIMARY KEY ("slug")
);

-- CreateTable
CREATE TABLE "public"."EngagementOptionI18n" (
    "option_id" UUID NOT NULL,
    "locale" TEXT NOT NULL,
    "label" TEXT NOT NULL,
    "description" TEXT NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "EngagementOptionI18n_pkey" PRIMARY KEY ("locale")
);

-- CreateTable
CREATE TABLE "public"."EngagementOptions" (
    "id" UUID NOT NULL,
    "template_id" UUID NOT NULL,
    "slug" TEXT NOT NULL,
    "sort_order" INTEGER NOT NULL,
    "is_active" BOOLEAN NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "EngagementOptions_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "public"."EngagementPreferences" (
    "party_id" UUID NOT NULL,
    "question" TEXT NOT NULL,
    "answer" TEXT NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "EngagementPreferences_pkey" PRIMARY KEY ("party_id")
);

-- CreateTable
CREATE TABLE "public"."EngagementTemplates" (
    "id" UUID NOT NULL,
    "audience_slug" TEXT NOT NULL,
    "version" INTEGER NOT NULL,
    "title" TEXT NOT NULL,
    "description" TEXT NOT NULL,
    "is_active" BOOLEAN NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "EngagementTemplates_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "public"."FoodPreferences" (
    "id" UUID NOT NULL,
    "party_id" UUID NOT NULL,
    "food_pref_id" TEXT NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "FoodPreferences_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "public"."DietPreferences" (
    "id" UUID NOT NULL,
    "party_id" UUID NOT NULL,
    "diet_pref_id" TEXT NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "DietPreferences_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "public"."GeneralOperatorCertificates" (
    "id" UUID NOT NULL,
    "party_id" UUID NOT NULL,
    "not_issued_separately" BOOLEAN NOT NULL,
    "issuing_country" TEXT NOT NULL,
    "number" TEXT NOT NULL,
    "capacity" TEXT NOT NULL,
    "stcw_regulation" TEXT NOT NULL,
    "issue_date" DATE NOT NULL,
    "expiry_date" DATE NOT NULL,
    "file_id" UUID NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "GeneralOperatorCertificates_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "public"."IdentityDocuments" (
    "id" UUID NOT NULL,
    "party_id" UUID NOT NULL,
    "issuing_country" TEXT NOT NULL,
    "document_type" TEXT NOT NULL,
    "number" TEXT NOT NULL,
    "issue_date" DATE NOT NULL,
    "expiry_date" DATE NOT NULL,
    "biometric" BOOLEAN NOT NULL,
    "file_id" UUID NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "IdentityDocuments_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "public"."JobPreferences" (
    "party_id" UUID NOT NULL,
    "current_rank" TEXT NOT NULL,
    "alternate_rank" TEXT NOT NULL,
    "preferred_vessel_type" TEXT NOT NULL,
    "alternate_vessel_type" TEXT NOT NULL,
    "availability" TEXT NOT NULL,
    "preferred_contract_type" TEXT NOT NULL,
    "preferred_vessel_activity" TEXT NOT NULL,
    "preferred_flag_state" TEXT NOT NULL,
    "min_time_onboard" TEXT NOT NULL,
    "max_time_onboard" TEXT NOT NULL,
    "min_time_home" TEXT NOT NULL,
    "max_time_home" TEXT NOT NULL,
    "expected_daily_from" DECIMAL NOT NULL,
    "expected_daily_to" DECIMAL NOT NULL,
    "expected_monthly_from" DECIMAL NOT NULL,
    "expected_monthly_to" DECIMAL NOT NULL,
    "expected_voyage_from" DECIMAL NOT NULL,
    "expected_voyage_to" DECIMAL NOT NULL,
    "salary_currency" TEXT NOT NULL,
    "preferred_nav_area" TEXT NOT NULL,
    "area_exclusions" TEXT[],
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "JobPreferences_pkey" PRIMARY KEY ("party_id")
);

-- CreateTable
CREATE TABLE "public"."KnowledgeTests" (
    "id" UUID NOT NULL,
    "party_id" UUID NOT NULL,
    "capacity" TEXT NOT NULL,
    "level" TEXT NOT NULL,
    "training_center" TEXT NOT NULL,
    "test_type" TEXT NOT NULL,
    "result" TEXT NOT NULL,
    "issuing_country" TEXT NOT NULL,
    "number" TEXT NOT NULL,
    "stcw_regulation" TEXT NOT NULL,
    "issue_date" DATE NOT NULL,
    "expiry_date" DATE NOT NULL,
    "file_id" UUID NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "KnowledgeTests_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "public"."Languages" (
    "code" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "Languages_pkey" PRIMARY KEY ("code")
);

-- CreateTable
CREATE TABLE "public"."LanguagesSpoken" (
    "id" UUID NOT NULL,
    "party_id" UUID NOT NULL,
    "lang_code" TEXT NOT NULL,
    "level" "public"."EnumLanguagesSpokenLevel" NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "LanguagesSpoken_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "public"."Lifestyle" (
    "party_id" UUID NOT NULL,
    "smokes" BOOLEAN NOT NULL,
    "drinks_alcohol" BOOLEAN NOT NULL,
    "uses_drugs" BOOLEAN NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "Lifestyle_pkey" PRIMARY KEY ("party_id")
);

-- CreateTable
CREATE TABLE "public"."MarineWelfareProfiles" (
    "org_id" UUID NOT NULL,
    "mission_statement" TEXT NOT NULL,
    "industry_category" TEXT NOT NULL,
    "subcategory" TEXT NOT NULL,
    "focus_areas" TEXT[],
    "programs_services" TEXT[],
    "regions_activity" TEXT[],
    "engagement_formats" TEXT[],
    "target_audience" TEXT[],
    "languages" TEXT[],
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "MarineWelfareProfiles_pkey" PRIMARY KEY ("org_id")
);

-- CreateTable
CREATE TABLE "public"."MedicalFitness" (
    "id" UUID NOT NULL,
    "party_id" UUID NOT NULL,
    "type" TEXT NOT NULL,
    "number" TEXT NOT NULL,
    "issuing_country" TEXT NOT NULL,
    "issuing_city" TEXT NOT NULL,
    "medical_center" TEXT NOT NULL,
    "issue_date" DATE NOT NULL,
    "expiry_date" DATE NOT NULL,
    "file_id" UUID NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "MedicalFitness_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "public"."Organizations" (
    "party_id" UUID NOT NULL,
    "legal_name" TEXT NOT NULL,
    "tagline" TEXT NOT NULL,
    "description" TEXT NOT NULL,
    "year_established" INTEGER NOT NULL,
    "hq_country" TEXT NOT NULL,
    "logo_url" TEXT NOT NULL,
    "cover_photo_url" TEXT NOT NULL,
    "supplierProfilesId" UUID NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "Organizations_pkey" PRIMARY KEY ("party_id")
);

-- CreateTable
CREATE TABLE "public"."EngagementOpportunities" (
    "id" UUID NOT NULL,
    "org_id" UUID NOT NULL,
    "audience" "public"."EnumEngagementOpportunitiesAudience" NOT NULL,
    "template_version" INTEGER NOT NULL,
    "answer" BOOLEAN NOT NULL,
    "answer_text" TEXT NOT NULL,
    "file_id" UUID NOT NULL,
    "created_at" TIMESTAMP(3) NOT NULL,
    "updated_at" TIMESTAMP(3) NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "EngagementOpportunities_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "public"."SupplierProfiles" (
    "id" UUID NOT NULL,
    "org_id" UUID NOT NULL,
    "industry_category" TEXT NOT NULL,
    "subcategory" TEXT NOT NULL,
    "business_type" TEXT NOT NULL,
    "emergency_service_24_7" BOOLEAN NOT NULL,
    "brands_represented" TEXT[],
    "vessel_types_served" TEXT[],
    "typical_client_type" TEXT NOT NULL,
    "min_vessel_size" TEXT NOT NULL,
    "max_vessel_size" TEXT NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "SupplierProfiles_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "public"."InsuranceCertificates" (
    "id" UUID NOT NULL,
    "supplier_id" UUID NOT NULL,
    "policy_type" TEXT NOT NULL,
    "insurer_underwriter" TEXT NOT NULL,
    "broker" TEXT NOT NULL,
    "policy_number" TEXT NOT NULL,
    "named_insured_legal_entity" TEXT NOT NULL,
    "additional_insureds" TEXT[],
    "coverage_territories" TEXT[],
    "organizationsParty_id" UUID,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "InsuranceCertificates_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "public"."IndustryCertifications" (
    "id" UUID NOT NULL,
    "supplier_id" UUID NOT NULL,
    "certification_name" TEXT NOT NULL,
    "issuing_authority" TEXT NOT NULL,
    "certification_level" TEXT NOT NULL,
    "issue_date" DATE NOT NULL,
    "expiration_date" DATE NOT NULL,
    "certification_id_number" TEXT NOT NULL,
    "upload_certification_file" TEXT NOT NULL,
    "status" "public"."EnumIndustryCertificationsStatus" NOT NULL,
    "organizationsParty_id" UUID,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "IndustryCertifications_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "public"."Branches" (
    "id" UUID NOT NULL,
    "org_id" UUID NOT NULL,
    "name" TEXT NOT NULL,
    "country" TEXT NOT NULL,
    "city" TEXT NOT NULL,
    "google_pin" TEXT NOT NULL,
    "contact_phone" TEXT NOT NULL,
    "contact_email" TEXT NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "Branches_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "public"."SupplierServices" (
    "id" UUID NOT NULL,
    "org_id" UUID NOT NULL,
    "name" TEXT NOT NULL,
    "details" JSONB NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "SupplierServices_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "public"."SupplierProducts" (
    "id" UUID NOT NULL,
    "org_id" UUID NOT NULL,
    "name" TEXT NOT NULL,
    "brand" TEXT NOT NULL,
    "details" JSONB NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "SupplierProducts_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "public"."EducatorProfiles" (
    "id" UUID NOT NULL,
    "org_id" UUID NOT NULL,
    "profile_type" TEXT NOT NULL,
    "institution_name" TEXT NOT NULL,
    "first_name" TEXT NOT NULL,
    "last_name" TEXT NOT NULL,
    "training_areas" TEXT[],
    "certs_issuable" TEXT[],
    "teaching_languages" TEXT[],
    "learning_formats" TEXT[],
    "regions_served" TEXT[],
    "typical_client_type" TEXT[],
    "vessel_types_served" TEXT[],
    "min_group_size" INTEGER NOT NULL,
    "max_group_size" INTEGER NOT NULL,
    "years_experience_training" INTEGER NOT NULL,
    "instructor_qualifications" TEXT[],
    "institution_accreditations" TEXT[],
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "EducatorProfiles_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "public"."EducatorPartnerAffiliations" (
    "id" UUID NOT NULL,
    "role" TEXT NOT NULL,
    "partner_url" TEXT NOT NULL,
    "educator_id" UUID NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "EducatorPartnerAffiliations_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "public"."Testimonials" (
    "id" UUID NOT NULL,
    "org_id" UUID NOT NULL,
    "title" TEXT NOT NULL,
    "story" TEXT NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "Testimonials_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "public"."ClientTestimonials" (
    "id" UUID NOT NULL,
    "org_id" UUID NOT NULL,
    "client_name" TEXT NOT NULL,
    "date" TIMESTAMP(3) NOT NULL,
    "story" TEXT NOT NULL,
    "rating" TEXT NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "ClientTestimonials_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "public"."OpeningHours" (
    "id" UUID NOT NULL,
    "org_id" UUID NOT NULL,
    "day_of_week" TEXT NOT NULL,
    "opens_at" TIMESTAMP(3) NOT NULL,
    "closes_at" TIMESTAMP(3) NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "OpeningHours_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "public"."OrgServices" (
    "id" UUID NOT NULL,
    "org_id" UUID NOT NULL,
    "name" TEXT NOT NULL,
    "category" TEXT NOT NULL,
    "delivery_format" TEXT NOT NULL,
    "target_audience" TEXT NOT NULL,
    "regions_served" TEXT[],
    "vessel_types" TEXT[],
    "details" JSONB NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "OrgServices_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "public"."OrgAcceptedPaymentMethod" (
    "org_id" UUID NOT NULL,
    "payment_method" TEXT NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "OrgAcceptedPaymentMethod_pkey" PRIMARY KEY ("org_id")
);

-- CreateTable
CREATE TABLE "public"."OrgImpact" (
    "org_id" UUID NOT NULL,
    "years_operation" INTEGER NOT NULL,
    "annual_metrics" JSONB NOT NULL,
    "awards" TEXT[],
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "OrgImpact_pkey" PRIMARY KEY ("org_id")
);

-- CreateTable
CREATE TABLE "public"."OrgResources" (
    "id" UUID NOT NULL,
    "org_id" UUID NOT NULL,
    "title" TEXT NOT NULL,
    "kind" "public"."EnumOrgResourcesKind" NOT NULL,
    "file_id" UUID NOT NULL,
    "url" TEXT NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "OrgResources_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "public"."OrgCompliance" (
    "org_id" UUID NOT NULL,
    "hse_policies" TEXT NOT NULL,
    "safeguarding_policies" TEXT NOT NULL,
    "data_research_notes" TEXT NOT NULL,
    "scientific_permits" TEXT[],
    "hse_file_id" UUID NOT NULL,
    "safeguarding_file_id" UUID NOT NULL,
    "data_research_file_id" UUID NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "OrgCompliance_pkey" PRIMARY KEY ("org_id")
);

-- CreateTable
CREATE TABLE "public"."Parties" (
    "id" UUID NOT NULL,
    "party_type" "public"."EnumPartiesPartyType" NOT NULL,
    "account_id" UUID NOT NULL,
    "display_name" TEXT NOT NULL,
    "created_at" TIMESTAMP(3) NOT NULL,
    "updated_at" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "Parties_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "public"."PartyVessels" (
    "id" UUID NOT NULL,
    "party_id" UUID NOT NULL,
    "vessel_id" UUID NOT NULL,
    "relation" "public"."EnumPartyVesselsRelation" NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "PartyVessels_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "public"."PersonProfessionalStatus" (
    "party_id" UUID NOT NULL,
    "occupation" TEXT NOT NULL,
    "industry_background" TEXT NOT NULL,
    "primary_company_name" TEXT NOT NULL,
    "country_of_incorporation" TEXT NOT NULL,
    "vat_tax_id" TEXT NOT NULL,
    "entity_linkedin" TEXT NOT NULL,
    "entity_website_url" TEXT NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "PersonProfessionalStatus_pkey" PRIMARY KEY ("party_id")
);

-- CreateTable
CREATE TABLE "public"."Persons" (
    "id" UUID NOT NULL,
    "party_id" UUID NOT NULL,
    "first_name" TEXT NOT NULL,
    "middle_name" TEXT NOT NULL,
    "last_name" TEXT NOT NULL,
    "bio" TEXT NOT NULL,
    "sex" TEXT NOT NULL,
    "date_of_birth" DATE NOT NULL,
    "country_of_birth" TEXT NOT NULL,
    "city_of_birth" TEXT NOT NULL,
    "primary_nationality" TEXT NOT NULL,
    "secondary_nationality" TEXT NOT NULL,
    "marital_status" TEXT NOT NULL,
    "number_of_children" INTEGER NOT NULL,
    "children_age_range" TEXT NOT NULL,
    "religion" TEXT NOT NULL,
    "profile_photo_url" TEXT NOT NULL,
    "cover_photo_url" TEXT NOT NULL,
    "current_location" TEXT NOT NULL,
    "home_address" TEXT NOT NULL,
    "role" "public"."EnumPersonsRole" NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "Persons_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "public"."ProfessionalRefs" (
    "id" UUID NOT NULL,
    "person_id" UUID NOT NULL,
    "name" TEXT NOT NULL,
    "role" TEXT NOT NULL,
    "company" TEXT NOT NULL,
    "email" TEXT NOT NULL,
    "phone" TEXT NOT NULL,
    "file_id" UUID NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "ProfessionalRefs_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "public"."SeagoingExperiences" (
    "id" UUID NOT NULL,
    "party_id" UUID NOT NULL,
    "vessel_id" UUID NOT NULL,
    "imo_number" TEXT NOT NULL,
    "vessel_name" TEXT NOT NULL,
    "rank" TEXT NOT NULL,
    "certificate_no" TEXT NOT NULL,
    "salary_monthly" DECIMAL NOT NULL,
    "currency" TEXT NOT NULL,
    "embark_date" DATE NOT NULL,
    "disembark_date" DATE NOT NULL,
    "net_seagoing_days" INTEGER NOT NULL,
    "ecdis" BOOLEAN NOT NULL,
    "gearless" BOOLEAN NOT NULL,
    "inert_gas_system" BOOLEAN NOT NULL,
    "pump_type" TEXT NOT NULL,
    "crew_manager" TEXT NOT NULL,
    "technical_manager" TEXT NOT NULL,
    "operator" TEXT NOT NULL,
    "vessel_type" TEXT NOT NULL,
    "vessel_comm_spec" TEXT NOT NULL,
    "vessel_design_spec" TEXT NOT NULL,
    "year_of_build" INTEGER NOT NULL,
    "flag_state" TEXT NOT NULL,
    "class_society" TEXT NOT NULL,
    "grt" DECIMAL NOT NULL,
    "dwt" DECIMAL NOT NULL,
    "teu" INTEGER NOT NULL,
    "main_engine_maker" TEXT NOT NULL,
    "main_engine_model" TEXT NOT NULL,
    "number_of_cars" INTEGER NOT NULL,
    "gas_capacity" DECIMAL NOT NULL,
    "crane_swl" DECIMAL NOT NULL,
    "crude_oil_washing" BOOLEAN NOT NULL,
    "bollard_pull" DECIMAL NOT NULL,
    "passenger_capacity" INTEGER NOT NULL,
    "propeller_type" TEXT NOT NULL,
    "ballast_treatment_system" TEXT NOT NULL,
    "ballast_mgmt_method" TEXT NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "SeagoingExperiences_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "public"."SeamanBook" (
    "id" UUID NOT NULL,
    "party_id" UUID NOT NULL,
    "flag_state" TEXT NOT NULL,
    "number" TEXT NOT NULL,
    "issue_date" DATE NOT NULL,
    "has_expiration" BOOLEAN NOT NULL,
    "expiry_date" DATE NOT NULL,
    "file_id" UUID NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "SeamanBook_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "public"."SocialLinks" (
    "id" UUID NOT NULL,
    "party_id" UUID NOT NULL,
    "platform" TEXT NOT NULL,
    "url" TEXT NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "SocialLinks_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "public"."StcwCertificates" (
    "id" UUID NOT NULL,
    "party_id" UUID NOT NULL,
    "certificate_type" TEXT NOT NULL,
    "issuing_country" TEXT NOT NULL,
    "number" TEXT NOT NULL,
    "capacity" TEXT NOT NULL,
    "stcw_regulation" TEXT NOT NULL,
    "area_limitation" TEXT NOT NULL,
    "other_limitation" TEXT NOT NULL,
    "issue_date" DATE NOT NULL,
    "expiry_date" DATE NOT NULL,
    "file_id" UUID NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "StcwCertificates_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "public"."StcwTrainings" (
    "id" UUID NOT NULL,
    "party_id" UUID NOT NULL,
    "training" TEXT NOT NULL,
    "issuing_country" TEXT NOT NULL,
    "number" TEXT NOT NULL,
    "issue_date" DATE NOT NULL,
    "expiry_date" DATE NOT NULL,
    "file_id" UUID NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "StcwTrainings_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "public"."SubstanceTests" (
    "id" UUID NOT NULL,
    "party_id" UUID NOT NULL,
    "test_type" "public"."EnumSubstanceTestsTestType" NOT NULL,
    "taken" BOOLEAN NOT NULL,
    "number" TEXT NOT NULL,
    "issuing_country" TEXT NOT NULL,
    "issuing_city" TEXT NOT NULL,
    "test_center" TEXT NOT NULL,
    "issue_date" DATE NOT NULL,
    "expiry_date" DATE NOT NULL,
    "file_id" UUID NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "SubstanceTests_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "public"."Vaccinations" (
    "id" UUID NOT NULL,
    "party_id" UUID NOT NULL,
    "vaccine_type" TEXT NOT NULL,
    "country" TEXT NOT NULL,
    "center" TEXT NOT NULL,
    "vaccination_date" DATE NOT NULL,
    "expiry_date" DATE NOT NULL,
    "file_id" UUID NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "Vaccinations_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "public"."Vessels" (
    "id" UUID NOT NULL,
    "name" TEXT NOT NULL,
    "builder" TEXT NOT NULL,
    "model" TEXT NOT NULL,
    "year_of_build" INTEGER NOT NULL,
    "yacht_type" TEXT NOT NULL,
    "yacht_subtype" TEXT NOT NULL,
    "flag_state" TEXT NOT NULL,
    "imo_number" TEXT NOT NULL,
    "mmsi_number" TEXT NOT NULL,
    "loa_m" DECIMAL NOT NULL,
    "beam_m" DECIMAL NOT NULL,
    "draft_m" DECIMAL NOT NULL,
    "gross_tonnage" DECIMAL NOT NULL,
    "hull_material" TEXT NOT NULL,
    "superstructure_material" TEXT NOT NULL,
    "fuel_capacity_l" INTEGER NOT NULL,
    "water_capacity_l" INTEGER NOT NULL,
    "guest_cabins" INTEGER NOT NULL,
    "guest_wc" INTEGER NOT NULL,
    "guest_cap_sleep" INTEGER NOT NULL,
    "guest_cap_cruise" INTEGER NOT NULL,
    "crew_cabins" INTEGER NOT NULL,
    "crew_capacity" INTEGER NOT NULL,
    "crew_structure" JSONB NOT NULL,
    "vesselDescriptionsVessel_id" UUID NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "Vessels_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "public"."VesselRefitYears" (
    "id" UUID NOT NULL,
    "vessel_id" UUID NOT NULL,
    "year" INTEGER NOT NULL,
    "description" TEXT NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "VesselRefitYears_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "public"."VesselMedia" (
    "id" UUID NOT NULL,
    "vessel_id" UUID NOT NULL,
    "kind" TEXT NOT NULL,
    "file_id" UUID NOT NULL,
    "title" TEXT NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "VesselMedia_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "public"."VesselLegalCerts" (
    "vessel_id" UUID NOT NULL,
    "commercial_registration" BOOLEAN NOT NULL,
    "compliance_certificate" TEXT NOT NULL,
    "expiry_date" DATE NOT NULL,
    "file_id" UUID NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "VesselLegalCerts_pkey" PRIMARY KEY ("vessel_id")
);

-- CreateTable
CREATE TABLE "public"."VesselGuestCabinsConfigs" (
    "id" UUID NOT NULL,
    "vessel_id" UUID NOT NULL,
    "cabin_number" INTEGER NOT NULL,
    "cabin_type" TEXT NOT NULL,
    "bed_type" TEXT NOT NULL,
    "ensuite_bathroom" BOOLEAN NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "VesselGuestCabinsConfigs_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "public"."EquipmentTypes" (
    "id" UUID NOT NULL,
    "category" "public"."EquipmentCategory" NOT NULL,
    "name" TEXT NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "EquipmentTypes_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "public"."VesselEquipment" (
    "id" UUID NOT NULL,
    "vessel_id" UUID NOT NULL,
    "equipment_type_id" UUID NOT NULL,
    "details" JSONB,
    "installed_at" TIMESTAMP(3),
    "notes" TEXT,
    "vesselsId" UUID,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "VesselEquipment_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "public"."VesselEngines" (
    "id" UUID NOT NULL,
    "vessel_id" UUID NOT NULL,
    "make" TEXT NOT NULL,
    "model" TEXT NOT NULL,
    "horse_power" TEXT NOT NULL,
    "cruising_speed_kn" DECIMAL NOT NULL,
    "max_speed_kn" DECIMAL NOT NULL,
    "range_nm" INTEGER NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "VesselEngines_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "public"."VesselDescriptions" (
    "vessel_id" UUID NOT NULL,
    "overview" TEXT NOT NULL,
    "highlights" TEXT[],
    "sample_itineraries" JSONB NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "VesselDescriptions_pkey" PRIMARY KEY ("vessel_id")
);

-- CreateTable
CREATE TABLE "public"."VesselClassification" (
    "vessel_id" UUID NOT NULL,
    "yacht_classification" TEXT NOT NULL,
    "registry_port" TEXT NOT NULL,
    "classification_society" TEXT NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "VesselClassification_pkey" PRIMARY KEY ("vessel_id")
);

-- CreateTable
CREATE TABLE "public"."VesselCharterFinancials" (
    "id" UUID NOT NULL,
    "vessel_id" UUID NOT NULL,
    "base_rate" DECIMAL NOT NULL,
    "high_season_weekly" DECIMAL NOT NULL,
    "low_season_weekly" DECIMAL NOT NULL,
    "high_season_daily" DECIMAL NOT NULL,
    "low_season_daily" DECIMAL NOT NULL,
    "apa_percentage" DECIMAL NOT NULL,
    "vat_status" TEXT NOT NULL,
    "currencies" TEXT[],
    "payment_terms" TEXT NOT NULL,
    "delivery_fees_note" TEXT NOT NULL,
    "discounts_note" TEXT NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "VesselCharterFinancials_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "public"."VesselCharterAvailability" (
    "id" UUID NOT NULL,
    "vessel_id" UUID NOT NULL,
    "charter_type" TEXT NOT NULL,
    "activity" TEXT[],
    "operating_regions" TEXT[],
    "home_port" TEXT NOT NULL,
    "availability" JSONB NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "VesselCharterAvailability_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "public"."Visas" (
    "id" UUID NOT NULL,
    "party_id" UUID NOT NULL,
    "issuing_country" TEXT NOT NULL,
    "document_type" TEXT NOT NULL,
    "number" TEXT NOT NULL,
    "issue_date" DATE NOT NULL,
    "expiry_date" DATE NOT NULL,
    "file_id" UUID NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "Visas_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "public"."WealthProfiles" (
    "id" UUID NOT NULL,
    "org_id" UUID NOT NULL,
    "profile_type" TEXT NOT NULL,
    "full_name" TEXT NOT NULL,
    "industry_category" TEXT NOT NULL,
    "subcategory" TEXT NOT NULL,
    "regions_served" TEXT[],
    "languages" TEXT[],
    "services_offered" TEXT[],
    "portfolio_specializations" TEXT[],
    "specialization_areas" TEXT[],
    "typical_client_type" TEXT[],
    "service_delivery_format" TEXT NOT NULL,
    "regulatory_licenses" TEXT NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "WealthProfiles_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "public"."WealthCompliances" (
    "id" UUID NOT NULL,
    "wealth_id" UUID NOT NULL,
    "compliance_key" TEXT NOT NULL,
    "value" TEXT NOT NULL,
    "file_id" UUID NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "WealthCompliances_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "public"."WealthPublications" (
    "id" UUID NOT NULL,
    "wealth_id" UUID NOT NULL,
    "title" TEXT NOT NULL,
    "file_id" UUID NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "WealthPublications_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "public"."WealthArticles" (
    "id" UUID NOT NULL,
    "wealth_id" UUID NOT NULL,
    "title" TEXT NOT NULL,
    "file_id" UUID NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "WealthArticles_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "public"."WealthCaseStudies" (
    "id" UUID NOT NULL,
    "wealth_id" UUID NOT NULL,
    "title" TEXT NOT NULL,
    "file_id" UUID NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "WealthCaseStudies_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "public"."WellnessProfiles" (
    "id" UUID NOT NULL,
    "org_id" UUID NOT NULL,
    "profile_type" "public"."EnumWellnessProfilesProfileType" NOT NULL,
    "first_name" TEXT NOT NULL,
    "last_name" TEXT NOT NULL,
    "specialization_area" TEXT NOT NULL,
    "industry_category" TEXT NOT NULL,
    "subcategory" TEXT NOT NULL,
    "regions_served" TEXT[],
    "languages" TEXT[],
    "services_offered" TEXT[],
    "portfolio_specializations" TEXT[],
    "specialization_areas" TEXT[],
    "typical_client_type" TEXT[],
    "years_experience" INTEGER NOT NULL,
    "qualifications_certifications" TEXT NOT NULL,
    "accreditations" TEXT NOT NULL,
    "partnerships_affiliations" TEXT NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "WellnessProfiles_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "public"."WellnessCredentialsExp" (
    "wellness_profile_id" UUID NOT NULL,
    "compliance_key" "public"."EnumWellnessCredentialsExpComplianceKey" NOT NULL,
    "value" TEXT NOT NULL,
    "file_id" UUID NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "WellnessCredentialsExp_pkey" PRIMARY KEY ("wellness_profile_id")
);

-- CreateTable
CREATE TABLE "public"."WellnessCourses" (
    "wellness_profile_id" UUID NOT NULL,
    "title" TEXT NOT NULL,
    "file_id" UUID NOT NULL,
    "course_type" "public"."EnumWellnessCoursesCourseType" NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "WellnessCourses_pkey" PRIMARY KEY ("wellness_profile_id")
);

-- CreateTable
CREATE TABLE "public"."YachtOwnerProfiles" (
    "party_id" UUID NOT NULL,
    "years_of_ownership" INTEGER NOT NULL,
    "yacht_club_affiliations" TEXT[],
    "number_of_yachts" INTEGER NOT NULL,
    "vessel_types_owned" TEXT[],
    "interested_in_chartering" TEXT NOT NULL,
    "interested_in_sustainability" TEXT NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "YachtOwnerProfiles_pkey" PRIMARY KEY ("party_id")
);

-- CreateIndex
CREATE UNIQUE INDEX "Accounts_email_key" ON "public"."Accounts"("email");

-- CreateIndex
CREATE UNIQUE INDEX "SupplierProfiles_org_id_key" ON "public"."SupplierProfiles"("org_id");

-- CreateIndex
CREATE UNIQUE INDEX "Persons_party_id_key" ON "public"."Persons"("party_id");

-- AddForeignKey
ALTER TABLE "public"."AdditionalCertifications" ADD CONSTRAINT "AdditionalCertifications_party_id_fkey" FOREIGN KEY ("party_id") REFERENCES "public"."Parties"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."AdditionalCertifications" ADD CONSTRAINT "AdditionalCertifications_file_id_fkey" FOREIGN KEY ("file_id") REFERENCES "public"."DocumentFiles"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."AdditionalSkills" ADD CONSTRAINT "AdditionalSkills_party_id_fkey" FOREIGN KEY ("party_id") REFERENCES "public"."Parties"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."AdditionalSkills" ADD CONSTRAINT "AdditionalSkills_file_id_fkey" FOREIGN KEY ("file_id") REFERENCES "public"."DocumentFiles"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."AdditionalTrainings" ADD CONSTRAINT "AdditionalTrainings_party_id_fkey" FOREIGN KEY ("party_id") REFERENCES "public"."Parties"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."AdditionalTrainings" ADD CONSTRAINT "AdditionalTrainings_file_id_fkey" FOREIGN KEY ("file_id") REFERENCES "public"."DocumentFiles"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."Addresses" ADD CONSTRAINT "Addresses_party_id_fkey" FOREIGN KEY ("party_id") REFERENCES "public"."Parties"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."Allergies" ADD CONSTRAINT "Allergies_party_id_fkey" FOREIGN KEY ("party_id") REFERENCES "public"."Parties"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."Appraisals" ADD CONSTRAINT "Appraisals_party_id_fkey" FOREIGN KEY ("party_id") REFERENCES "public"."Parties"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."Appraisals" ADD CONSTRAINT "Appraisals_file_id_fkey" FOREIGN KEY ("file_id") REFERENCES "public"."DocumentFiles"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."BoatLicenses" ADD CONSTRAINT "BoatLicenses_party_id_fkey" FOREIGN KEY ("party_id") REFERENCES "public"."Parties"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."BoatLicenses" ADD CONSTRAINT "BoatLicenses_file_id_fkey" FOREIGN KEY ("file_id") REFERENCES "public"."DocumentFiles"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."CharterGuestProfiles" ADD CONSTRAINT "CharterGuestProfiles_party_id_fkey" FOREIGN KEY ("party_id") REFERENCES "public"."Parties"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."ContactMethods" ADD CONSTRAINT "ContactMethods_party_id_fkey" FOREIGN KEY ("party_id") REFERENCES "public"."Parties"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."Courses" ADD CONSTRAINT "Courses_educator_id_fkey" FOREIGN KEY ("educator_id") REFERENCES "public"."EducatorProfiles"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."CourseMedia" ADD CONSTRAINT "CourseMedia_course_id_fkey" FOREIGN KEY ("course_id") REFERENCES "public"."Courses"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."CriminalRecords" ADD CONSTRAINT "CriminalRecords_party_id_fkey" FOREIGN KEY ("party_id") REFERENCES "public"."Parties"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."CriminalRecords" ADD CONSTRAINT "CriminalRecords_file_id_fkey" FOREIGN KEY ("file_id") REFERENCES "public"."DocumentFiles"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."EcdisTrainings" ADD CONSTRAINT "EcdisTrainings_party_id_fkey" FOREIGN KEY ("party_id") REFERENCES "public"."Parties"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."EcdisTrainings" ADD CONSTRAINT "EcdisTrainings_file_id_fkey" FOREIGN KEY ("file_id") REFERENCES "public"."DocumentFiles"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."EducationRecords" ADD CONSTRAINT "EducationRecords_party_id_fkey" FOREIGN KEY ("party_id") REFERENCES "public"."Parties"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."EmergencyContacts" ADD CONSTRAINT "EmergencyContacts_party_id_fkey" FOREIGN KEY ("party_id") REFERENCES "public"."Parties"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."Endorsements" ADD CONSTRAINT "Endorsements_party_id_fkey" FOREIGN KEY ("party_id") REFERENCES "public"."Parties"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."Endorsements" ADD CONSTRAINT "Endorsements_file_id_fkey" FOREIGN KEY ("file_id") REFERENCES "public"."DocumentFiles"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."EngagementPreferences" ADD CONSTRAINT "EngagementPreferences_party_id_fkey" FOREIGN KEY ("party_id") REFERENCES "public"."Parties"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."FoodPreferences" ADD CONSTRAINT "FoodPreferences_food_pref_id_fkey" FOREIGN KEY ("food_pref_id") REFERENCES "public"."FoodPreferencesDropDown"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."FoodPreferences" ADD CONSTRAINT "FoodPreferences_party_id_fkey" FOREIGN KEY ("party_id") REFERENCES "public"."Parties"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."DietPreferences" ADD CONSTRAINT "DietPreferences_party_id_fkey" FOREIGN KEY ("party_id") REFERENCES "public"."Parties"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."DietPreferences" ADD CONSTRAINT "DietPreferences_diet_pref_id_fkey" FOREIGN KEY ("diet_pref_id") REFERENCES "public"."DietPreferencesDropDown"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."GeneralOperatorCertificates" ADD CONSTRAINT "GeneralOperatorCertificates_party_id_fkey" FOREIGN KEY ("party_id") REFERENCES "public"."Parties"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."GeneralOperatorCertificates" ADD CONSTRAINT "GeneralOperatorCertificates_file_id_fkey" FOREIGN KEY ("file_id") REFERENCES "public"."DocumentFiles"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."IdentityDocuments" ADD CONSTRAINT "IdentityDocuments_party_id_fkey" FOREIGN KEY ("party_id") REFERENCES "public"."Parties"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."JobPreferences" ADD CONSTRAINT "JobPreferences_party_id_fkey" FOREIGN KEY ("party_id") REFERENCES "public"."Parties"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."KnowledgeTests" ADD CONSTRAINT "KnowledgeTests_party_id_fkey" FOREIGN KEY ("party_id") REFERENCES "public"."Parties"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."KnowledgeTests" ADD CONSTRAINT "KnowledgeTests_file_id_fkey" FOREIGN KEY ("file_id") REFERENCES "public"."DocumentFiles"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."LanguagesSpoken" ADD CONSTRAINT "LanguagesSpoken_party_id_fkey" FOREIGN KEY ("party_id") REFERENCES "public"."Parties"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."MedicalFitness" ADD CONSTRAINT "MedicalFitness_party_id_fkey" FOREIGN KEY ("party_id") REFERENCES "public"."Parties"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."Organizations" ADD CONSTRAINT "Organizations_party_id_fkey" FOREIGN KEY ("party_id") REFERENCES "public"."Parties"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."EngagementOpportunities" ADD CONSTRAINT "EngagementOpportunities_org_id_fkey" FOREIGN KEY ("org_id") REFERENCES "public"."Organizations"("party_id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."EngagementOpportunities" ADD CONSTRAINT "EngagementOpportunities_file_id_fkey" FOREIGN KEY ("file_id") REFERENCES "public"."DocumentFiles"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."SupplierProfiles" ADD CONSTRAINT "SupplierProfiles_org_id_fkey" FOREIGN KEY ("org_id") REFERENCES "public"."Organizations"("party_id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."InsuranceCertificates" ADD CONSTRAINT "InsuranceCertificates_supplier_id_fkey" FOREIGN KEY ("supplier_id") REFERENCES "public"."SupplierProfiles"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."InsuranceCertificates" ADD CONSTRAINT "InsuranceCertificates_organizationsParty_id_fkey" FOREIGN KEY ("organizationsParty_id") REFERENCES "public"."Organizations"("party_id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."IndustryCertifications" ADD CONSTRAINT "IndustryCertifications_supplier_id_fkey" FOREIGN KEY ("supplier_id") REFERENCES "public"."SupplierProfiles"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."IndustryCertifications" ADD CONSTRAINT "IndustryCertifications_organizationsParty_id_fkey" FOREIGN KEY ("organizationsParty_id") REFERENCES "public"."Organizations"("party_id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."Branches" ADD CONSTRAINT "Branches_org_id_fkey" FOREIGN KEY ("org_id") REFERENCES "public"."Organizations"("party_id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."SupplierServices" ADD CONSTRAINT "SupplierServices_org_id_fkey" FOREIGN KEY ("org_id") REFERENCES "public"."Organizations"("party_id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."SupplierProducts" ADD CONSTRAINT "SupplierProducts_org_id_fkey" FOREIGN KEY ("org_id") REFERENCES "public"."Organizations"("party_id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."EducatorProfiles" ADD CONSTRAINT "EducatorProfiles_org_id_fkey" FOREIGN KEY ("org_id") REFERENCES "public"."Organizations"("party_id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."EducatorPartnerAffiliations" ADD CONSTRAINT "EducatorPartnerAffiliations_educator_id_fkey" FOREIGN KEY ("educator_id") REFERENCES "public"."EducatorProfiles"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."Testimonials" ADD CONSTRAINT "Testimonials_org_id_fkey" FOREIGN KEY ("org_id") REFERENCES "public"."Organizations"("party_id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."ClientTestimonials" ADD CONSTRAINT "ClientTestimonials_org_id_fkey" FOREIGN KEY ("org_id") REFERENCES "public"."Organizations"("party_id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."OpeningHours" ADD CONSTRAINT "OpeningHours_org_id_fkey" FOREIGN KEY ("org_id") REFERENCES "public"."Organizations"("party_id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."OrgServices" ADD CONSTRAINT "OrgServices_org_id_fkey" FOREIGN KEY ("org_id") REFERENCES "public"."Organizations"("party_id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."OrgAcceptedPaymentMethod" ADD CONSTRAINT "OrgAcceptedPaymentMethod_org_id_fkey" FOREIGN KEY ("org_id") REFERENCES "public"."Organizations"("party_id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."OrgImpact" ADD CONSTRAINT "OrgImpact_org_id_fkey" FOREIGN KEY ("org_id") REFERENCES "public"."Organizations"("party_id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."OrgResources" ADD CONSTRAINT "OrgResources_org_id_fkey" FOREIGN KEY ("org_id") REFERENCES "public"."Organizations"("party_id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."OrgResources" ADD CONSTRAINT "OrgResources_file_id_fkey" FOREIGN KEY ("file_id") REFERENCES "public"."DocumentFiles"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."OrgCompliance" ADD CONSTRAINT "OrgCompliance_org_id_fkey" FOREIGN KEY ("org_id") REFERENCES "public"."Organizations"("party_id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."OrgCompliance" ADD CONSTRAINT "OrgCompliance_hse_file_id_fkey" FOREIGN KEY ("hse_file_id") REFERENCES "public"."DocumentFiles"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."OrgCompliance" ADD CONSTRAINT "OrgCompliance_safeguarding_file_id_fkey" FOREIGN KEY ("safeguarding_file_id") REFERENCES "public"."DocumentFiles"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."OrgCompliance" ADD CONSTRAINT "OrgCompliance_data_research_file_id_fkey" FOREIGN KEY ("data_research_file_id") REFERENCES "public"."DocumentFiles"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."Parties" ADD CONSTRAINT "Parties_account_id_fkey" FOREIGN KEY ("account_id") REFERENCES "public"."Accounts"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."PartyVessels" ADD CONSTRAINT "PartyVessels_party_id_fkey" FOREIGN KEY ("party_id") REFERENCES "public"."Parties"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."PartyVessels" ADD CONSTRAINT "PartyVessels_vessel_id_fkey" FOREIGN KEY ("vessel_id") REFERENCES "public"."Vessels"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."Persons" ADD CONSTRAINT "Persons_party_id_fkey" FOREIGN KEY ("party_id") REFERENCES "public"."Parties"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."ProfessionalRefs" ADD CONSTRAINT "ProfessionalRefs_person_id_fkey" FOREIGN KEY ("person_id") REFERENCES "public"."Persons"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."ProfessionalRefs" ADD CONSTRAINT "ProfessionalRefs_file_id_fkey" FOREIGN KEY ("file_id") REFERENCES "public"."DocumentFiles"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."SeagoingExperiences" ADD CONSTRAINT "SeagoingExperiences_party_id_fkey" FOREIGN KEY ("party_id") REFERENCES "public"."Parties"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."SeagoingExperiences" ADD CONSTRAINT "SeagoingExperiences_vessel_id_fkey" FOREIGN KEY ("vessel_id") REFERENCES "public"."Vessels"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."SeamanBook" ADD CONSTRAINT "SeamanBook_party_id_fkey" FOREIGN KEY ("party_id") REFERENCES "public"."Parties"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."SeamanBook" ADD CONSTRAINT "SeamanBook_file_id_fkey" FOREIGN KEY ("file_id") REFERENCES "public"."DocumentFiles"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."SocialLinks" ADD CONSTRAINT "SocialLinks_party_id_fkey" FOREIGN KEY ("party_id") REFERENCES "public"."Parties"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."StcwCertificates" ADD CONSTRAINT "StcwCertificates_party_id_fkey" FOREIGN KEY ("party_id") REFERENCES "public"."Parties"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."StcwCertificates" ADD CONSTRAINT "StcwCertificates_file_id_fkey" FOREIGN KEY ("file_id") REFERENCES "public"."DocumentFiles"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."StcwTrainings" ADD CONSTRAINT "StcwTrainings_party_id_fkey" FOREIGN KEY ("party_id") REFERENCES "public"."Parties"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."StcwTrainings" ADD CONSTRAINT "StcwTrainings_file_id_fkey" FOREIGN KEY ("file_id") REFERENCES "public"."DocumentFiles"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."SubstanceTests" ADD CONSTRAINT "SubstanceTests_party_id_fkey" FOREIGN KEY ("party_id") REFERENCES "public"."Parties"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."SubstanceTests" ADD CONSTRAINT "SubstanceTests_file_id_fkey" FOREIGN KEY ("file_id") REFERENCES "public"."DocumentFiles"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."Vaccinations" ADD CONSTRAINT "Vaccinations_party_id_fkey" FOREIGN KEY ("party_id") REFERENCES "public"."Parties"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."VesselRefitYears" ADD CONSTRAINT "VesselRefitYears_vessel_id_fkey" FOREIGN KEY ("vessel_id") REFERENCES "public"."Vessels"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."VesselMedia" ADD CONSTRAINT "VesselMedia_vessel_id_fkey" FOREIGN KEY ("vessel_id") REFERENCES "public"."Vessels"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."VesselLegalCerts" ADD CONSTRAINT "VesselLegalCerts_vessel_id_fkey" FOREIGN KEY ("vessel_id") REFERENCES "public"."Vessels"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."VesselLegalCerts" ADD CONSTRAINT "VesselLegalCerts_file_id_fkey" FOREIGN KEY ("file_id") REFERENCES "public"."DocumentFiles"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."VesselGuestCabinsConfigs" ADD CONSTRAINT "VesselGuestCabinsConfigs_vessel_id_fkey" FOREIGN KEY ("vessel_id") REFERENCES "public"."Vessels"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."VesselEquipment" ADD CONSTRAINT "VesselEquipment_equipment_type_id_fkey" FOREIGN KEY ("equipment_type_id") REFERENCES "public"."EquipmentTypes"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."VesselEquipment" ADD CONSTRAINT "VesselEquipment_vesselsId_fkey" FOREIGN KEY ("vesselsId") REFERENCES "public"."Vessels"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."VesselEngines" ADD CONSTRAINT "VesselEngines_vessel_id_fkey" FOREIGN KEY ("vessel_id") REFERENCES "public"."Vessels"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."VesselDescriptions" ADD CONSTRAINT "VesselDescriptions_vessel_id_fkey" FOREIGN KEY ("vessel_id") REFERENCES "public"."Vessels"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."VesselClassification" ADD CONSTRAINT "VesselClassification_vessel_id_fkey" FOREIGN KEY ("vessel_id") REFERENCES "public"."Vessels"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."VesselCharterFinancials" ADD CONSTRAINT "VesselCharterFinancials_vessel_id_fkey" FOREIGN KEY ("vessel_id") REFERENCES "public"."Vessels"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."VesselCharterAvailability" ADD CONSTRAINT "VesselCharterAvailability_vessel_id_fkey" FOREIGN KEY ("vessel_id") REFERENCES "public"."Vessels"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."Visas" ADD CONSTRAINT "Visas_party_id_fkey" FOREIGN KEY ("party_id") REFERENCES "public"."Parties"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."Visas" ADD CONSTRAINT "Visas_file_id_fkey" FOREIGN KEY ("file_id") REFERENCES "public"."DocumentFiles"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."WealthProfiles" ADD CONSTRAINT "WealthProfiles_org_id_fkey" FOREIGN KEY ("org_id") REFERENCES "public"."Organizations"("party_id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."WealthCompliances" ADD CONSTRAINT "WealthCompliances_file_id_fkey" FOREIGN KEY ("file_id") REFERENCES "public"."DocumentFiles"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."WealthPublications" ADD CONSTRAINT "WealthPublications_file_id_fkey" FOREIGN KEY ("file_id") REFERENCES "public"."DocumentFiles"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."WealthArticles" ADD CONSTRAINT "WealthArticles_file_id_fkey" FOREIGN KEY ("file_id") REFERENCES "public"."DocumentFiles"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."WealthCaseStudies" ADD CONSTRAINT "WealthCaseStudies_file_id_fkey" FOREIGN KEY ("file_id") REFERENCES "public"."DocumentFiles"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."WellnessProfiles" ADD CONSTRAINT "WellnessProfiles_org_id_fkey" FOREIGN KEY ("org_id") REFERENCES "public"."Organizations"("party_id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."WellnessCredentialsExp" ADD CONSTRAINT "WellnessCredentialsExp_wellness_profile_id_fkey" FOREIGN KEY ("wellness_profile_id") REFERENCES "public"."WellnessProfiles"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."WellnessCredentialsExp" ADD CONSTRAINT "WellnessCredentialsExp_file_id_fkey" FOREIGN KEY ("file_id") REFERENCES "public"."DocumentFiles"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."WellnessCourses" ADD CONSTRAINT "WellnessCourses_wellness_profile_id_fkey" FOREIGN KEY ("wellness_profile_id") REFERENCES "public"."WellnessProfiles"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."WellnessCourses" ADD CONSTRAINT "WellnessCourses_file_id_fkey" FOREIGN KEY ("file_id") REFERENCES "public"."DocumentFiles"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."YachtOwnerProfiles" ADD CONSTRAINT "YachtOwnerProfiles_party_id_fkey" FOREIGN KEY ("party_id") REFERENCES "public"."Parties"("id") ON DELETE CASCADE ON UPDATE CASCADE;
