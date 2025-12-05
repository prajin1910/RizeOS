# 🎯 GET STARTED - Absolute Beginner's Guide

This guide will walk you through setting up and running the Job & Networking Portal project **step by step**, even if you've never done this before.

---

## ⏱️ Time Required
- **Setup**: 15-20 minutes
- **Testing**: 10-15 minutes
- **Total**: 30-35 minutes

---

## 📋 Prerequisites Checklist

Before starting, make sure you have these installed:

### 1. Node.js (Required)
Check if installed:
```bash
node --version
```

**If you see a version number** (like v16.x.x or higher): ✅ You're good!

**If you see "command not found"**: ❌ Install Node.js
- Visit: https://nodejs.org/
- Download the **LTS version** (recommended)
- Run the installer
- Restart your terminal

### 2. Git (Optional, for GitHub submission)
Check if installed:
```bash
git --version
```

**If you see a version number**: ✅ You're good!

**If you see "command not found"**: Install Git
- Visit: https://git-scm.com/downloads
- Download for macOS
- Run the installer

### 3. Web Browser (Required)
- ✅ Chrome, Firefox, or Edge (any modern browser)

### 4. Crypto Wallet (For testing Web3 features)
- **MetaMask** (for Ethereum): https://metamask.io
- **Phantom** (for Solana): https://phantom.app
- Install as browser extension
- Create a new wallet (save your seed phrase!)

---

## 🚀 Setup Instructions

### Step 1: Navigate to Project
```bash
cd /Users/BookAir/Downloads/RizeOS
```

### Step 2: Setup Environment Variables

#### Backend Environment
```bash
# Copy the example file
cp backend/.env.example backend/.env

# Open the file
open -a TextEdit backend/.env
```

**Edit these values:**
1. **JWT_SECRET**: Generate a random secret
   ```bash
   openssl rand -base64 32
   ```
   Copy the output and replace `your_super_secure_jwt_secret_key_minimum_32_characters`

2. **ADMIN_WALLET_ETH**: Your MetaMask wallet address
   - Open MetaMask extension
   - Click on your account name at the top
   - Click "Copy address"
   - Paste it here

3. **ADMIN_WALLET_SOL**: Your Phantom wallet address
   - Open Phantom extension
   - Click on your wallet address
   - Click "Copy address"
   - Paste it here

**MongoDB and Gemini API are already configured!** ✅

Save and close the file.

#### Frontend Environment
```bash
# Copy the example file
cp frontend/.env.example frontend/.env

# Open the file
open -a TextEdit frontend/.env
```

**Edit the same wallet addresses:**
- `REACT_APP_ADMIN_WALLET_ETH`: Same as backend
- `REACT_APP_ADMIN_WALLET_SOL`: Same as backend

Save and close the file.

### Step 3: Install Dependencies

#### Install Backend Dependencies
```bash
cd backend
npm install
```

**Wait for installation** (1-2 minutes). You'll see a progress bar.

#### Install Frontend Dependencies
```bash
cd ../frontend
npm install
```

**Wait for installation** (2-3 minutes). You'll see a progress bar.

---

## ▶️ Running the Application

### Start Backend Server

**Open Terminal 1:**
```bash
cd /Users/BookAir/Downloads/RizeOS/backend
npm start
```

**You should see:**
```
Server is running on port 5000
MongoDB Connected: cluster0-shard-00-00.mperr.mongodb.net
```

✅ **Backend is running!** Leave this terminal open.

### Start Frontend Server

**Open Terminal 2** (new terminal window/tab):
```bash
cd /Users/BookAir/Downloads/RizeOS/frontend
npm start
```

**You should see:**
```
Compiled successfully!

You can now view the app in the browser.

  Local:            http://localhost:3000
```

✅ **Frontend is running!** Your browser should open automatically.

**If browser doesn't open:** Visit http://localhost:3000 manually

---

## 🧪 Testing the Application

### Test 1: Registration (2 minutes)

1. **Navigate to**: http://localhost:3000
2. **Click**: "Get Started" or "Register"
3. **Fill the form**:
   - Name: Test User
   - Email: test@example.com
   - Password: Test123!
4. **Click**: "Sign Up"
5. **Expected**: Redirect to Dashboard

✅ **Success!** You've created an account.

### Test 2: Profile Setup (3 minutes)

1. **Click**: "Profile" in navigation
2. **Fill the form**:
   - Bio: "Full-stack developer with experience in React, Node.js, and Python"
   - LinkedIn: https://linkedin.com/in/yourprofile
   - GitHub: https://github.com/yourusername
3. **Click**: "✨ AI Extract Skills"
4. **Wait** 2-3 seconds
5. **Expected**: Skills automatically filled (React, Node.js, Python, etc.)
6. **Click**: "Update Profile"

✅ **Success!** AI extracted your skills.

### Test 3: Wallet Connection (2 minutes)

**Make sure MetaMask is installed!**

1. **Still on Profile page**
2. **Click**: "Connect MetaMask"
3. **MetaMask popup appears**
4. **Click**: "Next" → "Connect"
5. **Expected**: Wallet address displayed
6. **Success message**: "Wallet connected successfully!"

✅ **Success!** Web3 wallet connected.

### Test 4: Job Posting with Blockchain Payment (5 minutes)

**This is the main feature!**

