# Salesforce Smart Lead Management System 🚀🤖

This project is a modern, AI-infused Salesforce application designed to automate, score, and evaluate lead management natively within the org. It was built from scratch using Salesforce DX and Lightning Web Components (LWC), featuring custom AI "Agent Vibe" insights and Agentforce invocable actions.

## 🌟 Key Features

1. **Live Lead Capture Tool (LWC)**
   - A custom data entry component for sales reps to immediately capture lead data directly from the homepage.
   - Automatically handles Lead Insert operations via UI.
2. **Dynamic Lead Dashboard (LWC)**
   - A beautiful Lightning Data table that actively displays tracked leads.
   - Click-to-nav support for deep-linking into standard Salesforce Lead records.
   - Visually indicates the **Lead Score** and the **Agent Vibe**.
3. **Automated Lead Scoring Engine (Apex Trigger)**
   - Automatically calculates a `Lead_Score__c` based on the prospect's Annual Revenue metrics in real-time.
4. **Agent Vibe Analytics (Apex & LWC)**
   - Assigns colorful contextual badges to leads (e.g., `🔥 High Vibe (Hot Prospect)`, `🤔 Chill Vibe (Needs Nurturing)`, `🥶 Ghost Vibe (Missing Tracker Data)`) based on their total score and presence of contact information.
5. **Agent Insight Magic Button (Apex)**
   - A custom UI action that dynamically evaluates a Lead's status and outputs actionable "Next Step" insights specific to their revenue and contact data, directly in a sticky toast message.
6. **Agentforce Copilot Integration (Invocable Apex)**
   - Includes `@InvocableMethod` actions that integrate directly into Agentforce, allowing Sales Agents to chat with their AI Copilot to immediately retrieve their "Hottest Prospect Insight."
7. **Custom Application & Permissions**
   - Includes a standalone Lightning Application ("Smart Lead Management"), a custom FlexiPage, and out-of-the-box Permission Sets for immediate user adoption.

## 🛠️ Technologies Used
- **Salesforce Apex** (Classes, Triggers, Invocable Methods)
- **Lightning Web Components (LWC)** (HTML, JS, CSS, Wire Adapters, Navigation Mixin)
- **SOQL** (Synchronous Object Queries)
- **Salesforce Metadata** (Custom Apps, FlexiPages, Permission Sets, Custom Fields)
- **Salesforce DX (SFDX)** (CLI Deployment & Development)

## 📦 Deployment Instructions

### Prerequisites
Make sure you have the [Salesforce CLI (sf)](https://developer.salesforce.com/tools/salesforcecli) installed and are logged into a Developer Edition org or Sandbox.

### Steps to Deploy
1. **Clone the repository:**
   ```bash
   git clone <your-repository-url>
   cd salesforce-smart-lead-management
   ```
2. **Authorize your Org:**
   ```bash
   sf org login web --set-default
   ```
3. **Deploy the Metadata:**
   ```bash
   sf project deploy start
   ```
4. **Assign the Permission Set:**
   To view the custom app and tabs, grant yourself the necessary permissions:
   ```bash
   sf org assign permset --name Smart_Lead_Management_Access
   ```
5. **Run Setup Scripts (Optional but Recommended):**
   If you have existing empty Leads without Emails/Phones, you can run the provided Apex script to mock that data so your UI action buttons light up:
   ```bash
   sf apex run --file scripts/apex/updateLeadContacts.apex
   ```

## 📸 Usage
Once deployed, log into your Salesforce Org, click the **App Launcher (9 dots)**, and search for **"Smart Lead Management"**. You will be taken to your custom dashboard.

--
*Author: Yuvaraj Perumal*
