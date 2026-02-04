# frozen_string_literal: true

# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end

user = User.find_or_initialize_by(
  email: 'hoangthai.ftu53@gmail.com'
)

user.save unless user.persisted?

unless user.profile.present?
  profile = user.build_profile(
    name: 'Bùi Hoàng Thái',
    phone: '+84-372-894-050',
    description: 'Middle Software Engineer with over 3 years of experience building scalable, data-intensive systems. I hold a degree in **Foreign Economics from Foreign Trade University**, providing me with a strong foundation in business logic that complements my technical expertise. Since the start of my professional journey, I have been a dedicated member of **Amcolab Co., Ltd**, specializing in **Ruby on Rails**, **React.js**, and **AI-assisted backend services**. I am passionate about designing RAG workflows and optimizing system performance for production-ready environments.',
    address: 'Đinh Cong Thuong, Hanoi, Vietnam'
  )
  avatar_path = Rails.root.join('public', 'profile.jpg')

  if File.exist?(avatar_path)
    profile.image.attach(
      io: File.open(avatar_path),
      filename: 'profile.jpg',
      content_type: 'image/jpeg'
    )
  end
  profile.save

  SOCIALLINKS = [
    { link: 'https://www.facebook.com/hoangthaicvn', filename: 'facebook.png' },
    { link: 'https://github.com/thaibhoang', filename: 'github.png' },
    { link: 'https://www.linkedin.com/in/th%C3%A1i-b%C3%B9i-ho%C3%A0ng-168bb9252/', filename: 'linkedin.png' }
  ]

  SOCIALLINKS.each do |sl|
    social_link = profile.social_links.create(
      link: sl[:link]
    )

    social_link.image.attach(
      io: File.open(Rails.root.join('public', sl[:filename])),
      filename: 'facebook.png',
      content_type: 'image/png'
    )
    social_link.save
  end
end

PROJECT_DATA = [
  {
    tittle: "AiOrder",
    description: "An all-in-one O2O solution for restaurants, managing reservations, orders, staff shifts, and inventory. The system features an AI assistant to provide personalized dish recommendations based on customer history, weather, and allergies. \n Role: Backend Developer (Ruby on Rails) & Frontend Developer (ReactJS)",
    passages: [
      {content: "Jun 2025 - Dec 2025"},
      {content: "Project: Smart Restaurant Management System (AI-Integrated)"},
      {content: "​Role: Backend Developer (Ruby on Rails) & Frontend Developer (ReactJS)"},
      {content: "Overview: An all-in-one O2O solution for restaurants, managing reservations, orders, staff shifts, and inventory. The system features an AI assistant to provide personalized dish recommendations based on customer history, weather, and allergies."},
      {content: "Key Contributions: \n ​Core ERP Logic: Developed comprehensive backend modules for reservation scheduling, menu management, and real-time inventory tracking using Ruby on Rails."},
      {content: "AI Integration (Dify): Integrated Dify AI to build a personalized ordering assistant. Implemented logic to feed real-time data (menu, weather API, user profiles) into the AI to generate smart, context-aware food suggestions."},
      {content: "​Real-time Order Tracking: Implemented WebSockets to sync order statuses across the Dining Room, Kitchen, and Bar instantly, reducing wait times and manual errors."},
      {content: "​Inventory & Stock Control: Built an automated inventory management system that updates stock levels in real-time based on kitchen fulfillment and alerts admins of low supplies."},
      {content: "​Admin Dashboard (FE): Developed a responsive Management Dashboard using ReactJS for Restaurant Owners and System Admins to manage staff shifts, monitor sales analytics, and configure AI parameters."},
      {content: "​Database Optimization: Designed a complex PostgreSQL schema to handle high-frequency transactions and intricate relationships between ingredients, dishes, and orders."},
      {content: "​Technical Skills: Ruby on Rails, ReactJS, Dify AI, PostgreSQL, Redis, WebSockets."}
    ]
  },
  {
    tittle: "Aituber",
    description: "A real-time platform where users interact with AI Idols through chat, karaoke, and games, featuring personalized responses and YouTube live streaming. \n ​Role: Backend Developer (Ruby on Rails)",
    passages: [
      {content: "Project: AI Virtual Idol Interaction Platform"},
      {content: "​Role: Backend Developer (Ruby on Rails)"},
      {content: "​Overview: A real-time platform where users interact with AI Idols through chat, karaoke, and games, featuring personalized responses and YouTube live streaming."},
      {content: "Key Contributions: \n ​Real-time Communication: Built the core messaging engine using Ruby on Rails and ActionCable (WebSockets). Managed persistent connections and utilized Redis to ensure low-latency, bi-directional data flow between users and AI."},
      {content: "​Background Task Management: Scaled the system using Sidekiq to handle heavy asynchronous processes, including AI response generation and game logic, maintaining high application responsiveness."},
      {content: "​Dynamic Logic Engine: Developed an 'Admin Program Engine' allowing staff to pre-set AI behaviors and scripts. Built flexible database schemas to enable AI Idols to switch modes (e.g., Chatting to Karaoke) dynamically based on admin configurations."},
      {content: "​Streaming Integration: Collaborated on a hybrid Rails & Node.js service to broadcast sessions to YouTube. Used FFmpeg to process media streams, ensuring synchronized audio and video for external audiences."},
      {content: "​System Optimization: Optimized SQL queries and caching strategies to manage high-frequency interactions and diverse idol profiles efficiently."},
      {content: "​Technical Skills: Ruby on Rails, Node.js, Redis, Sidekiq, WebSockets, PostgreSQL, FFmpeg."},
    ]
  }
]

if user.projects.count < 2
  PROJECT_DATA.each do |project_data|
    project = user.projects.create(
      title: project_data[:tittle],
      description: project_data[:description] 
    )
    project_data[:passages].each do |passage|
      project.passages.create(content: passage[:content])
    end
  end
end


