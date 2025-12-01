# CSE445 Assignment 5 - Application and Components Summary Table

**Author:** John Hadley  
**Date:** November 18, 2025  
**Percentage of Overall Contribution:** Hadley: 100% (Individual work)

---

## Deployment Information

**WebStrar Deployment URL:** [TO BE ADDED AFTER DEPLOYMENT]  
**Default Page:** Default.aspx  

**Test Credentials:**
- **Staff Account:** Username: `TA` | Password: `Cse445!`
- **Member Account:** Username: `member` | Password: `password123`

---

## Application Overview

This is a service-oriented ASP.NET Web Forms application demonstrating multi-tier architecture with:
- Presentation layer (ASPX pages)
- Local components (DLL, User Control, Global.asax, Session State)
- Remote services (ASMX Web Service)
- Data management (Session state, file storage)

All TryIt functionality is integrated into the Default.aspx page for easy testing.

---

## Components Summary Table

| Provider Name | Page/Component Type | Component Description | Actual Resources and Methods Used | Where Used/Tested |
|---------------|---------------------|----------------------|-----------------------------------|-------------------|
| **Hadley** | ASPX Page | **Default.aspx** - Public landing page with service directory, TryIt demos, and navigation | GUI design with C# code-behind, GridView for service directory | Direct access at root URL |
| **Hadley** | ASPX Page | **Login.aspx** - User authentication page with role-based redirect | Uses LoginWindow user control, Session state management | Accessed via Member/Staff page buttons when not logged in |
| **Hadley** | ASPX Page | **Member.aspx** - Protected member-only page | Session-based access control, checks for "Member" role | Button on Default.aspx, requires login |
| **Hadley** | ASPX Page | **Staff.aspx** - Protected staff-only page with admin tools | Session-based access control, checks for "Staff" role | Button on Default.aspx, requires staff login |
| **Hadley** | ASPX Page | **ErrorLog.aspx** - Staff-only error log viewer | Reads from App_Data/ErrorLog.txt, displays logged errors | Link from Staff.aspx |
| **Hadley** | User Control (ASCX) | **LoginWindow.ascx** - Reusable login form<br/>**Inputs:** Username (string), Password (string)<br/>**Output:** Redirects to appropriate page based on role | C# code-behind with authentication logic, Session state management | Embedded in Login.aspx |
| **Hadley** | Global.asax | **Application_Start** - Initializes application<br/>**Inputs:** None<br/>**Output:** Sets Application["AppStartTime"] | Global.asax.cs event handler | Fires on application start |
| **Hadley** | Global.asax | **Session_Start** - Tracks session creation<br/>**Inputs:** None<br/>**Output:** Sets Session["StartedAt"] | Global.asax.cs event handler | Fires on each new session |
| **Hadley** | Global.asax | **Application_Error** - Logs unhandled exceptions<br/>**Inputs:** Exception from Server.GetLastError()<br/>**Output:** Appends to App_Data/ErrorLog.txt | Global.asax.cs event handler with file I/O | Demonstrated via "Trigger Demo Error" button on Default.aspx |
| **Hadley** | DLL Class Library | **CryptoUtils.ComputeSHA256()**<br/>**Input:** String<br/>**Output:** SHA-256 hash (hex string) | System.Security.Cryptography library, SHA256.Create() | TryIt section on Default.aspx with text input |
| **Hadley** | DLL Class Library | **CryptoUtils.EncryptAES()**<br/>**Input:** plainText (string), key (string)<br/>**Output:** Base64 encrypted string | System.Security.Cryptography library, AES encryption | Available for Assignment 6 use |
| **Hadley** | DLL Class Library | **CryptoUtils.DecryptAES()**<br/>**Input:** cipherText (string), key (string)<br/>**Output:** Decrypted plaintext string | System.Security.Cryptography library, AES decryption | Available for Assignment 6 use |
| **Hadley** | Session State | **Session["Username"]** - Stores logged-in username | ASP.NET Session State (InProc mode) | Set in LoginWindow.ascx, used throughout app |
| **Hadley** | Session State | **Session["Role"]** - Stores user role (Member/Staff) | ASP.NET Session State (InProc mode) | Set in LoginWindow.ascx, used for access control |
| **Hadley** | Session State | **Session["StartedAt"]** - Tracks session start time | ASP.NET Session State (InProc mode) | Set in Global.asax Session_Start |
| **Hadley** | Application State | **Application["AppStartTime"]** - Tracks application start time | ASP.NET Application State | Set in Global.asax Application_Start |
| **Hadley** | ASMX Web Service | **StorageService.StoreFile()**<br/>**Input:** fileUrl (string) - URL of file to download<br/>**Output:** String - relative URL to stored file or error message | WebClient for HTTP download, File I/O for storage, creates ~/UploadedFiles/ directory | TryIt section on Default.aspx with URL input |

---

## Component Details

### 1. Presentation Layer (ASPX Pages)

