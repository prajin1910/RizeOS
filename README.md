# JobHub - Professional Job Networking Platform

JobHub is a comprehensive MERN-stack professional networking and job marketplace platform with AI-powered matching, real-time messaging, blockchain integration, and social features. Built for modern job seekers and employers with enterprise-level features including notifications, posts with images, profile management, and advanced job filtering.

## 🚀 Contents
- [Overview and Tech Stack](#overview-and-tech-stack)
- [Key Features](#key-features)
- [Environment Setup](#environment-setup)
- [Installation and Running](#installation-and-running)
- [Project Structure](#project-structure)
- [API Overview](#api-overview)
- [AI Features](#ai-features)
- [Blockchain Integration](#blockchain-integration)

## 📋 Overview and Tech Stack

### Frontend
- **React 18** with React Router v6
- **Tailwind CSS** with dark mode support
- **Axios** for API communication
- **Context API** for state management (Auth, Web3, Theme)
- **React.lazy()** and Suspense for code splitting
- **Ethers.js** for Web3 wallet integration (MetaMask & Phantom)

### Backend
- **Node.js** with Express.js
- **MongoDB** with Mongoose ODM
- **JWT** authentication
- **OpenRouter AI** with DeepSeek-R1 model
- **PDF parsing** for resume analysis
- **Multer** for file uploads

### Database
- **MongoDB** (Cloud or Local)

### Blockchain
- **MetaMask** (Ethereum - Sepolia testnet)
- **Phantom** (Solana wallet support)

## ✨ Key Features

### User Management
- ✅ JWT-based authentication with protected routes
- ✅ Dual role system: Job Seekers and Employers
- ✅ Complete profile management with headline, bio, skills, experience, education
- ✅ Profile picture upload with base64 encoding
- ✅ Resume upload and AI-powered parsing (PDF/TXT)
- ✅ Profile view tracking with notifications
- ✅ Empty field placeholders ('-') for incomplete profiles
- ✅ Web3 wallet integration (MetaMask/Phantom)

### Job Features
- ✅ Job posting with rich details (title, description, requirements, salary, location)
- ✅ AI-powered job matching with complete profile analysis
- ✅ Match scoring with 4 categories:
  - 🥇 **Gold Match** (90-100%) - Yellow gradient badge
  - 🥈 **Strong Match** (70-89%) - Blue gradient badge
  - 🥉 **Good Match** (50-69%) - Green badge
  - ⚪ **Partial Match** (<50%) - Gray badge
- ✅ Time-based filters: Last 1 hour, 24 hours, Week, Month
- ✅ Sort options: Most Recent, Oldest First, Most Viewed, Most Applied
- ✅ Job application with resume and cover letter
- ✅ Application status tracking (pending, reviewed, shortlisted, rejected)
- ✅ Job close functionality for employers
- ✅ Job view counter
- ✅ Detailed job pages with AI match analysis display

### Social Features
- ✅ LinkedIn-style posts with image upload (max 4 images)
- ✅ Posts section in user profiles (3 preview + See all posts page)
- ✅ Like and comment functionality on posts
- ✅ Feed with infinite scroll
- ✅ Connection requests (send/accept/decline)
- ✅ Network/Connections page with suggestions
- ✅ User search with live suggestions dropdown (people + jobs)
- ✅ Public profile viewing

### Messaging System
- ✅ Real-time professional messaging
- ✅ Conversation threads
- ✅ Message from profile feature
- ✅ Unread message indicators

### Notification System
- ✅ 8 notification types:
  - Post likes and comments
  - Connection requests and acceptances
  - Profile views
  - Job posted (notifies all connections)
  - Job applications
  - New messages
- ✅ Real-time notification polling (30s intervals)
- ✅ Unread count badge in navbar
- ✅ Mark as read functionality
- ✅ Mark all as read option
- ✅ Clickable notifications with contextual navigation
- ✅ Notification dropdown with sender details and timestamps

### AI-Powered Features
- ✅ **AI Job Matching**: 
  - Skills matching (40% weight)
  - Experience level matching (30% weight)
  - Location compatibility (15% weight)
  - Education matching (15% weight)
  - Detailed strengths and gaps analysis
  - Personalized recommendations
- ✅ **AI Skill Extraction**: Extract skills from resume text
- ✅ **AI Resume Parsing**: Parse PDF/TXT resumes into structured data
- ✅ **AI Bio Generation**: Generate professional bio from profile data

### Performance & UX
- ✅ React.lazy() code splitting for all pages (15+ components)
- ✅ Suspense boundaries with loading states
- ✅ Image lazy loading throughout application
- ✅ Dark mode with smooth transitions (300ms)
- ✅ Theme toggle in navbar (moon/sun icon)
- ✅ LocalStorage theme persistence
- ✅ System preference detection
- ✅ Debounced search (300ms)
- ✅ Optimized notification polling
- ✅ Responsive design for all screen sizes

## 🔧 Environment Setup

### Backend Environment Variables
Create `RizeOS/backend/.env`:

```env
PORT=5000
MONGODB_URI=mongodb://localhost:27017/rizeos
# OR use MongoDB Atlas:
# MONGODB_URI=mongodb+srv://username:password@cluster.mongodb.net/rizeos

JWT_SECRET=your-super-secret-jwt-key-change-this-in-production

# OpenRouter AI API
OPENROUTER_API_KEY=your-openrouter-api-key

# Optional: Blockchain
ETHERSCAN_API_KEY=your-etherscan-sepolia-api-key
```

### Frontend Environment Variables
Create `RizeOS/frontend/.env`:

```env
REACT_APP_API_URL=http://localhost:5000/api

# Optional: Blockchain
REACT_APP_ADMIN_WALLET_ADDRESS=0xYourSepoliaAdminAddress
REACT_APP_PLATFORM_FEE_ETH=0.001
```

## 📦 Installation and Running

### Prerequisites    
- Node.js (v16 or higher)
- MongoDB (local or Atlas)
- npm or yarn    

### Backend Setup
```bash
cd RizeOS/backend
npm install

# Create .env file with required variables

# Start backend server
npm start
# Server runs on http://localhost:5000
```    

### Frontend Setup
```bash
cd RizeOS/frontend
npm install

# Create .env file with required variables

# Start development server
npm start
# Application runs on http://localhost:3000
```

### Access the Application    
- Frontend: http://localhost:3000
- Backend API: http://localhost:5000/api

## 📁 Project Structure

```
RizeOS/
├── backend/
│   ├── models/
│   │   ├── User.js              # User schema with profile, experience, education
│   │   ├── Job.js               # Job schema with applicants, views, status
│   │   ├── Post.js              # Post schema with images, likes, comments
│   │   ├── Notification.js      # Notification schema (8 types)
│   │   ├── Message.js           # Message schema for chat    
│   │   └── Connection.js        # Connection request schema
│   ├── routes/
│   │   ├── users.js             # User CRUD, profile, connections, wallet
│   │   ├── auth.js              # Register, login, JWT refresh   
│   │   ├── jobs.js              # Job CRUD, apply, filters, close job
│   │   ├── posts.js             # Post CRUD, like, comment with notifications
│   │   ├── notifications.js     # Notification CRUD, mark read/unread
│   │   ├── messages.js          # Message CRUD, conversations
│   │   └── ai.js                # AI job matching, skill extraction, resume parsing
│   ├── middleware/
│   │   └── auth.js              # JWT verification middleware
│   ├── server.js                # Express app setup, routes, MongoDB connection
│   └── package.json
├── frontend/
│   ├── public/  
│   ├── src/
│   │   ├── components/
│   │   │   ├── Navbar.js        # Navigation with search, notifications, theme toggle
│   │   │   ├── Loading.js       # Loading spinner component
│   │   │   └── ResumeModal.js   # Resume preview modal
│   │   ├── context/
│   │   │   ├── AuthContext.js   # Authentication state management
│   │   │   ├── Web3Context.js   # Wallet state management
│   │   │   └── ThemeContext.js  # Dark mode state management
│   │   ├── pages/
│   │   │   ├── LandingPage.js   # Public landing page
│   │   │   ├── Login.js         # Login page
│   │   │   ├── Register.js      # Registration page
│   │   │   ├── Dashboard.js     # User dashboard with stats, posted jobs
│   │   │   ├── Profile.js       # User profile with edit, posts section  
│   │   │   ├── PublicProfile.js # Other user's profile view
│   │   │   ├── UserPosts.js     # Full user posts page
│   │   │   ├── Jobs.js          # Job listing with filters, match badges
│   │   │   ├── JobDetail.js     # Detailed job view with AI match analysis
│   │   │   ├── PostJob.js       # Job creation form
│   │   │   ├── Feed.js          # Social feed with posts
│   │   │   ├── Messages.js      # Messaging interface
│   │   │   ├── Connections.js   # Network page with suggestions
│   │   │   ├── Applications.js  # Received applications management
│   │   │   └── SearchResults.js # Search results page
│   │   ├── utils/
│   │   │   └── api.js           # Axios instance and API methods
│   │   ├── App.js               # Main app with routes, lazy loading, theme
│   │   └── index.js             # React entry point  
│   ├── tailwind.config.js       # Tailwind with dark mode
│   └── package.json
└── README.md
```

## 🔌 API Overview

### Authentication
```
POST /api/auth/register    - Register new user
POST /api/auth/login       - Login and get JWT token
GET  /api/auth/me          - Get current user (protected)   
```

### User Management
```
GET    /api/users/:userId            - Get user profile
PUT    /api/users/profile            - Update profile (all fields)
PUT    /api/users/wallet             - Update wallet address
POST   /api/users/profile/:userId/view - Track profile view
POST   /api/users/connect/:userId    - Send connection request
PUT    /api/users/connection/:requestId - Accept/decline connection
GET    /api/users/connections        - Get user connections
GET    /api/users/suggestions        - Get connection suggestions
POST   /api/users/search             - Search users   
POST   /api/users/upload-resume      - Upload and parse resume
```

### Jobs
```
GET    /api/jobs                     - Get all jobs (with filters)
  Query params: search, timeFilter (1h/24h/week/month), sort, location, salary
GET    /api/jobs/:jobId              - Get job details
POST   /api/jobs                     - Create job (auth required)
PUT    /api/jobs/:jobId              - Update job (auth required)
DELETE /api/jobs/:jobId              - Delete job (auth required)
PUT    /api/jobs/:jobId/close        - Close job (auth required)
POST   /api/jobs/:jobId/apply        - Apply to job
GET    /api/jobs/applications/received - Get received applications
PUT    /api/jobs/:jobId/applications/:applicantId - Update application status
```

### Posts
```
GET    /api/posts                    - Get all posts (feed)
GET    /api/posts/user/:userId       - Get user's posts
POST   /api/posts                    - Create post with images
PUT    /api/posts/:postId/like       - Like/unlike post (creates notification)
POST   /api/posts/:postId/comments   - Comment on post (creates notification)
DELETE /api/posts/:postId            - Delete post
```

### Notifications
```
GET    /api/notifications            - Get all notifications
GET    /api/notifications/unread/count - Get unread count
PUT    /api/notifications/:id/read   - Mark notification as read
PUT    /api/notifications/mark-all-read - Mark all as read
DELETE /api/notifications/:id        - Delete notification
```

### Messages
```
GET    /api/messages/conversations   - Get all conversations
GET    /api/messages/:userId         - Get messages with user
POST   /api/messages/:userId         - Send message to user
```

### AI Features
```
POST   /api/ai/job-match             - Get AI job match analysis
  Body: { jobId: string }
  Returns: matchScore, matchCategory, strengths, gaps, recommendation

POST   /api/ai/extract-skills        - Extract skills from text
  Body: { text: string }
  Returns: { skills: string[] }

POST   /api/ai/parse-resume          - Parse resume to structured data
  Body: FormData with file
  Returns: parsed resume data (name, email, skills, experience, education)

POST   /api/ai/generate-bio          - Generate professional bio
  Body: { profile: object }
  Returns: { bio: string }
```

## 🤖 AI Features

### Job Matching Algorithm
The AI matching system analyzes complete user profiles against job requirements:

**Scoring Breakdown:**
- **Skills (40%)**: Matches required skills with user skills
- **Experience (30%)**: Compares years of experience with job requirements
- **Location (15%)**: Geographic compatibility
- **Education (15%)**: Education level matching

**Output:**
- Match score (0-100%)
- Match category (Gold/Strong/Good/Partial)
- Strengths array (what matches well)
- Gaps array (what's missing)
- Personalized recommendation text

**Implementation:**
- Uses OpenRouter API with DeepSeek-R1 model
- Falls back to manual calculation if AI fails
- Caches results for performance

### Resume Parsing
- Extracts structured data from PDF/TXT files
- Identifies: Name, Email, Phone, Skills, Experience, Education
- Uses AI to understand various resume formats
- Populates profile automatically

### Skill Extraction
- Analyzes job descriptions or resumes
- Extracts relevant technical and soft skills
- Returns cleaned, deduplicated skill list

## 🔗 Blockchain Integration

### Wallet Support
- **MetaMask**: Ethereum wallet integration
- **Phantom**: Solana wallet integration
- Wallet connection status in navbar
- Wallet address stored in user profile

### Features (Optional/Extensible)
- Platform fee payment for job posting
- Transaction verification via Etherscan
- Sepolia testnet support
- Web3 state management via Context API

## 🎨 Theme System

### Dark Mode
- Toggle button in navbar (moon/sun icon)
- Smooth transitions (300ms duration)
- Class-based approach (`dark:` prefix)
- Persisted to localStorage
- System preference detection on first load

### Color Scheme
**Light Mode:**
- Background: white, gray-50
- Text: gray-900, gray-700, gray-600
- Primary: primary-600 (blue)

**Dark Mode:**
- Background: gray-900, gray-800
- Text: white, gray-300, gray-400
- Primary: primary-400 (lighter blue)

## 🚀 Performance Optimizations

1. **Code Splitting**: All pages loaded lazily with React.lazy()
2. **Image Optimization**: loading="lazy" on all images
3. **Debouncing**: Search input debounced at 300ms
4. **Polling Optimization**: Notifications fetched every 30s
5. **Suspense Boundaries**: Loading states for async components
6. **Efficient Queries**: Mongoose population only when needed
7. **Index Optimization**: Compound indexes on notifications

## 📝 Demo Credentials (if seeded)

```javascript
// Job Poster
Email: employer@example.com
Password: password123

// Job Seeker
Email: jobseeker@example.com
Password: password123
```

## 🔐 Security Features

- ✅ JWT authentication with httpOnly cookies
- ✅ Password hashing with bcrypt
- ✅ Protected routes (frontend + backend)
- ✅ Input validation and sanitization
- ✅ CORS configuration
- ✅ Rate limiting ready
- ✅ SQL injection prevention (MongoDB)
- ✅ XSS protection

## 🐛 Known Issues & Future Enhancements

### Current Limitations
- Notification polling (not real-time WebSocket yet)
- Image storage in base64 (should migrate to cloud storage)
- No email verification system
- No password reset flow

### Planned Features
- [ ] WebSocket integration for real-time notifications
- [ ] Cloud storage for images (AWS S3/Cloudinary)
- [ ] Email verification with nodemailer
- [ ] Password reset functionality
- [ ] Advanced analytics dashboard
- [ ] Video interview scheduling
- [ ] Skill assessment tests
- [ ] Company pages
- [ ] Job recommendation engine
- [ ] Mobile app (React Native)

## 📄 License

This project is licensed under the MIT License.

## 👥 Contributing

Contributions are welcome! Please feel free to submit a Pull Request.

## 📧 Contact

For questions or support, please open an issue on GitHub.

---

**Built with ❤️ using MERN Stack + AI + Web3**
