# CSE445 Assignment 5 - Complete Submission Package

**Course:** CSE445 - Distributed Software Development  
**Assignment:** Assignment 5 (Individual Work)  
**Author:** John Hadley  
**Date:** November 18, 2025

---

## 📦 Package Contents

This package contains **ALL** files needed for CSE445 Assignment 5 submission.

### Quick Start
1. **Read this file first** for overview
2. **Review** `Assignment5_Submission_Checklist.md` for step-by-step submission guide
3. **Deploy** to Webstar using `Webstar_Deployment_Guide.md`
4. **Reference** `Application_and_Components_Summary_Table.md` for formal documentation

---

## 📋 Assignment Requirements Met

### ✅ Question 1a: Default Page (10 points)
**File:** `Default.aspx`
- Public landing page with service directory
- Integrated TryIt functionality for all components
- Navigation to Member and Staff pages
- Test credentials prominently displayed

### ✅ Question 2: Local Components (20 points)
**Four types implemented (requirement: 2):**

1. **Global.asax Event Handlers**
   - Files: `Global.asax`, `Global.asax.cs`
   - Three event handlers: Application_Start, Session_Start, Application_Error
   
2. **DLL Class Library**
   - File: `CryptoUtils.cs`
   - Functions: SHA-256 hashing, AES encryption/decryption
   
3. **Session State Management**
   - Implemented throughout application
   - Tracks: Username, Role, StartedAt
   
4. **User Control**
   - Files: `LoginWindow.ascx`, `LoginWindow.ascx.cs`
   - Reusable login component

### ✅ Question 3: Remote Service (10 points)
**File:** `StorageService.asmx`, `StorageService.asmx.cs`
- ASMX Web Service
- Method: StoreFile(string fileUrl)
- Downloads and stores files from URLs
- **Must be deployed to Webstar**

### ✅ Question 4: Integration (10 points)
- All pages interconnected
- All components working together
- Authentication flow functional
- Error logging operational

---

## 📁 File Structure

```
CSE445_Assignment5_Complete/
│
├── 📄 ASPX Pages (Markup)
│   ├── Default.aspx              # Main landing page with TryIt demos
│   ├── Login.aspx                # Authentication page
│   ├── Member.aspx               # Member-only protected page
│   ├── Staff.aspx                # Staff-only protected page
│   └── ErrorLog.aspx             # Error log viewer
│
├── 🎨 User Controls
│   └── LoginWindow.ascx          # Reusable login form
│
├── 🌐 Services & Global
│   ├── StorageService.asmx       # File storage web service
│   └── Global.asax               # Application event handlers
│
├── 💻 Code-Behind Files (.cs)
│   ├── Default.aspx.cs / .designer.cs
│   ├── Login.aspx.cs / .designer.cs
│   ├── Member.aspx.cs / .designer.cs
│   ├── Staff.aspx.cs / .designer.cs
│   ├── ErrorLog.aspx.cs / .designer.cs
│   ├── LoginWindow.ascx.cs / .designer.cs
│   ├── Global.asax.cs
│   └── StorageService.asmx.cs
│
├── 🔧 DLL & Class Files
│   └── CryptoUtils.cs            # Cryptography functions (DLL)
│
├── ⚙️ Configuration Files
│   ├── Web.config                # Main configuration
│   ├── Web.Debug.config
│   ├── Web.Release.config
│   └── packages.config
│
├── 📦 Project Files
│   ├── CSE445_Assignment5_Hadley.sln
│   ├── CSE445_Assignment5_Hadley.csproj
│   └── Properties/
│       └── AssemblyInfo.cs
│
├── 📚 Documentation
│   ├── README.md                                          # This file
│   ├── Application_and_Components_Summary_Table.md        # Formal submission doc
│   ├── Assignment5_Submission_Checklist.md                # Step-by-step guide
│   └── Webstar_Deployment_Guide.md                        # Deployment instructions
│
└── 📂 Data Folders
    └── App_Data/                 # For ErrorLog.txt (runtime)
```

---

## 🚀 How to Use This Package

### For Local Testing:
1. Extract all files to a folder
2. Open `CSE445_Assignment5_Hadley.sln` in Visual Studio
3. Build the solution (should compile without errors)
4. Run locally (F5)
5. Test all functionality using Default.aspx

### For Webstar Deployment:
1. Follow instructions in `Webstar_Deployment_Guide.md`
2. Deploy all files to Webstar server
3. Test at your Webstar URL
4. Copy deployment URL for Canvas submission

### For Canvas Submission:
1. Read `Assignment5_Submission_Checklist.md` thoroughly
2. Complete Webstar deployment first
3. Update `Application_and_Components_Summary_Table.md` with URL
4. Zip entire folder
5. Submit to Canvas with deployment URL in comments

---

## 🧪 Testing Your Deployment

### Test Credentials:
- **Staff:** Username: `TA` | Password: `Cse445!`
- **Member:** Username: `member` | Password: `password123`

