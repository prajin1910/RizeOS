# 🚀 Complete Setup & Deployment Guide

## Quick Start (5 Minutes)

### Step 1: Install Dependencies

#### Backend
```bash
cd /Users/BookAir/Downloads/RizeOS/backend
npm install
```

#### Frontend
```bash
cd /Users/BookAir/Downloads/RizeOS/frontend
npm install
```

### Step 2: Configure Environment Variables

#### Backend (.env file is already created)
The `.env` file in the backend folder contains:
- ✅ MongoDB Atlas connection (already configured)
- ✅ Gemini AI API key (already configured)
- ⚠️ **UPDATE REQUIRED**: Admin wallet addresses

Open `backend/.env` and update:
```env
ADMIN_WALLET_ETH=YOUR_ETHEREUM_WALLET_ADDRESS
ADMIN_WALLET_SOL=YOUR_SOLANA_WALLET_ADDRESS
```

#### Frontend (.env file is already created)
Open `frontend/.env` and update:
```env
REACT_APP_ADMIN_WALLET_ETH=YOUR_ETHEREUM_WALLET_ADDRESS
REACT_APP_ADMIN_WALLET_SOL=YOUR_SOLANA_WALLET_ADDRESS
```

### Step 3: Run the Application

#### Terminal 1 - Backend
```bash
cd /Users/BookAir/Downloads/RizeOS/backend
npm start
```
✅ Backend runs on `http://localhost:5000`

#### Terminal 2 - Frontend
```bash
cd /Users/BookAir/Downloads/RizeOS/frontend
npm start
```
✅ Frontend runs on `http://localhost:3000`

### Step 4: Install Browser Extensions

1. **MetaMask**: https://metamask.io/download/
2. **Phantom**: https://phantom.app/download

---

## 📱 Testing the Application

### Test Flow

1. **Register Account**
   - Go to http://localhost:3000
   - Click "Get Started" or "Register"
   - Fill in: Name, Email, Password
   - ✅ You should be logged in automatically

2. **Complete Profile**
   - Click on your profile icon → "Profile"
   - Add bio: "Full-stack developer with 5 years of experience in React, Node.js, and blockchain development"
   - Click "✨ AI Extract Skills" button
   - ✅ AI should extract skills from your bio
   - Add location, LinkedIn URL
   - Connect wallet (MetaMask or Phantom)
   - Save changes

3. **Browse Jobs**
   - Navigate to "Jobs" tab
   - Use filters (location, skills, job type)
   - Click on any job to view details
   - ✅ View job descriptions and requirements

4. **Post a Job** (Main Feature Demo)
   - Click "Post a Job"
   - Fill in job details:
     - Title: "Senior React Developer"
     - Company: "TechCorp"
     - Description: "We're looking for an experienced React developer..."
     - Location: "Remote"
     - Add skills: React, Node.js, TypeScript
   - Click "✨ AI Enhance" to improve description
   - Click "Continue to Payment"
   
   **Payment Flow**:
   - Connect your wallet if not connected
   - Review platform fee (0.00001 ETH or 0.0001 SOL)
   - Click "Pay & Post Job"
   - Approve transaction in wallet
   - ✅ Job posted successfully!

5. **View Dashboard**
   - Navigate to "Dashboard"
   - See AI-powered recommendations
   - View career tips
   - Check profile stats

6. **AI Features**
   - **Job Matching**: View recommended jobs with match scores
   - **Skill Extraction**: Test in Profile page
   - **Smart Suggestions**: Check dashboard for personalized tips

---

## 🔧 Troubleshooting

### Common Issues

#### 1. MongoDB Connection Error
```
Error: MongoDB Connection Error
```
**Solution**: 
- Check internet connection
- Verify MongoDB Atlas credentials in `.env`
- Ensure IP whitelist in MongoDB Atlas (use 0.0.0.0/0 for testing)

#### 2. Wallet Not Connecting
```
MetaMask/Phantom not detected
```
**Solution**:
- Install MetaMask or Phantom browser extension
- Refresh the page
- Check if extension is enabled
- Try different browser

#### 3. AI Features Not Working
```
AI service error
```
**Solution**:
- Verify Gemini API key in backend `.env`
- Check API key quota/limits
- Review backend logs for specific errors

