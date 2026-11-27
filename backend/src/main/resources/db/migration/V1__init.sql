create table neighborhoods (
    id uuid primary key,
    name varchar(80) not null unique
);

create table users (
    id uuid primary key,
    nickname varchar(40) not null,
    operator boolean not null default false,
    birth_year integer,
    neighborhood_id uuid references neighborhoods (id),
    status varchar(20) not null default 'ACTIVE',
    created_at timestamptz not null,
    constraint users_status_chk check (status in ('ACTIVE', 'SUSPENDED')),
    constraint users_birth_year_chk check (birth_year is null or (birth_year between 1900 and 2100))
);

create table user_identities (
    id uuid primary key,
    user_id uuid not null references users (id),
    provider varchar(20) not null,
    provider_user_id varchar(120) not null,
    constraint user_identities_provider_chk check (provider in ('KAKAO', 'APPLE', 'GOOGLE')),
    constraint user_identities_provider_user unique (provider, provider_user_id)
);

create table guardian_consents (
    id uuid primary key,
    user_id uuid not null references users (id),
    guardian_name varchar(80) not null,
    consented_at timestamptz not null,
    method varchar(20) not null,
    recorded_by_user_id uuid not null references users (id),
    constraint guardian_consents_method_chk check (method in ('IN_APP'))
);

create table recognition_names (
    user_id uuid primary key references users (id),
    real_name varchar(80) not null,
    opted_in_at timestamptz not null
);

create table institutions (
    id uuid primary key,
    name varchar(120) not null,
    kind varchar(20) not null,
    neighborhood_id uuid references neighborhoods (id),
    status varchar(20) not null default 'PENDING',
    approved_at timestamptz,
    approved_by uuid references users (id),
    constraint institutions_kind_chk check (kind in ('SCHOOL', 'PUBLIC', 'COMPANY')),
    constraint institutions_status_chk check (status in ('PENDING', 'ACTIVE', 'SUSPENDED'))
);

create table institution_members (
    institution_id uuid not null references institutions (id),
    user_id uuid not null references users (id),
    member_role varchar(20) not null,
    nickname_snapshot varchar(40) not null,
    primary key (institution_id, user_id),
    constraint institution_members_role_chk check (member_role in ('ADMIN', 'ROSTER'))
);

create table quests (
    id uuid primary key,
    institution_id uuid not null references institutions (id),
    title varchar(120) not null,
    summary varchar(200) not null,
    guide_text varchar(500) not null,
    activity_type varchar(40) not null,
    location_name varchar(120) not null,
    latitude double precision not null,
    longitude double precision not null,
    area_mode varchar(20) not null,
    radius_meters integer,
    starts_at timestamptz not null,
    ends_at timestamptz not null,
    expected_minutes integer not null,
    capacity integer not null,
    max_credited_hours numeric(4, 2) not null,
    status varchar(20) not null,
    constraint quests_area_mode_chk check (area_mode in ('RADIUS', 'ROUTE')),
    constraint quests_area_chk check (
        (area_mode = 'RADIUS' and radius_meters is not null and radius_meters > 0)
        or area_mode = 'ROUTE'
    ),
    constraint quests_capacity_chk check (capacity > 0),
    constraint quests_hours_chk check (max_credited_hours > 0 and max_credited_hours <= 8),
    constraint quests_status_chk check (status in ('OPEN', 'CLOSED'))
);

create table quest_route_points (
    id uuid primary key,
    quest_id uuid not null references quests (id),
    position integer not null,
    latitude double precision not null,
    longitude double precision not null,
    constraint quest_route_points_position unique (quest_id, position)
);

create table quest_check_ins (
    id uuid primary key,
    quest_id uuid not null references quests (id),
    position integer not null,
    label varchar(80) not null,
    latitude double precision not null,
    longitude double precision not null,
    radius_meters integer not null,
    constraint quest_check_ins_position unique (quest_id, position),
    constraint quest_check_ins_radius_chk check (radius_meters > 0)
);

create table quest_required_proofs (
    quest_id uuid not null references quests (id),
    proof varchar(20) not null,
    primary key (quest_id, proof),
    constraint quest_required_proofs_chk check (proof in ('GPS', 'CHECK_IN', 'PHOTO'))
);

create table participations (
    id uuid primary key,
    quest_id uuid not null references quests (id),
    user_id uuid not null references users (id),
    state varchar(20) not null,
    paused boolean not null default false,
    reviewer_id uuid references users (id),
    reviewed_at timestamptz,
    review_note varchar(500),
    credited_hours numeric(4, 2),
    active_seconds integer not null default 0,
    distance_meters double precision not null default 0,
    constraint participations_state_chk check (
        state in ('ACCEPTED', 'IN_PROGRESS', 'SUBMITTED', 'APPROVED', 'REJECTED')
    ),
    constraint participations_hours_chk check (
        credited_hours is null or (credited_hours >= 0 and credited_hours <= 8)
    ),
    constraint participations_quest_user unique (quest_id, user_id)
);

create table participation_flags (
    participation_id uuid not null references participations (id),
    code varchar(40) not null,
    primary key (participation_id, code),
    constraint participation_flags_code_chk check (code in (
        'MOCK_LOCATION',
        'IMPOSSIBLE_JUMP',
        'SUSPICIOUS_SPEED',
        'POOR_ACCURACY',
        'OUTSIDE_GEOFENCE',
        'OUTSIDE_SCHEDULE',
        'CHECK_IN_FAR',
        'PHOTO_TIME',
        'PHOTO_PLACE',
        'MISSING_PROOF',
        'QUEST_CAP',
        'DAILY_CAP'
    ))
);

create table track_points (
    id uuid primary key,
    participation_id uuid not null references participations (id),
    latitude double precision not null,
    longitude double precision not null,
    recorded_at timestamptz not null,
    accuracy_meters double precision,
    speed_mps double precision,
    mock_location boolean not null
);

create table check_ins (
    id uuid primary key,
    participation_id uuid not null references participations (id),
    quest_check_in_id uuid not null references quest_check_ins (id),
    latitude double precision not null,
    longitude double precision not null,
    checked_at timestamptz not null,
    distance_meters double precision not null,
    within_radius boolean not null
);

create table photos (
    id uuid primary key,
    participation_id uuid not null references participations (id),
    storage_key varchar(300) not null,
    captured_at timestamptz not null,
    latitude double precision,
    longitude double precision,
    exif_captured_at timestamptz,
    content_hash varchar(128) not null
);

create table reports (
    id uuid primary key,
    reporter_id uuid not null references users (id),
    target_type varchar(20) not null,
    target_id uuid not null,
    reason varchar(500) not null,
    status varchar(20) not null,
    created_at timestamptz not null,
    constraint reports_target_chk check (target_type in ('USER', 'QUEST', 'PARTICIPATION')),
    constraint reports_status_chk check (status in ('OPEN', 'CLOSED'))
);

create table notices (
    id uuid primary key,
    title varchar(160) not null,
    body text not null,
    published_at timestamptz,
    author_id uuid references users (id)
);

create index quests_open_idx on quests (status, starts_at);
create index participations_user_state_idx on participations (user_id, state);
create index participations_quest_state_idx on participations (quest_id, state);
create index track_points_participation_idx on track_points (participation_id, recorded_at);
