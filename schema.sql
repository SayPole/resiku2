-- WARNING: This schema is for context only and is not meant to be run.
-- Table order and constraints may not be valid for execution.

CREATE TABLE public.site_settings (
  id integer NOT NULL DEFAULT 1 CHECK (id = 1),
  whatsapp_number text DEFAULT '6281234567890'::text,
  contact_email text DEFAULT 'hello@resiku.id'::text,
  contact_phone text DEFAULT '+62 812 3456 7890'::text,
  address text DEFAULT 'Jakarta, Indonesia'::text,
  instagram_url text,
  twitter_url text,
  linkedin_url text,
  updated_at timestamp with time zone DEFAULT now(),
  CONSTRAINT site_settings_pkey PRIMARY KEY (id)
);
CREATE TABLE public.hero_content (
  id integer NOT NULL DEFAULT 1 CHECK (id = 1),
  headline text NOT NULL DEFAULT 'Kelola Iuran Sampah Komplek dengan Mudah'::text,
  subheadline text NOT NULL DEFAULT ''::text,
  cta_text text DEFAULT 'Mulai Gratis'::text,
  cta_link text DEFAULT '#pricing'::text,
  updated_at timestamp with time zone DEFAULT now(),
  CONSTRAINT hero_content_pkey PRIMARY KEY (id)
);
CREATE TABLE public.stats (
  id integer NOT NULL DEFAULT 1 CHECK (id = 1),
  users integer DEFAULT 1250,
  complex integer DEFAULT 500,
  transactions integer DEFAULT 8450,
  satisfaction integer DEFAULT 98,
  updated_at timestamp with time zone DEFAULT now(),
  CONSTRAINT stats_pkey PRIMARY KEY (id)
);
CREATE TABLE public.value_props (
  id uuid NOT NULL DEFAULT gen_random_uuid(),
  icon text,
  title text NOT NULL,
  description text,
  sort_order integer DEFAULT 0,
  created_at timestamp with time zone DEFAULT now(),
  CONSTRAINT value_props_pkey PRIMARY KEY (id)
);
CREATE TABLE public.how_it_works_steps (
  id uuid NOT NULL DEFAULT gen_random_uuid(),
  icon text,
  title text NOT NULL,
  description text,
  time_estimate text,
  sort_order integer DEFAULT 0,
  created_at timestamp with time zone DEFAULT now(),
  CONSTRAINT how_it_works_steps_pkey PRIMARY KEY (id)
);
CREATE TABLE public.features (
  id uuid NOT NULL DEFAULT gen_random_uuid(),
  icon text,
  title text NOT NULL,
  description text,
  sort_order integer DEFAULT 0,
  created_at timestamp with time zone DEFAULT now(),
  CONSTRAINT features_pkey PRIMARY KEY (id)
);
CREATE TABLE public.risk_items (
  id uuid NOT NULL DEFAULT gen_random_uuid(),
  icon text,
  title text NOT NULL,
  description text,
  sort_order integer DEFAULT 0,
  created_at timestamp with time zone DEFAULT now(),
  CONSTRAINT risk_items_pkey PRIMARY KEY (id)
);
CREATE TABLE public.pricing_plans (
  id uuid NOT NULL DEFAULT gen_random_uuid(),
  name text NOT NULL,
  price integer NOT NULL DEFAULT 0,
  period text DEFAULT '/bulan'::text,
  is_popular boolean DEFAULT false,
  cta_text text DEFAULT 'Pilih Paket'::text,
  sort_order integer DEFAULT 0,
  created_at timestamp with time zone DEFAULT now(),
  CONSTRAINT pricing_plans_pkey PRIMARY KEY (id)
);
CREATE TABLE public.pricing_features (
  id uuid NOT NULL DEFAULT gen_random_uuid(),
  plan_id uuid,
  text text NOT NULL,
  active boolean DEFAULT true,
  sort_order integer DEFAULT 0,
  created_at timestamp with time zone DEFAULT now(),
  CONSTRAINT pricing_features_pkey PRIMARY KEY (id),
  CONSTRAINT pricing_features_plan_id_fkey FOREIGN KEY (plan_id) REFERENCES public.pricing_plans(id)
);
CREATE TABLE public.testimonials (
  id uuid NOT NULL DEFAULT gen_random_uuid(),
  name text NOT NULL,
  role text,
  avatar text DEFAULT '👤'::text,
  rating integer DEFAULT 5 CHECK (rating >= 1 AND rating <= 5),
  content text,
  sort_order integer DEFAULT 0,
  created_at timestamp with time zone DEFAULT now(),
  CONSTRAINT testimonials_pkey PRIMARY KEY (id)
);
CREATE TABLE public.trust_badges (
  id uuid NOT NULL DEFAULT gen_random_uuid(),
  label text NOT NULL,
  sort_order integer DEFAULT 0,
  created_at timestamp with time zone DEFAULT now(),
  CONSTRAINT trust_badges_pkey PRIMARY KEY (id)
);
CREATE TABLE public.faqs (
  id uuid NOT NULL DEFAULT gen_random_uuid(),
  question text NOT NULL,
  answer text,
  sort_order integer DEFAULT 0,
  created_at timestamp with time zone DEFAULT now(),
  CONSTRAINT faqs_pkey PRIMARY KEY (id)
);
CREATE TABLE public.demo_requests (
  id uuid NOT NULL DEFAULT gen_random_uuid(),
  name text NOT NULL,
  email text NOT NULL,
  phone text NOT NULL,
  complex_name text,
  message text,
  contacted boolean DEFAULT false,
  created_at timestamp with time zone DEFAULT now(),
  CONSTRAINT demo_requests_pkey PRIMARY KEY (id)
);
CREATE TABLE public.admin_users (
  id uuid NOT NULL DEFAULT gen_random_uuid(),
  username text NOT NULL UNIQUE,
  password_hash text NOT NULL,
  created_at timestamp with time zone DEFAULT now(),
  CONSTRAINT admin_users_pkey PRIMARY KEY (id)
);
