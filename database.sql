create table Users (
    user_id int auto_increment primary key,
    email varchar(255) unique not null,
    password_hash varchar(255) not null,
    first_name varchar(100) not null,
    last_name varchar(100) not null,
    is_active tinyint(1) default 1,
    created_at timestamp default current_timestamp
);

create table UserProfiles (
    profile_id int auto_increment primary key,
    user_id int unique not null,
    bio text,
    headline varchar(150),
    country varchar(100),
    phone varchar(20),
    website_url varchar(255),
    constraint fk_profile_user foreign key (user_id) references Users(user_id) on delete cascade
);

create table Roles (
    role_id int auto_increment primary key,
    role_name varchar(50) unique not null,
    description varchar(255)
);

create table UserRoles (
    user_role_id int auto_increment primary key,
    user_id int not null,
    role_id int not null,
    assigned_at timestamp default current_timestamp,
    constraint fk_ur_user foreign key (user_id) references Users(user_id) on delete cascade,
    constraint fk_ur_role foreign key (role_id) references Roles(role_id) on delete cascade
);

create table Categories (
    category_id int auto_increment primary key,
    name varchar(100) unique not null,
    slug varchar(120) unique not null,
    parent_category_id int default null,
    constraint fk_cat_parent foreign key (parent_category_id) references Categories(category_id) on delete set null
);

create table Tags (
    tag_id int auto_increment primary key,
    name varchar(50) unique not null,
    slug varchar(60) unique not null
);

create table Courses (
    course_id int auto_increment primary key,
    instructor_id int not null,
    category_id int not null,
    title varchar(255) not null,
    slug varchar(255) unique not null,
    description text,
    price decimal(10,2) default 0.00,
    difficulty_level enum('beginner', 'intermediate', 'advanced') default 'beginner',
    status enum('draft', 'published', 'archived') default 'draft',
    created_at timestamp default current_timestamp,
    constraint fk_course_instructor foreign key (instructor_id) references Users(user_id) on delete restrict,
    constraint fk_course_category foreign key (category_id) references Categories(category_id) on delete restrict
);

create table CourseModules (
    module_id int auto_increment primary key,
    course_id int not null,
    title varchar(255) not null,
    sort_order int default 0,
    constraint fk_module_course foreign key (course_id) references Courses(course_id) on delete cascade
);

create table Lessons (
    lesson_id int auto_increment primary key,
    module_id int not null,
    title varchar(255) not null,
    content_type enum('video', 'article', 'quiz') default 'video',
    content_url varchar(255),
    duration_minutes int default 0,
    sort_order int default 0,
    constraint fk_lesson_module foreign key (module_id) references CourseModules(module_id) on delete cascade
);

create table CourseTags (
    course_tag_id int auto_increment primary key,
    course_id int not null,
    tag_id int not null,
    constraint fk_ct_course foreign key (course_id) references Courses(course_id) on delete cascade,
    constraint fk_ct_tag foreign key (tag_id) references Tags(tag_id) on delete cascade
);

create table Skills (
    skill_id int auto_increment primary key,
    name varchar(100) unique not null,
    category varchar(100),
    description text
);

create table UserSkills (
    user_skill_id int auto_increment primary key,
    user_id int not null,
    skill_id int not null,
    proficiency_level enum('beginner', 'intermediate', 'advanced') default 'beginner',
    constraint fk_us_user foreign key (user_id) references Users(user_id) on delete cascade,
    constraint fk_us_skill foreign key (skill_id) references Skills(skill_id) on delete cascade
);

create table SkillAssessments (
    assessment_id int auto_increment primary key,
    user_id int not null,
    skill_id int not null,
    score decimal(5,2),
    proficiency_result varchar(50),
    taken_at timestamp default current_timestamp,
    constraint fk_sa_user foreign key (user_id) references Users(user_id) on delete cascade,
    constraint fk_sa_skill foreign key (skill_id) references Skills(skill_id) on delete cascade
);

create table AILearningPaths (
    path_id int auto_increment primary key,
    user_id int not null,
    title varchar(255) not null,
    description text,
    created_at timestamp default current_timestamp,
    constraint fk_lp_user foreign key (user_id) references Users(user_id) on delete cascade
);

create table LearningPathCourses (
    path_course_id int auto_increment primary key,
    path_id int not null,
    course_id int not null,
    sort_order int default 0,
    constraint fk_lpc_path foreign key (path_id) references AILearningPaths(path_id) on delete cascade,
    constraint fk_lpc_course foreign key (course_id) references Courses(course_id) on delete cascade
);

create table AIRecommendations (
    recommendation_id int auto_increment primary key,
    user_id int not null,
    course_id int not null,
    score decimal(5,4),
    reason varchar(255),
    created_at timestamp default current_timestamp,
    constraint fk_rec_user foreign key (user_id) references Users(user_id) on delete cascade,
    constraint fk_rec_course foreign key (course_id) references Courses(course_id) on delete cascade
);

create table Enrollments (
    enrollment_id int auto_increment primary key,
    user_id int not null,
    course_id int not null,
    enrollment_date timestamp default current_timestamp,
    progress_percent decimal(5,2) default 0.00,
    status enum('active', 'completed', 'dropped') default 'active',
    constraint fk_enr_user foreign key (user_id) references Users(user_id) on delete cascade,
    constraint fk_enr_course foreign key (course_id) references Courses(course_id) on delete restrict
);