#### Default.aspx
- **Purpose:** Main landing page with integrated TryIt functionality
- **Features:**
  - Service directory table listing all components
  - TryIt demo for SHA-256 hash function
  - TryIt demo for file storage web service
  - TryIt demo for Global.asax error logging
  - Navigation to Member and Staff pages
  - Welcome panel for logged-in users
  - Test credentials display
- **Testing:** Direct access at application root

#### Login.aspx
- **Purpose:** User authentication page
- **Features:**
  - Integrates LoginWindow user control
  - Handles login redirection
  - ReturnUrl parameter support
- **Testing:** Accessed automatically when trying to view Member/Staff pages without authentication

#### Member.aspx
- **Purpose:** Member-only protected page
- **Features:**
  - Session-based access control
  - Role verification (requires "Member" role)
  - Logout functionality
- **Testing:** Click "Go to Member Page" on Default.aspx, login with member credentials

#### Staff.aspx
- **Purpose:** Staff-only protected page with admin tools
- **Features:**
  - Session-based access control
  - Role verification (requires "Staff" role)
  - Link to Error Log viewer
  - Logout functionality
- **Testing:** Click "Go to Staff Page" on Default.aspx, login with TA credentials

#### ErrorLog.aspx
- **Purpose:** Display application errors logged by Global.asax
- **Features:**
  - Staff-only access
  - Reads and displays ErrorLog.txt contents
  - Formatted log viewer
- **Testing:** Login as staff, go to Staff page, click "View Error Logs"

### 2. Local Components

#### LoginWindow.ascx (User Control)
- **Purpose:** Reusable login form component
- **Features:**
  - Username/password input fields
  - Hard-coded authentication (will be XML-based in Assignment 6)
  - Session state management
  - Role-based redirection
- **Testing:** Used on Login.aspx, automatically displayed when accessing protected pages

#### Global.asax Event Handlers
- **Application_Start:**
  - Records application start time in Application state
  - Demonstrates application-level event handling
- **Session_Start:**
  - Records session creation time
  - Demonstrates session-level event handling
- **Application_Error:**
  - Captures all unhandled exceptions
  - Logs to App_Data/ErrorLog.txt with timestamp
  - Demonstrates error logging mechanism
- **Testing:** 
  - Application_Start: Fires on first application request
  - Session_Start: Fires when login occurs
  - Application_Error: Click "Trigger Demo Error" on Default.aspx

#### CryptoUtils.dll (Class Library)
- **ComputeSHA256():**
  - Computes SHA-256 hash of input string
  - Returns hex-encoded hash string
  - Used for password hashing demonstration
- **EncryptAES() / DecryptAES():**
  - AES-256 encryption/decryption
  - Available for Assignment 6 password storage
- **Testing:** TryIt section on Default.aspx with text input field

#### Session State Management
- **Session["Username"]:** Stores authenticated username
- **Session["Role"]:** Stores user role ("Member" or "Staff")
- **Session["StartedAt"]:** Tracks session creation time
- **Features:**
  - InProc session mode (configured in Web.config)
  - 10-minute timeout
  - Used for authentication and access control throughout application
- **Testing:** Login and observe session persistence across pages

### 3. Remote Service Layer

#### StorageService.asmx (ASMX Web Service)
- **Method:** StoreFile(string fileUrl)
- **Functionality:**
  - Downloads file from provided URL using WebClient
  - Stores file in ~/UploadedFiles/ directory
  - Prevents filename collisions with counter suffix
  - Forces TLS 1.2 for secure HTTPS connections
  - Returns relative URL to stored file
- **Input:** Valid HTTP/HTTPS URL to a file
- **Output:** Relative URL to stored file (e.g., ~/UploadedFiles/image.png) or error message
- **Testing:** 
  - TryIt section on Default.aspx
  - Example URL: `https://upload.wikimedia.org/wikipedia/commons/4/47/PNG_transparency_demonstration_1.png`
- **Deployment:** Must be deployed to Webstar for Assignment 5

---

## Assignment 5 Compliance Checklist

### Question 1a: Default Page (10 points) ✅
- ✅ Public landing page with application description
- ✅ Service directory table listing all components
- ✅ TryIt functionality integrated into page
- ✅ Navigation buttons for Member and Staff pages
- ✅ Test credentials clearly displayed
- ✅ Component types, descriptions, and resources documented

### Question 2: Local Components (20 points) ✅
**Four types implemented (requirement: 2 types, each member unique):**
1. ✅ **Global.asax** - 3 event handlers (Application_Start, Session_Start, Application_Error)
2. ✅ **DLL Class Library** - CryptoUtils with hash and encryption functions
3. ✅ **Session State** - Username, Role, StartedAt tracking
4. ✅ **User Control** - LoginWindow.ascx reusable login component

### Question 3: Remote Service (10 points) ✅
- ✅ **StorageService.asmx** - ASMX Web Service with StoreFile() method
- ✅ Service provides meaningful functionality (file download and storage)
- ⚠️ **MUST BE DEPLOYED TO WEBSTAR** for full credit

