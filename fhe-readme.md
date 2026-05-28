# FHE: Featured Homes & Estates
## A Full Stack Multi-Sided Real Estate Platform — Built circa 2005 to 2006

**Dev Kewalramani** | dev.kewalramani@gmail.com | [devkewalramani.com](https://devkewalramani.com)

---

## The Short Version

A complete multi-sided real estate web platform built for a Florida real estate group — with agent self-registration and authentication, full listing management, property search, buyer-facing detail pages, lead management, an admin back end, and a training class for the Strategic Analysis function. Built on ColdFusion MX, MSSQL, and IIS, with salted and hashed password security that was ahead of standard practice for the era.

This repository contains the original source code.

---

## The Context

Featured Homes & Estates (FHE) was a Florida-based real estate company that needed a web presence capable of doing more than displaying static listings. The goal was a platform that gave agents the ability to manage their own listings independently, gave buyers a searchable property database with full detail pages, and gave the company an admin layer to manage featured content, news, and account activation.

This was not a template-based website. It was a custom-built application covering the full workflow of a real estate transaction from listing creation through buyer inquiry.

---

## What Was Built

FHE is a three-sided web application covering agents, buyers, and administrators — each with a distinct interface, workflow, and data access layer.

### Agent Portal

The agent-facing module was a complete self-service property management system. Capabilities included:

- Agent self-registration with full profile creation — name, company, license number, business and cell phone, fax, email, website, service zip codes, and agent type (agent, broker, FSBO, or builder)
- Secure authentication with salted and hashed passwords using ColdFusion's Hash() function and a randomly generated 12-character salt — a security implementation ahead of standard practice for 2005 to 2006 consumer web applications
- Agent photo upload with image storage linked to agent ID
- Full listing creation with all standard MLS-style fields: list price, list type, property details, photos, and location data
- Listing search, update, and delete workflows
- Profile management and update
- Lead request and lead viewing functionality
- Account activation workflow via admin approval

### Public Facing Platform

The buyer-facing layer provided:

- Property search interface queryable across the listing database
- Full property detail pages displaying complete listing information alongside the listing agent's profile, photo, contact information, and credentials
- About Us section with Flash-based animated presentation, which was the premium interactive UI approach of the era

### Admin Module

The back end management layer for the FHE team included:

- Featured listings management — curating which properties appeared prominently on the site
- News content management — adding, updating, and deleting news items
- Agent account activation — reviewing new registrations and activating approved accounts
- Full search across agents and listings with result management
- Account deletion workflows

### Security Architecture

The authentication system was notably thoughtful for its era. Agent passwords were processed through a two-step security model: a 12-character random salt was generated using ColdFusion's RandRange function across uppercase characters, then concatenated with the user-supplied password before being passed through ColdFusion's Hash() function. The salt was stored separately from the hash, preventing rainbow table attacks. Most consumer web applications of this period stored passwords in plain text or with simple MD5 hashing. FHE used salted hashing before it was a widely understood standard practice.

---

## Technical Stack

| Layer | Technology |
|---|---|
| Application Server | ColdFusion MX |
| Database | Microsoft SQL Server (MSSQL) |
| Web Server | IIS (Internet Information Services) |
| Front End | HTML, CSS, JavaScript, Flash (SWF) |
| Image Handling | ColdFusion file upload with server-side storage |
| Authentication | Salted hash via ColdFusion Hash() and RandRange() |
| UI Framework | Dreamweaver MX templates |
| Deployment | Hosted web server |

**Languages used:** ColdFusion, SQL, HTML, CSS, JavaScript, ActionScript (Flash)

---

## Repository Contents

```
fhe/
├── aboutus/                     # About Us section with Flash presentation
├── admin/                       # Admin back end module
│   ├── featuredlistings.cfm     # Featured listings management
│   ├── news.cfm                 # News content management
│   ├── activateaccount.cfm      # Agent account activation
│   ├── results.cfm              # Search results management
│   └── search.cfm               # Admin search interface
├── agents/                      # Agent self-service portal
│   ├── signup.cfm               # Agent registration form
│   ├── signupscript.cfm         # Registration processing with salted hash auth
│   ├── login.cfm                # Agent authentication
│   ├── index.cfm                # Agent dashboard
│   ├── addlisting.cfm           # Listing creation form
│   ├── addscript.cfm            # Listing creation processing
│   ├── search.cfm               # Agent listing search
│   ├── updatelisting.cfm        # Listing update interface
│   ├── updatescript.cfm         # Listing update processing
│   ├── deletelisting.cfm        # Listing deletion
│   ├── profile.cfm              # Agent profile management
│   ├── agentimage.cfm           # Agent photo upload interface
│   ├── uploadimage.cfm          # Image upload processing
│   └── type.cfm                 # Agent type management
├── auth/                        # Public-facing authentication and search
│   ├── login.cfm                # Public login
│   ├── registration.cfm         # Public registration
│   ├── details.cfm              # Property detail page
│   ├── display.cfm              # Search results display
│   └── recipes.cfm              # Search and filter logic
└── wwwnew/                      # Redesign iteration
```

---

## About This Project

FHE was designed and built by Dev Kewalramani as a consulting engagement for a Florida real estate group, circa 2005 to 2006. The platform was built concurrently with the DMS system at SBS, demonstrating full stack web development capability across both enterprise internal tooling and public-facing consumer applications during the same period.

For questions or to discuss further: [dev.kewalramani@gmail.com](mailto:dev.kewalramani@gmail.com)