create table LessonProgress (
    progress_id int auto_increment primary key,
    enrollment_id int not null,
    lesson_id int not null,
    status enum('not_started', 'in_progress', 'completed') default 'not_started',
    updated_at timestamp default current_timestamp on update current_timestamp,
    constraint fk_lp_enrollment foreign key (enrollment_id) references Enrollments(enrollment_id) on delete cascade,
    constraint fk_lp_lesson foreign key (lesson_id) references Lessons(lesson_id) on delete cascade
);

create table Quizzes (
    quiz_id int auto_increment primary key,
    lesson_id int not null,
    title varchar(255) not null,
    passing_score decimal(5,2) default 70.00,
    time_limit_minutes int,
    constraint fk_quiz_lesson foreign key (lesson_id) references Lessons(lesson_id) on delete cascade
);

create table QuizAttempts (
    attempt_id int auto_increment primary key,
    quiz_id int not null,
    user_id int not null,
    score decimal(5,2),
    passed tinyint(1) default 0,
    started_at timestamp default current_timestamp,
    completed_at timestamp null,
    constraint fk_qa_quiz foreign key (quiz_id) references Quizzes(quiz_id) on delete cascade,
    constraint fk_qa_user foreign key (user_id) references Users(user_id) on delete cascade
);

create table SubscriptionPlans (
    plan_id int auto_increment primary key,
    name varchar(100) not null,
    price_monthly decimal(10,2) not null,
    is_active tinyint(1) default 1
);

create table UserSubscriptions (
    subscription_id int auto_increment primary key,
    user_id int not null,
    plan_id int not null,
    status enum('active', 'cancelled', 'expired') default 'active',
    start_date timestamp default current_timestamp,
    end_date timestamp null,
    constraint fk_sub_user foreign key (user_id) references Users(user_id) on delete cascade,
    constraint fk_sub_plan foreign key (plan_id) references SubscriptionPlans(plan_id) on delete restrict
);

create table Payments (
    payment_id int auto_increment primary key,
    user_id int not null,
    course_id int default null,
    subscription_id int default null,
    amount decimal(10,2) not null,
    payment_method varchar(50) not null,
    transaction_id varchar(100) unique,
    status enum('pending', 'completed', 'failed') default 'pending',
    created_at timestamp default current_timestamp,
    constraint fk_pay_user foreign key (user_id) references Users(user_id) on delete restrict,
    constraint fk_pay_course foreign key (course_id) references Courses(course_id) on delete set null,
    constraint fk_pay_sub foreign key (subscription_id) references UserSubscriptions(subscription_id) on delete set null
);

create table Coupons (
    coupon_id int auto_increment primary key,
    code varchar(50) unique not null,
    discount_value decimal(10,2) not null,
    valid_until timestamp null,
    is_active tinyint(1) default 1
);

create table Badges (
    badge_id int auto_increment primary key,
    name varchar(100) unique not null,
    description varchar(255),
    badge_type varchar(50) not null
);

create table UserBadges (
    user_badge_id int auto_increment primary key,
    user_id int not null,
    badge_id int not null,
    earned_at timestamp default current_timestamp,
    constraint fk_ub_user foreign key (user_id) references Users(user_id) on delete cascade,
    constraint fk_ub_badge foreign key (badge_id) references Badges(badge_id) on delete cascade
);

create table Certificates (
    certificate_id int auto_increment primary key,
    enrollment_id int not null,
    certificate_uid varchar(100) unique not null,
    issued_at timestamp default current_timestamp,
    constraint fk_cert_enrollment foreign key (enrollment_id) references Enrollments(enrollment_id) on delete restrict
);

create table Reviews (
    review_id int auto_increment primary key,
    user_id int not null,
    course_id int not null,
    rating tinyint not null,
    comment text,
    created_at timestamp default current_timestamp,
    constraint fk_rev_user foreign key (user_id) references Users(user_id) on delete cascade,
    constraint fk_rev_course foreign key (course_id) references Courses(course_id) on delete cascade
);

create table DiscussionThreads (
    thread_id int auto_increment primary key,
    course_id int not null,
    user_id int not null,
    title varchar(255) not null,
    body text not null,
    created_at timestamp default current_timestamp,
    constraint fk_dt_course foreign key (course_id) references Courses(course_id) on delete cascade,
    constraint fk_dt_user foreign key (user_id) references Users(user_id) on delete cascade
);

create table DiscussionReplies (
    reply_id int auto_increment primary key,
    thread_id int not null,
    user_id int not null,
    body text not null,
    created_at timestamp default current_timestamp,
    constraint fk_dr_thread foreign key (thread_id) references DiscussionThreads(thread_id) on delete cascade,
    constraint fk_dr_user foreign key (user_id) references Users(user_id) on delete cascade
);

create table AuditLogs (
    audit_id bigint auto_increment primary key,
    table_name varchar(100) not null,
    record_id int,
    action varchar(50) not null,
    performed_by int,
    performed_at timestamp default current_timestamp
);