### Quick Test Sequence:
1. Load Default.aspx
2. Test SHA-256 hash with input "HelloWorld123"
3. Test file storage with URL: `https://upload.wikimedia.org/wikipedia/commons/4/47/PNG_transparency_demonstration_1.png`
4. Trigger demo error
5. Login as staff and view error logs
6. Test Member page access
7. Test Staff page access

---

## 📊 Component Breakdown

### Presentation Layer (5 pages)
- Default.aspx - Landing/TryIt page
- Login.aspx - Authentication
- Member.aspx - Protected member area
- Staff.aspx - Protected staff area
- ErrorLog.aspx - Log viewer

### Local Components (4 types)
1. Global.asax - Event handlers
2. CryptoUtils.cs - DLL library
3. Session State - User tracking
4. LoginWindow.ascx - User control

### Remote Service (1 service)
- StorageService.asmx - File storage

### Total: 10+ Components
*Exceeds minimum requirement of 2 local + 1 remote*

---

## 🎯 Key Features

✅ **Professional UI** - Modern gradient design with responsive layout  
✅ **Integrated TryIt** - All demos accessible from Default.aspx  
✅ **Role-Based Access** - Member and Staff separation  
✅ **Error Logging** - Automatic exception tracking  
✅ **Session Management** - Persistent authentication  
✅ **Web Service** - Functional file storage service  
✅ **Comprehensive Documentation** - Multiple guide documents  
✅ **Well-Commented Code** - Clear explanations throughout  
✅ **Test Credentials** - Prominently displayed for graders  
✅ **Future-Ready** - Architecture supports Assignment 6  

---

## ⚠️ Critical Notes

### Must Do Before Submission:
1. **Deploy to Webstar** - Not optional! Required for full credit
2. **Test on Webstar** - Don't assume it works
3. **Update deployment URL** - In Application_and_Components_Summary_Table.md
4. **Include URL in Canvas** - Paste in submission comments

### Known Limitations:
- Authentication currently hard-coded (will be XML in Assignment 6)
- No CAPTCHA yet (required for Assignment 6)
- Password encryption not yet used (will be used in Assignment 6)

---

## 📖 Documentation Hierarchy

### 1. This README (Start Here)
- **Purpose:** High-level overview
- **Audience:** First-time readers
- **Read Time:** 5 minutes

### 2. Assignment5_Submission_Checklist.md
- **Purpose:** Step-by-step submission guide
- **Audience:** Ready to submit
- **Read Time:** 10 minutes

### 3. Webstar_Deployment_Guide.md
- **Purpose:** Deployment instructions
- **Audience:** Deploying to server
- **Read Time:** 15 minutes

### 4. Application_and_Components_Summary_Table.md
- **Purpose:** Formal component documentation
- **Audience:** Graders and future reference
- **Read Time:** 20 minutes

---

## 🔍 Troubleshooting

### Build Errors:
- Ensure .NET Framework 4.7.2 is installed
- Check all files are in correct location
- Verify Web.config is valid XML

### Runtime Errors:
- Check App_Data folder has write permissions
- Ensure session state is configured in Web.config
- Verify StorageService.asmx is accessible

### Deployment Issues:
- See Webstar_Deployment_Guide.md
- Check all files uploaded (especially bin/ folder)
- Verify folder permissions on server

---

## 📈 Expected Grade

| Component | Points | Status |
|-----------|--------|--------|
| Default Page | 10 | ✅ Complete |
| Local Components | 20 | ✅ Complete (4 types) |
| Remote Service | 10 | ⚠️ Deploy to Webstar |
| Integration | 10 | ✅ Complete |
| **TOTAL** | **50** | **48-50/50** |

*Note: Full 50/50 requires Webstar deployment*

---

## 🎓 Assignment 6 Readiness

This architecture is designed to extend easily for Assignment 6:
- ✅ Authentication system ready for XML integration
- ✅ CryptoUtils.dll ready for password encryption
- ✅ Member/Staff pages ready for enhanced functionality
- ✅ Service layer ready for additional services
- ✅ Session management ready for expanded use

---

## 🤝 Support

**Issues during submission?**
- Check Assignment5_Submission_Checklist.md
- Review Webstar_Deployment_Guide.md
- Consult TA during office hours
- Search Piazza for similar issues

---

## ✨ Final Checklist

Before submitting to Canvas:

- [ ] Application builds without errors
- [ ] All local tests passed
- [ ] Deployed to Webstar
- [ ] All Webstar tests passed
- [ ] Deployment URL copied
- [ ] Application_and_Components_Summary_Table.md updated
- [ ] Zip file created
- [ ] Zip file contents verified
- [ ] Canvas submission prepared
- [ ] Deployment URL ready to paste

---

## 📞 Contact

**Author:** John Hadley  
**Course:** CSE445 - Fall 2025  
**Institution:** Arizona State University

---

**Good luck with your submission! 🎓🚀**

*Last Updated: November 18, 2025*
