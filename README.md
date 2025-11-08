# 📞 Autodialer + AI Blog Platform

A full-stack Ruby on Rails application combining an automated calling system with an AI-powered technical blog generator.

## 🌟 Features

### Autodialer System
- 📱 Bulk phone number upload (CSV/paste up to 100 numbers)
- 🤖 AI-powered command interface using OpenAI
- 📊 Real-time call analytics dashboard
- 🔄 Background job processing with Sidekiq
- 📞 Twilio integration for automated voice calls
- 📈 Campaign management system

### AI Blog Generator
- ✍️ Bulk article generation (10+ articles at once)
- 🤖 OpenAI GPT-4 integration
- 📚 Automatic topic categorization
- 📝 AI-generated summaries
- 🎨 Modern responsive UI with Tailwind CSS

## 🛠️ Tech Stack

- Ruby on Rails 7.0.8
- PostgreSQL 15
- Redis 7 + Sidekiq
- Twilio API
- OpenAI GPT-4/3.5-turbo
- Docker + Docker Compose

## 🚀 Quick Start

### Prerequisites
- Docker Desktop
- Twilio Account
- OpenAI API Key

### Installation
```bash
# Clone repository
git clone <your-repo-url>
cd autodialer

# Create .env file
cp .env.example .env
```

### Configure Environment

Edit `.env`:
```bash
TWILIO_ACCOUNT_SID=your_sid
TWILIO_AUTH_TOKEN=your_token
TWILIO_PHONE_NUMBER=+1234567890
OPENAI_API_KEY=sk-your-key
APP_URL=http://localhost:3000
```

### Run Application
```bash
docker-compose build
docker-compose up
```

Access at:
- **Autodialer**: http://localhost:3000
- **Blog**: http://localhost:3000/blog

## 📖 Usage

### Autodialer

**Bulk Upload:**
```
1. Navigate to dashboard
2. Paste numbers (one per line)
3. Click "Add Numbers"
4. Click "Start Campaign"
```

**AI Commands:**
- `call +91-1800-123-4567`
- `add numbers 1800111111, 1800222222`

### Blog Generator
```
1. Go to /blog
2. Enter titles (one per line):
   - Getting Started with Ruby on Rails
   - JavaScript Async/Await Tutorial
3. Click "Generate"
```

## 🔧 Docker Commands
```bash
# Start
docker-compose up -d

# Logs
docker-compose logs -f web

# Stop
docker-compose down

# Rebuild
docker-compose build --no-cache

# Console
docker-compose run web rails console
```

## ⚠️ Important Notes

### Testing
**Use only test numbers!**
- `1800-123-4567` (toll-free)
- `+15005550006` (Twilio test)

### Webhooks
For Twilio webhooks, use ngrok:
```bash
ngrok http 3000
# Update APP_URL in .env with ngrok URL
```

## 🐛 Troubleshooting

### Database Issues
```bash
docker-compose down -v
docker-compose up
```

### OpenAI Errors
- Verify API key: `docker-compose run web rails runner "puts ENV['OPENAI_API_KEY']"`
- Check credits at https://platform.openai.com/account/usage

### Twilio Errors
- Ensure phone number includes country code
- Verify account balance
- Check webhooks are accessible

## 📊 Project Structure
```
autodialer/
├── app/
│   ├── controllers/    # Call & Article logic
│   ├── models/         # Call & Article models
│   ├── services/       # Twilio & OpenAI wrappers
│   ├── workers/        # Background jobs
│   └── views/          # UI templates
├── db/migrate/         # Database migrations
├── docker-compose.yml  # Container orchestration
└── Dockerfile          # App container config
```

## 📄 Database Schema

### Calls
- phone_number (string, indexed)
- status (enum: pending, calling, completed, failed)
- duration (integer)
- picked_up (boolean)

### Articles
- title (string)
- content (text)
- slug (string, unique)
- topic (string)
- summary (text)

## 🔐 Security

Before production:
- Add authentication (Devise)
- Enable CSRF protection
- Use environment secrets
- Enable SSL/HTTPS
- Add rate limiting

## 👨‍💻 Author

Created for AeroLeads Assignment

## 🙏 Acknowledgments

- [Twilio](https://www.twilio.com/)
- [OpenAI](https://openai.com/)
- [Tailwind CSS](https://tailwindcss.com/)
- [Ruby on Rails](https://rubyonrails.org/)

---

**Happy Coding!** 🚀