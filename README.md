# Employee Management Application

A simple Salesforce Apex CRUD application for employee management. This project uses only Apex and SOQL, no SQL knowledge required.

## 🎯 Two Versions Available

1. **Apex Version** (`force-app/`) - For Salesforce deployment
2. **Java Terminal Version** (`java-version/`) - **For beginners to run in terminal without Salesforce**

👉 **New to Apex?** Start with the [Terminal Version](#terminal-version) - No Salesforce account needed!

## Prerequisites

1. **Salesforce CLI (SFDX)** - Install from [here](https://developer.salesforce.com/tools/salesforcecli)
2. **Salesforce Org** - You need one of the following:
   - **Developer Edition** (Recommended) - Free, unlimited time, full Apex support
   - **Trailhead Playground** (Recommended) - Free, created from Trailhead
   - **Sandbox** - If you have a production org
   - ⚠️ **Trial Edition is NOT recommended** - Limited Apex support and custom object limits

## Setup Instructions

### 1. Install Salesforce CLI

If you haven't installed it yet:
- Download from: https://developer.salesforce.com/tools/salesforcecli
- Or use npm: `npm install -g @salesforce/cli`

### 2. Authenticate with Salesforce

Open terminal in the project directory and run:

```bash
# Login to your Salesforce org (using new sf CLI)
sf org login web -a myorg

# Or if you have a sandbox:
sf org login web -r https://test.salesforce.com -a myorg

# Note: If you're using older sfdx CLI, use:
# sfdx auth:web:login -a myorg
```

### 3. Deploy to Salesforce

**IMPORTANT:** Make sure you've completed Step 2 (Authentication) first!

Deploy all components to your org:

```bash
# Deploy all source files (specify target org)
sf project deploy start -d force-app -o myorg

# Or if you've set a default org:
sf project deploy start -d force-app
```

**If you get "No default environment found" error:**
- First authenticate: `sf org login web -a myorg`
- Then deploy with org specified: `sf project deploy start -d force-app -o myorg`

### 4. Run Tests

Execute all test classes:

```bash
# Run all tests (using new sf CLI)
sf apex run test -n EmployeeServiceTest,EmployeeControllerTest --result-format human

# Or run all tests in the project:
sf apex run test --code-coverage --result-format human
```

### 5. Open Developer Console

To test the code interactively:

```bash
# Open your org in browser (using new sf CLI)
sf org open -o myorg
```

Then in Salesforce:
1. Go to **Setup** → Search for "Developer Console"
2. Click **Debug** → **Open Execute Anonymous Window**
3. Paste code from `USAGE_EXAMPLES.md` and execute

## Common Commands

### Check Deployment Status

```bash
# Using new sf CLI
sf project deploy report

# Or check specific job:
sf project deploy report -i <job-id>
```

### Retrieve from Org

```bash
# Using new sf CLI
sf project retrieve start -d force-app

# Or retrieve specific components:
sf project retrieve start -m "ApexClass:EmployeeService"
```

### Validate Deployment (without deploying)

```bash
# Using new sf CLI
sf project deploy start -d force-app --dry-run

# Or:
sf project deploy validate -d force-app
```

### Run Specific Test Class

```bash
# Using new sf CLI
sf apex run test -n EmployeeServiceTest --result-format human
```

### View Test Results

```bash
# Using new sf CLI
sf apex get test -i <test-run-id>
```

### List Authenticated Orgs

```bash
# Using new sf CLI
sf org list
```

## Project Structure

```
force-app/
├── main/
│   └── default/
│       ├── classes/
│       │   ├── EmployeeService.cls          # CRUD operations
│       │   ├── EmployeeController.cls       # Filtering & statistics
│       │   ├── EmployeeServiceTest.cls      # Tests for EmployeeService
│       │   └── EmployeeControllerTest.cls   # Tests for EmployeeController
│       └── objects/
│           └── Employee__c/                 # Custom object definition
│               └── Employee__c.object-meta.xml
```

## Quick Start

**⚠️ IMPORTANT: Follow these steps in order!**

1. **Authenticate (REQUIRED FIRST STEP):**
   ```bash
   sf org login web -a myorg
   ```
   This will open your browser. Login with your Salesforce credentials.

2. **Verify authentication:**
   ```bash
   sf org list
   ```
   You should see your org listed.

3. **Deploy (specify org name):**
   ```bash
   sf project deploy start -d force-app -o myorg
   ```

4. **Run Tests:**
   ```bash
   sf apex run test -n EmployeeServiceTest,EmployeeControllerTest --result-format human -o myorg
   ```

5. **Open Org:**
   ```bash
   sf org open -o myorg
   ```

## Troubleshooting

### Authentication Issues
- Make sure you're logged in: `sf org list`
- Re-authenticate if needed: `sf org login web -a myorg`
- Check if you're using the correct CLI version: `sf --version`

### Deployment Errors

#### "Not available for deploy for this organization" (Apex Classes)
This error usually means:
- **You're using a Trial Edition** - Trial editions don't support Apex deployment
- **Apex is not enabled** in your Developer Edition org
- **Solution 1 (If using Trial Edition):** Switch to Developer Edition or Trailhead Playground:
  - Sign up for free Developer Edition: https://developer.salesforce.com/signup
  - Or create a Trailhead Playground: https://trailhead.salesforce.com/
- **Solution 2 (If using Developer Edition):** Enable Apex in your org:
  1. Open your org: `sf org open -o myorg`
  2. Go to **Setup** → Search for "Apex Settings"
  3. Enable Apex if it's disabled
  4. Or go to **Setup** → **Company Settings** → **Company Information** → Check if "Apex" is enabled

#### "reached maximum number of custom objects"
- **Trial Edition** has very limited custom object support (often 0-1 custom objects)
- **Developer Edition** has a limit of **3-5 custom objects**
- **Solution 1 (If using Trial Edition):** Switch to Developer Edition or Trailhead Playground:
  - Sign up for free Developer Edition: https://developer.salesforce.com/signup
  - Or create a Trailhead Playground: https://trailhead.salesforce.com/
- **Solution 2 (If using Developer Edition):** Delete unused custom objects:
  1. Open org: `sf org open -o myorg`
  2. Go to **Setup** → **Object Manager**
  3. Find and delete unused custom objects
  4. Try deploying again

#### Other Common Issues
- Check API version compatibility
- Ensure you have proper permissions in your org
- Validate syntax: `sf project deploy validate -d force-app`
- Check deployment status: `sf project deploy report`

### Test Failures
- Check test coverage: `sf apex run test --code-coverage --result-format human`
- Review debug logs in Developer Console
- View test results: `sf apex get test -i <test-run-id>`

### CLI Version Issues
- If `sf` command doesn't work, you might have the old `sfdx` CLI
- Update to new CLI: `npm install -g @salesforce/cli`
- Or use `sfdx` commands if you have the legacy version installed

## Terminal Version (For Beginners)

**Don't have a Salesforce org? No problem!** Use the Java terminal version to learn Apex concepts.

### Quick Start (Terminal Version)

1. **Navigate to Java version:**
   ```bash
   cd java-version
   ```

2. **Compile and run (Windows):**
   ```bash
   run.bat
   ```

3. **Or manually:**
   ```bash
   javac *.java
   java EmployeeDemo
   ```

### What's Included

- ✅ Same CRUD operations as Apex version
- ✅ Same filtering and statistics
- ✅ Runs in terminal - no Salesforce needed
- ✅ Perfect for learning Apex concepts
- ✅ Apex-like syntax in Java

See `TERMINAL_GUIDE.md` for detailed instructions.

## Additional Resources

- [Salesforce CLI Documentation](https://developer.salesforce.com/docs/atlas.en-us.sfdx_cli_reference.meta/sfdx_cli_reference/)
- [Apex Developer Guide](https://developer.salesforce.com/docs/atlas.en-us.apexcode.meta/apexcode/)
- See `USAGE_EXAMPLES.md` for code examples
- See `TERMINAL_GUIDE.md` for terminal version guide

