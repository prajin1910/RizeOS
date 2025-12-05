# Job & Networking Portal

A next-generation job and networking platform powered by **Web3 blockchain payments** and **AI-powered features**. Built for the RizeOS Core Team Internship assessment.

## 🚀 Features

### Core Features
- ✅ **User Authentication** - JWT-based secure login/registration
- ✅ **Profile Management** - Complete user profiles with skills, bio, LinkedIn
- ✅ **Job Posting & Browsing** - Full CRUD operations for job listings
- ✅ **Social Feed** - LinkedIn-style posts, likes, and comments
- ✅ **Networking** - Connect with professionals
- ✅ **Advanced Search & Filters** - Search by skills, location, job type

### Web3 Integration
- 🔗 **MetaMask Support** - Ethereum/Polygon payments
- 🔗 **Phantom Support** - Solana payments
- 💰 **Blockchain Payments** - Platform fees via crypto
- ✅ **Payment Verification** - On-chain transaction verification
- 🔐 **Wallet Connection** - Secure Web3 wallet integration

### AI-Powered Features
- 🤖 **Skill Extraction** - Auto-extract skills from bio/resume using Gemini AI
- 🎯 **Job Matching** - AI-powered job-candidate matching with scores
- 💼 **Smart Recommendations** - Personalized job suggestions
- ✨ **Description Enhancement** - AI-improved job descriptions
- 📝 **Cover Letter Generator** - Auto-generate cover letters
- 💡 **Career Suggestions** - Personalized career tips

### UI/UX
- 📱 **Fully Responsive** - Mobile-first design with Tailwind CSS
- 🎨 **Modern Design** - Professional and clean interface
- ⚡ **Fast Performance** - Optimized React components
- 🌙 **Smooth Animations** - Polished user experience

## 🛠️ Tech Stack

| Layer | Technology |
|-------|-----------|
| Frontend | React.js, Tailwind CSS, React Router |
| Backend | Node.js, Express.js |
| Database | MongoDB Atlas |
| Blockchain | Ethereum/Polygon/Solana |
| Wallets | MetaMask, Phantom |
| AI | Google Gemini 2.0 Flash |
| Authentication | JWT |
| Web3 Libraries | Ethers.js, Solana Web3.js |

## 📁 Project Structure

```
RizeOS/
├── backend/
│   ├── models/          # Database models (User, Job, Post, Payment)
│   ├── routes/          # API routes (auth, jobs, posts, ai, payments)
│   ├── middleware/      # Authentication middleware
│   ├── server.js        # Express server setup
│   ├── package.json
│   └── .env
├── frontend/
│   ├── src/
│   │   ├── components/  # Reusable components (Navbar, Loading)
│   │   ├── pages/       # Page components (Dashboard, Jobs, Profile, etc.)
│   │   ├── context/     # React Context (Auth, Web3)
│   │   ├── utils/       # API utilities
│   │   ├── App.js
│   │   └── index.js
│   ├── public/
│   ├── package.json
│   └── tailwind.config.js
├── README.md
└── GTM_STRATEGY.md
```

## 🚀 Quick Start

### Prerequisites
- Node.js (v16 or higher)
- MongoDB Atlas account
- MetaMask or Phantom wallet
- Gemini API key

### Backend Setup

1. Navigate to backend folder:
```bash
cd backend
```

2. Install dependencies:
```bash
npm install
```

3. Create `.env` file (already created with your credentials):
```env
PORT=5000
MONGODB_URI=mongodb+srv://reksitrajan01:8n4SHiaJfCZRrimg@cluster0.mperr.mongodb.net/job-portal?retryWrites=true&w=majority
JWT_SECRET=your_super_secret_jwt_key_change_in_production_2024
GEMINI_API_KEY=AIzaSyBxkOMgD_bdKKsJIsS7YFEtgqQbwJZLsV0
ADMIN_WALLET_ETH=0xYourEthereumWalletAddress
ADMIN_WALLET_SOL=YourSolanaWalletAddress
```

4. Start the backend server:
```bash
npm start
```

Backend will run on `http://localhost:5000`

### Frontend Setup

1. Open new terminal and navigate to frontend:
```bash
cd frontend
```

2. Install dependencies:
```bash
npm install
```

3. Update `.env` with your admin wallet addresses

4. Start the frontend:
```bash
npm start
```

Frontend will run on `http://localhost:3000`

## 🔑 Key API Endpoints

### Authentication
- `POST /api/auth/register` - Register new user
- `POST /api/auth/login` - Login user
- `GET /api/auth/me` - Get current user

