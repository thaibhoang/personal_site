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
