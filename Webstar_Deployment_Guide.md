# Webstar Deployment Guide - CSE445 Assignment 5

## Prerequisites
- Access to ASU Webstar server (webstar.asu.edu)
- FTP client (FileZilla recommended) or Visual Studio Publish feature
- Your Webstar credentials

---

## Option 1: Deploy Using Visual Studio (Recommended)

### Step 1: Configure Publish Profile
1. Right-click your project in Solution Explorer
2. Select **Publish...**
3. Click **New Profile**
4. Choose **FTP** as the publish method
5. Enter the following settings:
   - **Server:** `ftp://webstar.asu.edu`
   - **Site path:** `/asurite/` (replace 'asurite' with your ASU ID)
   - **Username:** Your ASURITE username
   - **Password:** Your ASURITE password
   - **Destination URL:** `https://webstar.asu.edu/~asurite/` (replace with your ASURITE)

### Step 2: Publish
1. Click **Publish** button
2. Wait for files to upload
3. Visual Studio will show publish progress

### Step 3: Verify Deployment
1. Navigate to: `https://webstar.asu.edu/~asurite/Default.aspx`
2. Test all functionality

---

## Option 2: Deploy Using FileZilla

### Step 1: Connect to Webstar
1. Open FileZilla
2. Enter connection details:
   - **Host:** `webstar.asu.edu`
   - **Username:** Your ASURITE username
   - **Password:** Your ASURITE password
   - **Port:** 21 (FTP) or 22 (SFTP)
3. Click **Quickconnect**