#### Get Test Tokens (one-time setup)
Before posting, you need test Ethereum:

1. **Switch MetaMask to test network**:
   - Open MetaMask
   - Click network dropdown (usually "Ethereum Mainnet")
   - Toggle "Show test networks"
   - Select "Sepolia Test Network"

2. **Get free test ETH**:
   - Visit: https://sepoliafaucet.com
   - Enter your wallet address
   - Click "Send Me ETH"
   - Wait 30 seconds

#### Post a Job

1. **Click**: "Post Job" in navigation
2. **Fill the form**:
   - Title: "Senior React Developer"
   - Company: "TechCorp Inc"
   - Description: "We are looking for an experienced React developer"
   - Location: "San Francisco, CA"
   - Job Type: Full-time
   - Work Mode: Remote
   - Add Skills: React, TypeScript
3. **Click**: "✨ AI Enhance" (optional)
4. **Wait** for AI to improve description
5. **Click**: "Continue to Payment"
6. **Review**: Platform fee: 0.00001 ETH
7. **Click**: "Pay & Post Job"
8. **MetaMask popup appears**
9. **Click**: "Confirm" in MetaMask
10. **Wait** 10-30 seconds for confirmation
11. **Expected**: Success screen with transaction hash

✅ **Success!** You posted a job with blockchain payment!

**View on blockchain**:
- Click the transaction hash link
- Opens Etherscan (blockchain explorer)
- You can see your transaction on the blockchain!

### Test 5: Browse Jobs with AI Matching (3 minutes)

1. **Click**: "Jobs" in navigation
2. **See**: Your posted job and others
3. **Notice**: Match scores (e.g., "Match: 87%")
4. **Click** on a job with high match
5. **See**: 
   - Job details
   - Your match score
   - Strengths (matched skills)
   - Gaps (missing skills)
   - AI recommendation

✅ **Success!** AI is matching jobs to your profile.

### Test 6: Dashboard (1 minute)

1. **Click**: "Dashboard" in navigation
2. **See**:
   - Your stats (profile views, connections, etc.)
   - Recommended jobs (AI-powered)
   - AI career tips
   - Suggested connections

✅ **Success!** Personalized dashboard working.

---

## 🎉 Congratulations!

You've successfully:
- ✅ Set up the entire project
- ✅ Tested authentication
- ✅ Used AI for skill extraction
- ✅ Connected a Web3 wallet
- ✅ Made a blockchain transaction
- ✅ Tested AI job matching
- ✅ Explored the dashboard

**Your project is fully functional!** 🚀

---

## 🔧 Troubleshooting

### Problem: "npm: command not found"
**Solution**: Install Node.js from https://nodejs.org/

### Problem: Backend won't start
**Solution**:
```bash
cd backend
rm -rf node_modules
npm install
npm start
```

### Problem: Frontend won't start
**Solution**:
```bash
cd frontend
rm -rf node_modules
npm install
npm start
```

### Problem: "MongoDB connection error"
**Solution**: Check your internet connection. The MongoDB URI is already configured and should work.

### Problem: MetaMask not connecting
**Solution**:
1. Install MetaMask extension
2. Create/import wallet
3. Refresh the page
4. Try again

### Problem: "Port 3000 already in use"
**Solution**:
```bash
lsof -ti:3000 | xargs kill -9
npm start
```

### Problem: "Port 5000 already in use"
**Solution**:
```bash
lsof -ti:5000 | xargs kill -9
npm start
```

### Problem: Transaction failing
**Solution**:
1. Make sure you're on Sepolia Test Network
2. Make sure you have test ETH
3. Check transaction in MetaMask
4. Try with a smaller amount

### Problem: AI features not working
**Solution**: The Gemini API key is already configured. Check if:
1. Backend is running
2. You have internet connection
3. Check backend terminal for errors

---

## 🎬 Next Steps

### 1. Record Demo Video
Follow: `DEMO_VIDEO_SCRIPT.md`
- 15-20 minute walkthrough
- Show all features
- Explain technology
- Present GTM strategy

### 2. Deploy to Production
Follow: `SETUP_GUIDE.md`
- Deploy backend to Render
- Deploy frontend to Vercel
- Update environment variables
- Test production deployment

### 3. Submit Project
Follow: `SUBMISSION_CHECKLIST.md`
- Push code to GitHub
- Upload demo video
- Prepare submission email
- Submit to RizeOS

---

## 📚 Additional Resources

- **Full Documentation**: `README.md`
- **Deployment Guide**: `SETUP_GUIDE.md`
- **Business Plan**: `GTM_STRATEGY.md`
- **Quick Commands**: `QUICK_REFERENCE.md`
- **Project Structure**: `PROJECT_STRUCTURE.md`

---

## ❓ Need Help?

1. Check `QUICK_REFERENCE.md` for common commands
2. Check `SETUP_GUIDE.md` for detailed troubleshooting
3. Review backend terminal for API errors
4. Review browser console (F12) for frontend errors

---

## 🎯 You're Ready!

You now have a **fully functional** job portal with:
- Web3 blockchain payments
- AI-powered features
- Professional UI
- Complete backend API
- Production-ready code

**Great job!** 👏

Now you can:
- Record your demo video
- Deploy to production
- Submit your project
- Show it to the world!

**Good luck with your submission!** 🚀