### Question 4: Integration (10 points) ✅
- ✅ All components connected through Default.aspx
- ✅ Local components (DLL, User Control, Global.asax, Session) integrated
- ✅ Web service called from Default.aspx
- ✅ Authentication flow working across pages
- ✅ Error logging functional and viewable

---

## Testing Instructions for TA/Grader

### 1. Test Default Page
1. Navigate to Default.aspx (application root)
2. Review the service directory table
3. Verify all components are listed with descriptions

### 2. Test SHA-256 Hash (DLL Component)
1. On Default.aspx, locate "TryIt #1: SHA-256 Hash Function"
2. Enter text (e.g., "HelloWorld123")
3. Click "Compute Hash"
4. Verify SHA-256 hash is displayed

### 3. Test File Storage Service (ASMX Web Service)
1. On Default.aspx, locate "TryIt #2: File Storage Service"
2. Enter URL: `https://upload.wikimedia.org/wikipedia/commons/4/47/PNG_transparency_demonstration_1.png`
3. Click "Store File"
4. Verify success message with file access URL

### 4. Test Global.asax Error Logging
1. On Default.aspx, locate "TryIt #3: Global.asax Error Logger"
2. Click "Trigger Demo Error"
3. Note the error page (expected behavior)
4. Return to Default.aspx
5. Login as Staff (TA / Cse445!)
6. Navigate to Staff page
7. Click "View Error Logs"
8. Verify error is logged with timestamp

### 5. Test User Control (LoginWindow.ascx)
1. Click "Go to Member Page" on Default.aspx
2. Verify LoginWindow appears
3. Enter credentials: member / password123
4. Verify redirect to Member.aspx after login

### 6. Test Session State & Access Control
1. **Member Access:**
   - Login with: member / password123
   - Verify redirect to Member.aspx
   - Verify welcome message shows username and role
   - Logout and verify session cleared
2. **Staff Access:**
   - Login with: TA / Cse445!
   - Verify redirect to Staff.aspx
   - Verify staff tools accessible
   - Logout and verify session cleared

### 7. Test Login Redirection
1. While logged out, try to access Member.aspx directly
2. Verify redirect to Login.aspx
3. Login successfully
4. Verify redirect back to originally requested page (Member.aspx)

---

## Files Included in Submission

### ASPX Pages and Markup
- Default.aspx
- Login.aspx
- Member.aspx
- Staff.aspx
- ErrorLog.aspx
- LoginWindow.ascx
- Global.asax
- StorageService.asmx

### Code-Behind Files
- Default.aspx.cs / Default.aspx.designer.cs
- Login.aspx.cs / Login.aspx.designer.cs
- Member.aspx.cs / Member.aspx.designer.cs
- Staff.aspx.cs / Staff.aspx.designer.cs
- ErrorLog.aspx.cs / ErrorLog.aspx.designer.cs
- LoginWindow.ascx.cs / LoginWindow.ascx.designer.cs
- Global.asax.cs
- StorageService.asmx.cs

### DLL and Class Files
- CryptoUtils.cs (DLL Class Library)

### Configuration and Project Files
- Web.config
- Web.Debug.config
- Web.Release.config
- CSE445_Assignment5_Hadley.csproj
- CSE445_Assignment5_Hadley.sln
- packages.config
- Properties/AssemblyInfo.cs

### Documentation
- README.md
- Application_and_Components_Summary_Table.md (this document)

### Data Files
- App_Data/ErrorLog.txt (generated at runtime)
- UploadedFiles/ (directory created at runtime)

---

## Notes for Grader

1. **All TryIt functionality is on Default.aspx** - No separate TryIt pages needed
2. **Test credentials are displayed prominently** on both Default.aspx and Login.aspx
3. **StorageService must be tested on Webstar deployment** - local testing may have different network restrictions
4. **Error logging requires manual trigger** - use the "Trigger Demo Error" button on Default.aspx
5. **Session timeout is 10 minutes** - configured in Web.config
6. **File storage directory** (UploadedFiles/) is created automatically on first use
7. **All components are well-commented** with explanations of functionality

---

## Known Issues / Limitations

1. **Authentication is hard-coded** - will be migrated to XML storage in Assignment 6
2. **No CAPTCHA yet** - will be added for self-registration in Assignment 6
3. **Password encryption not used for current hard-coded accounts** - will be implemented with XML storage
4. **Web.config references ErrorPage.aspx** - this file doesn't exist, but error handling still works via Application_Error

---

## Future Enhancements (Assignment 6)

- XML-based credential storage (Member.xml, Staff.xml)
- Self-registration with CAPTCHA for members
- Password encryption using CryptoUtils.dll
- Administrator interface for staff credential management
- Image manipulation services
- Image tagging and organization features
- User profile management
- Portfolio/showcase functionality

---

**End of Application and Components Summary Table**