#### 4. Payment Transaction Fails
```
Transaction failed
```
**Solution**:
- Ensure wallet has sufficient testnet tokens
- Use testnet (Sepolia for ETH, Devnet for Solana)
- Check gas fees
- Try again with higher gas

#### 5. Port Already in Use
```
Error: Port 5000 is already in use
```
**Solution**:
```bash
# macOS/Linux
lsof -ti:5000 | xargs kill -9

# Or change port in backend/.env
PORT=5001
```

---

## 🌐 Deployment Guide

### Option 1: Deploy to Vercel (Frontend) + Render (Backend)

#### Deploy Backend to Render

1. Create account on https://render.com
2. Click "New +" → "Web Service"
3. Connect your GitHub repository
4. Configure:
   - **Name**: job-portal-backend
   - **Environment**: Node
   - **Build Command**: `npm install`
   - **Start Command**: `npm start`
   - **Instance Type**: Free

5. Add Environment Variables:
   - Copy all variables from `backend/.env`
   - Paste in Render dashboard

6. Click "Create Web Service"
7. ✅ Note the deployed URL (e.g., https://job-portal-backend.onrender.com)

#### Deploy Frontend to Vercel

1. Create account on https://vercel.com
2. Click "Add New" → "Project"
3. Import your GitHub repository
4. Configure:
   - **Framework Preset**: Create React App
   - **Root Directory**: frontend
   - **Build Command**: `npm run build`
   - **Output Directory**: build

5. Add Environment Variables:
   ```
   REACT_APP_API_URL=https://job-portal-backend.onrender.com/api
   REACT_APP_ADMIN_WALLET_ETH=your_wallet
   REACT_APP_ADMIN_WALLET_SOL=your_wallet
   ```

6. Click "Deploy"
7. ✅ Your site is live!

### Option 2: Deploy to Railway (Fullstack)

1. Create account on https://railway.app
2. Click "New Project" → "Deploy from GitHub repo"
3. Select your repository

#### Backend Service
- Add service → Select backend folder
- Add environment variables from `.env`
- ✅ Backend deployed

#### Frontend Service
- Add service → Select frontend folder
- Add environment variable: `REACT_APP_API_URL`
- ✅ Frontend deployed

---

## 📊 Database Setup (MongoDB Atlas)

Your MongoDB is already configured, but for reference:

### Collections Created Automatically:
1. **users** - User accounts and profiles
2. **jobs** - Job listings
3. **posts** - Social feed posts
4. **payments** - Blockchain payment records

### Indexes Created:
- User email (unique)
- Job skills (text search)
- Post timestamps

---

## 🧪 Testing Checklist

### Authentication ✅
- [ ] Register new user
- [ ] Login with credentials
- [ ] JWT token stored in localStorage
- [ ] Protected routes redirect to login

### Profile Management ✅
- [ ] Update profile information
- [ ] AI skill extraction works
- [ ] Connect MetaMask wallet
- [ ] Connect Phantom wallet
- [ ] Save changes persist

### Job Posting ✅
- [ ] Fill job form
- [ ] AI description enhancement
- [ ] Add/remove skills
- [ ] Connect wallet
- [ ] Payment transaction
- [ ] Job appears in listings

### Job Browsing ✅
- [ ] View all jobs
- [ ] Filter by skills
- [ ] Filter by location
- [ ] Search jobs
- [ ] View job details
- [ ] Apply for job

### AI Features ✅
- [ ] Skill extraction from bio
- [ ] Job match scoring
- [ ] Recommended jobs
- [ ] Career suggestions
- [ ] Cover letter generation

### Web3 Integration ✅
- [ ] MetaMask connects
- [ ] Phantom connects
- [ ] Wallet address displays
- [ ] Payment transaction
- [ ] Transaction verification

---

## 📹 Demo Video Script

### 1. Introduction (2 minutes)
"Hi, I'm [Your Name]. I built this Job & Networking Portal for the RizeOS internship assessment. This platform combines Web3 blockchain payments with AI-powered features to revolutionize job searching and hiring."

**Show**: Landing page, explain the problem you're solving

### 2. Tech Stack Overview (2 minutes)
"The tech stack includes:
- React + Tailwind CSS for a responsive frontend
- Node.js + Express for the backend API
- MongoDB Atlas for database
- Ethereum/Solana for blockchain payments
- Google Gemini AI for intelligent features"

**Show**: Code structure, highlight key files

### 3. User Flow Demo (5 minutes)

#### Registration & Profile
"Let me create a new account..."
**Show**: 
- Registration process
- Profile completion
- AI skill extraction in action
- Wallet connection

#### Job Posting with Payment
"Now I'll post a job. This requires blockchain payment..."
**Show**:
- Job form filling
- AI description enhancement
- Payment flow step-by-step
- Transaction confirmation
- Job appearing in listings

#### Job Browsing & Matching
"Let's browse jobs and see AI matching..."
**Show**:
- Job search with filters
- AI match scores
- Recommended jobs
- Job details

### 4. AI Features Deep Dive (3 minutes)
"The AI integration uses Google Gemini for several features..."
**Show**:
- Skill extraction code
- Job matching algorithm
- API integration
- Live AI responses

### 5. Web3 Integration (3 minutes)
"The blockchain integration supports both Ethereum and Solana..."
**Show**:
- Web3Context code
- Payment verification process
- Transaction on blockchain explorer
- Payment model code

### 6. UI/UX Design (2 minutes)
"The design prioritizes user experience with..."
**Show**:
- Responsive design (resize browser)
- Mobile view
- Loading states
- Error handling
- Smooth animations

### 7. GTM Strategy (3 minutes)
"For go-to-market, I've developed a comprehensive strategy..."
**Show**: GTM_STRATEGY.md
- Target personas
- 3-month roadmap
- ₹5,000 marketing budget allocation
- Revenue streams
- Financial projections

### 8. Future Roadmap (2 minutes)
"Future enhancements include..."
- Mobile apps
- Video interviews
- Skill verification
- Recruitment analytics
- International expansion

**End**: "Thank you for watching. All code is available on GitHub, and the app is deployed at [URL]."

---

## 🎯 Key Features to Highlight

1. ✅ **Full-Stack Implementation** - Complete MERN stack
2. ✅ **Web3 Payments** - Real blockchain integration
3. ✅ **AI-Powered** - Multiple Gemini AI features
4. ✅ **Responsive Design** - Mobile-first approach
5. ✅ **Professional UI** - Production-ready interface
6. ✅ **Secure Authentication** - JWT implementation
7. ✅ **Real-time Features** - Dynamic updates
8. ✅ **Scalable Architecture** - Clean, modular code

---

## 📞 Support & Resources

### Documentation
- README.md - Project overview
- GTM_STRATEGY.md - Business strategy
- This file - Setup guide

### API Documentation
All endpoints documented in README.md

### Demo Credentials (for testing)
After deployment, create a test account:
- Email: demo@jobhub.com
- Password: demo123

### Get Testnet Tokens
- **Ethereum (Sepolia)**: https://sepoliafaucet.com/
- **Solana (Devnet)**: https://solfaucet.com/

---

## ✅ Final Checklist Before Submission

### Code
- [ ] All features working locally
- [ ] No console errors
- [ ] Code is clean and commented
- [ ] Environment variables documented

### Deployment
- [ ] Backend deployed and accessible
- [ ] Frontend deployed and accessible
- [ ] Database connected
- [ ] Environment variables set correctly

### Documentation
- [ ] README.md complete
- [ ] GTM_STRATEGY.md complete
- [ ] Setup guide complete
- [ ] Code comments added

### Demo Video
- [ ] Introduction recorded
- [ ] Tech walkthrough complete
- [ ] All features demonstrated
- [ ] GTM strategy explained
- [ ] Video uploaded to Google Drive
- [ ] Link is public/accessible

### Repository
- [ ] GitHub repository created
- [ ] Code pushed to GitHub
- [ ] .gitignore includes .env files
- [ ] README is displayed properly

---

## 🎉 You're Ready!

Your Job & Networking Portal is complete with:
- ✅ Full authentication system
- ✅ Job posting and browsing
- ✅ Web3 blockchain payments
- ✅ AI-powered features
- ✅ Professional UI/UX
- ✅ Comprehensive documentation
- ✅ GTM strategy
- ✅ Deployment-ready code

**Next Steps:**
1. Test everything locally
2. Deploy to production
3. Record demo video
4. Submit your application

Good luck with your RizeOS internship application! 🚀