### Jobs
- `GET /api/jobs` - Get all jobs with filters
- `POST /api/jobs` - Create new job (requires payment)
- `GET /api/jobs/:jobId` - Get job details
- `POST /api/jobs/:jobId/apply` - Apply for job

### AI Features
- `POST /api/ai/extract-skills` - Extract skills from text
- `POST /api/ai/job-match` - Get job match score
- `GET /api/ai/recommended-jobs` - Get recommendations
- `POST /api/ai/generate-cover-letter` - Generate cover letter

### Payments
- `POST /api/payments/verify-eth` - Verify Ethereum payment
- `POST /api/payments/verify-sol` - Verify Solana payment
- `GET /api/payments/fees` - Get platform fees

## 💳 Blockchain Payment Flow

1. User fills job posting form
2. Connects wallet (MetaMask or Phantom)
3. Initiates payment transaction:
   - ETH/MATIC: 0.00001 (configurable)
   - SOL: 0.0001 (configurable)
4. Transaction confirmed on blockchain
5. Backend verifies transaction
6. Job posted successfully

## 🤖 AI Integration Details

### Gemini AI Features
1. **Skill Extraction**: Analyzes bio/resume text and extracts relevant skills
2. **Job Matching**: Compares user profile with job requirements, provides match score (0-100%)
3. **Description Enhancement**: Improves job descriptions for better clarity
4. **Cover Letter Generation**: Creates personalized cover letters
5. **Career Suggestions**: Provides actionable career advice

## 📊 Database Schema

### User Model
- Authentication info (name, email, password)
- Profile data (bio, skills, location, LinkedIn)
- Wallet info (address, type)
- Connections, saved jobs, applied jobs
- Premium status

### Job Model
- Job details (title, description, company)
- Requirements (skills, experience level)
- Payment verification (transaction hash, blockchain)
- Applicants list
- Job status and views

### Post Model
- Content, author, post type
- Likes, comments
- Tags, visibility

### Payment Model
- Transaction details
- Blockchain info
- User reference
- Purpose (job posting, premium, etc.)

## 🎯 Completed Features

✅ Full-stack authentication system
✅ User profile with AI skill extraction
✅ Job posting with blockchain payment
✅ Job browsing with advanced filters
✅ AI-powered job matching
✅ MetaMask & Phantom wallet integration
✅ Responsive design (mobile-first)
✅ Social feed structure
✅ Payment verification system
✅ Clean, professional UI

## 🚀 Deployment

### Backend (Render/Railway)
```bash
# Build command: npm install
# Start command: npm start
```

### Frontend (Vercel/Netlify)
```bash
# Build command: npm run build
# Output directory: build
```

### Environment Variables to Set
- Backend: All .env variables
- Frontend: REACT_APP_API_URL pointing to deployed backend

## 🎥 Demo Video Requirements

1. **Introduction** (2 min)
   - About yourself and approach
   - Project overview

2. **Tech Walkthrough** (5 min)
   - Frontend architecture
   - Backend API structure
   - Database schema
   - Web3 integration code
   - AI implementation

3. **AI & Unique Features Demo** (3 min)
   - Skill extraction
   - Job matching with scores
   - Smart recommendations

4. **UI/UX Walkthrough** (3 min)
   - Responsive design
   - User flows
   - Design decisions

5. **GTM & Revenue Plan** (3 min)
   - Monetization strategy
   - User acquisition plan

6. **Roadmap & Vision** (2 min)
   - Future features
   - Scaling strategy

## 📈 Monetization Model

1. **Job Posting Fees** - ₹150 per post
2. **Premium Subscriptions** - ₹150/month
   - Unlimited job posts
   - Advanced analytics
   - Priority listing
3. **Featured Listings** - ₹50-200 for job boost
4. **Recruitment Services** - 10% commission on hires

## 🤝 Contributing

This is an assessment project. For production use:
1. Replace demo wallet addresses
2. Use secure JWT secrets
3. Implement rate limiting
4. Add comprehensive error handling
5. Add unit/integration tests
6. Implement proper logging
7. Add API documentation (Swagger)

## 📝 License

MIT License - Built for RizeOS Internship Assessment

## 👨‍💻 Developer

Built with ❤️ by [Your Name] for RizeOS Core Team Internship

---

## 🔗 Links

- Demo Video: [Add Google Drive Link]
- GitHub Repository: [This Repo]
- Deployed Frontend: [Add Vercel/Netlify Link]
- Deployed Backend: [Add Render/Railway Link]
- Admin Wallet (Testnet): [Add Your Testnet Wallet]

## 📞 Contact

For questions or feedback:
- Email: [Your Email]
- LinkedIn: [Your LinkedIn]
- GitHub: [Your GitHub]