### Step 2: Upload Files
1. Navigate to your project's publish folder or bin folder on local machine
2. On remote server, navigate to `/asurite/` directory
3. Create a folder for your assignment (e.g., `CSE445_Assignment5`)
4. Upload ALL files from your project:
   - All .aspx files
   - All .ascx files
   - .asmx files
   - Global.asax
   - Web.config
   - bin/ folder (entire folder with DLLs)
   - App_Data/ folder (create empty if doesn't exist)

### Step 3: Set Permissions
1. Right-click on `App_Data` folder
2. Set permissions to 755 or 777 (to allow write access for error log)
3. If UploadedFiles folder exists, set same permissions

### Step 4: Verify Deployment
1. Navigate to: `https://webstar.asu.edu/~asurite/CSE445_Assignment5/Default.aspx`
2. Test all functionality

---

## Critical Files Checklist

Make sure these files are uploaded:

### Root Directory:
- [ ] Default.aspx
- [ ] Login.aspx
- [ ] Member.aspx
- [ ] Staff.aspx
- [ ] ErrorLog.aspx
- [ ] LoginWindow.ascx
- [ ] Global.asax
- [ ] StorageService.asmx
- [ ] Web.config

### bin/ Directory:
- [ ] CSE445_Assignment5_Hadley.dll (your compiled application)
- [ ] All other DLL dependencies

### App_Data/ Directory:
- [ ] (This folder should exist, even if empty)
- [ ] Ensure write permissions are set

---

## Testing Your Deployment

After deploying, test in this order:

### 1. Test Default Page
URL: `https://webstar.asu.edu/~asurite/CSE445_Assignment5/Default.aspx`
- [ ] Page loads without errors
- [ ] Service directory displays
- [ ] Styling appears correctly

### 2. Test SHA-256 Hash Function
- [ ] Enter text in hash demo
- [ ] Click "Compute Hash"
- [ ] Verify hash is displayed

### 3. Test StorageService (CRITICAL)
- [ ] Enter URL: `https://upload.wikimedia.org/wikipedia/commons/4/47/PNG_transparency_demonstration_1.png`
- [ ] Click "Store File"
- [ ] Verify success message
- [ ] Try accessing the stored file URL

### 4. Test Error Logging
- [ ] Click "Trigger Demo Error"
- [ ] Log in as staff (TA / Cse445!)
- [ ] Navigate to Staff page
- [ ] Click "View Error Logs"
- [ ] Verify error is logged

### 5. Test Login System
- [ ] Login as member (member / password123)
- [ ] Verify access to Member page
- [ ] Logout
- [ ] Login as staff (TA / Cse445!)
- [ ] Verify access to Staff page
- [ ] Test Error Log viewing

---

## Common Deployment Issues and Solutions

### Issue 1: "Could not load file or assembly..."
**Solution:** Make sure the entire bin/ folder is uploaded with all DLL files

### Issue 2: 500 Internal Server Error
**Solution:** 
- Check Web.config for syntax errors
- Ensure targetFramework matches server (.NET 4.x)
- Check server error logs if available

### Issue 3: Error Log Not Writing
**Solution:**
- Check App_Data folder exists
- Set folder permissions to 755 or 777
- Create ErrorLog.txt manually if needed with write permissions

### Issue 4: StorageService Not Working
**Solution:**
- Verify .asmx file is uploaded
- Check Web.config has correct system.serviceModel settings
- Ensure service namespace matches in both .asmx and .asmx.cs

### Issue 5: Images/CSS Not Loading
**Solution:**
- Check relative paths in .aspx files
- Ensure all resource files are uploaded
- Verify folder structure matches local development

### Issue 6: Session State Not Working
**Solution:**
- Check Web.config has sessionState configuration
- Verify InProc mode is supported on server
- Check session timeout setting

---

## Update Your Submission

After successful deployment:

1. **Copy your deployment URL**
   - Example: `https://webstar.asu.edu/~jhadle10/CSE445_Assignment5/Default.aspx`

2. **Update Application_and_Components_Summary_Table.md**
   - Find the line: `**WebStrar Deployment URL:** [TO BE ADDED AFTER DEPLOYMENT]`
   - Replace with your actual URL

3. **Test all functionality at the deployed URL**

4. **Take screenshots if needed** (optional but recommended for your records)

5. **Submit to Canvas:**
   - Zip all your project files (entire solution)
   - Include updated Application_and_Components_Summary_Table.md
   - Include your deployment URL in submission comments

---

## Submission Checklist

Before submitting to Canvas:

- [ ] All files compiled without errors locally
- [ ] Deployed to Webstar successfully
- [ ] Tested all TryIt functionality on Webstar
- [ ] StorageService is accessible at Webstar URL
- [ ] Login system works (both member and staff)
- [ ] Error logging works and is viewable
- [ ] Updated Application_and_Components_Summary_Table.md with deployment URL
- [ ] Zipped entire solution for Canvas submission
- [ ] Verified zip file contains all necessary files
- [ ] Deployment URL included in Canvas submission comments

---

## Canvas Submission Format

Create a zip file containing:
```
CSE445_Assignment5_Hadley.zip
├── CSE445_Assignment5_Hadley.sln
├── CSE445_Assignment5_Hadley/
│   ├── Default.aspx
│   ├── Default.aspx.cs
│   ├── Login.aspx
│   ├── Login.aspx.cs
│   ├── Member.aspx
│   ├── Member.aspx.cs
│   ├── Staff.aspx
│   ├── Staff.aspx.cs
│   ├── ErrorLog.aspx
│   ├── ErrorLog.aspx.cs
│   ├── LoginWindow.ascx
│   ├── LoginWindow.ascx.cs
│   ├── Global.asax
│   ├── Global.asax.cs
│   ├── StorageService.asmx
│   ├── StorageService.asmx.cs
│   ├── CryptoUtils.cs
│   ├── Web.config
│   ├── [all designer files]
│   ├── bin/ (folder)
│   ├── App_Data/ (folder)
│   ├── Properties/
│   │   └── AssemblyInfo.cs
│   └── packages.config
├── Application_and_Components_Summary_Table.md
├── README.md
└── Webstar_Deployment_Guide.md (this file)
```

---

## Important Notes

1. **Assignment 5 requires Webstar deployment** - Without deployment, you'll lose points (as stated in assignment doc)

2. **Test on Webstar before submitting** - Don't assume it works just because it works locally

3. **Keep your deployment URL** - You'll need it for Assignment 6 integration

4. **StorageService is critical** - This is your web service component and must be accessible online

5. **Document any issues** - If something doesn't work on Webstar, document it in your submission

---

## Support Resources

- **Webstar Documentation:** Check ASU's IT documentation for Webstar
- **TA Office Hours:** Bring specific deployment issues to TA
- **Piazza/Discussion Board:** Search for common deployment issues
- **Web.config Troubleshooting:** Most issues are configuration-related

---

**Good luck with your deployment!**
