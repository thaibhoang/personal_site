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

BLOG_DATA = [
  {
    tittle: "Our Magical 4-Day Escape to Phu Quoc: Adventure, Wildlife, and Sunset Romance",
    description: "Phu Quoc, Vietnam's stunning 'Pearl Island,' was the perfect getaway for us—a quick 4-day, 3-night trip filled with thrills, nature, and cozy moments together.",
    travel_date: DateTime.parse("2025-12-27 20:30:00"),
    passages: [
      {content: "Days 1-2: North Island Adventures"},
      {content: "We kicked off with pure excitement in the north. The first two days were all about VinWonders Phu Quoc, the massive theme park packed with adrenaline-pumping rides, a huge water park, colorful shows, and themed zones that kept us laughing and screaming all day. Right next door, Vinpearl Safari was a highlight—driving through open enclosures to see giraffes, lions, and elephants up close felt like a real safari adventure. We even spotted some cheeky monkeys stealing snacks!"},
      {content: "One afternoon, we headed to Mũi Hàm Rồng (Hàm Rồng Cape) for a scenic coastal walk with dramatic rock formations and ocean views—such a peaceful contrast to the theme park energy."},
      {content: "Days 3-4: Southern Vibes and Beach Bliss"},
      {content: "We also hit Bãi Khem (Khem Beach), one of the island's most beautiful spots—crystal-clear turquoise water, soft white sand, and fewer crowds made it ideal for relaxing swims and beachside chilling."},
      {content: "The trip ended on the most unforgettable note: watching a spectacular fireworks show light up the night sky over Sunset Town. Standing on those steps, arms around each other, with bursts of red, blue, and purple exploding above the dreamy architecture... it was the perfect romantic finale to our Phu Quoc adventure."},
      {content: "Phu Quoc delivered everything—fun, wildlife, stunning beaches, and those heart-fluttering moments. If you're planning a short getaway with your special someone (or just want a mix of adventure and chill), this island won't disappoint. Can't wait to go back!"},
      {content: "What was your favorite part of Phu Quoc? Drop a comment below! 🌴✨"}
    ]
  },
  {
    tittle: "Our 3-Day Train Adventure to Quang Binh: A Relaxing Escape (with a Side of Rainy Surprises)",
    description: "We took a 3-day round-trip from Hanoi to Quang Binh by Reunification Express train. It was our first real overnight train experience, and it delivered that classic Vietnam travel nostalgia—mixed with a bit of back pain!",
    travel_date: DateTime.parse("2025-05-20 19:00:00"),
    passages: [
      {content: "The train from Hanoi to Dong Hoi (about 10-12 hours each way) was an adventure in itself. We booked soft sleeper berths, watched the scenery shift from northern fields to central coastlines, and enjoyed random chats with fellow passengers over instant noodles and hot tea from the cart vendors. Waking up to misty mountains and the sea was magical... but yeah, those train beds aren't the comfiest. We arrived with sore backs and big smiles—totally worth the quirky discomfort for the memories."},
      {content: "We stayed at Sun Spa Resort & Villas in Bao Ninh, right on the gorgeous Nhat Le Beach. This place was a total oasis: huge 29-hectare grounds with lush gardens, infinity pools blending into the ocean view, private beach access, and that super peaceful, quiet atmosphere we were craving. Our room had a balcony perfect for morning coffee with sea breezes, and the whole resort felt like a serene escape—spa treatments, lazy pool days, and barefoot beach walks when the sun peeked out. It was exactly the chill recharge we needed."},
      {content: "Food was a big highlight—we dove into Quang Binh's hearty Central Vietnamese specialties. Cháo canh (thick noodle soup with pork, shrimp, and fresh herbs, often served with crispy fried spring rolls) became our go-to comfort meal. We loved bánh lọc (translucent tapioca dumplings stuffed with shrimp and pork, steamed in banana leaves—chewy and savory perfection), and cháo hàu (oyster porridge, warm and gingery with fresh local oysters). Everything felt so authentic and full of flavor—simple ingredients done right. Quang Binh's coastal eats hit different!"},
      {content: "The only downside? Heavy rain rolled in during our stay. It poured hard, rivers rose quickly, and flooding made the roads impassable to Phong Nha-Ke Bang National Park. We were so excited for the famous caves (Paradise Cave, Phong Nha Cave, etc.), but safety first—access was closed due to high water levels. No biggie though; we leaned into the rainy vibes instead: more resort lounging, cozy indoor time, beach walks between showers, and just enjoying the dramatic stormy skies over the sea."},
      {content: "Quang Binh reminded us that travel isn't always about ticking boxes—sometimes the best parts are the unexpected downtime, the train stories, the peaceful resort escape, and those soul-warming local bowls of food. Even with the rain washing out our cave plans, it was a memorable, relaxing getaway."},
      {content: "Next time, we'll time it for drier weather and hit those caves hard! Have you braved the Reunification Express? Or got any Quang Binh food spots we should try on round two? Let me know below! 🚂🌧️🏖️"}
    ]
  }
]

if user.blogs.count < 2
  BLOG_DATA.each do |blog_data|
    blog = user.blogs.create(
      title: blog_data[:tittle],
      time: blog_data[:travel_date],
      description: blog_data[:description] 
    )
    blog_data[:passages].each do |passage|
      blog.passages.create(content: passage[:content])
    end
  end
end
