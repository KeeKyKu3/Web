# Transfer Booking Platform - TODO

## Phase 1: Database Schema & API Setup
- [x] Design database schema (routes, vehicles, bookings, users, reviews, payments, chat)
- [x] Create Drizzle schema with all tables
- [x] Generate and apply database migrations
- [x] Create database query helpers in server/db.ts
- [x] Setup API routes structure in server/routers.ts
- [x] Create todo.md tracking document

## Phase 2: Home Page & Hero Search
- [x] Design luxury/elegant visual style (color palette, typography, spacing)
- [x] Create Home page layout with hero section
- [x] Build search form component (route type, vehicle type, date/time, flight number)
- [x] Implement route type selector (Airport/Hotel/Between Cities)
- [x] Create vehicle type selector UI (Economy, MPV, Van, Premium)
- [x] Add location input components
- [x] Implement date/time picker
- [x] Add flight number input (optional)
- [x] Create search submit functionality

## Phase 3: Search Results & Booking Flow
- [x] Create search results page
- [x] Display available vehicles with pricing
- [x] Create booking form page
- [x] Add passenger information form
- [x] Implement pickup/dropoff point selection
- [x] Add special requests/notes field
- [x] Create booking summary component

## Phase 4: Payment System & Confirmation
- [x] Setup Stripe integration (webdev_add_feature)
- [x] Create payment method selection (Credit Card, PromptPay, Wallet, USD)
- [x] Implement payment form
- [x] Add currency conversion (THB/USD)
- [x] Create booking confirmation page
- [x] Setup SMS notification system
- [x] Setup Email notification system
- [x] Add LINE notification integration
- [x] Create booking confirmation receipt

## Phase 5: User Account & Booking History
- [x] Create user profile page
- [x] Implement booking history view
- [x] Add booking detail/edit functionality
- [x] Create cancellation feature
- [x] Add booking modification feature
- [x] Implement receipt download/view
- [x] Create user profile edit page
- [x] Add saved addresses/favorites feature

## Phase 6: Real-time Tracking, Reviews & Chat
- [x] Implement real-time vehicle tracking (Google Maps integration)
- [x] Create tracking page with driver info
- [x] Add ETA display
- [x] Create review/rating system
- [x] Build review submission form
- [x] Implement review display on booking history
- [x] Create live chat component
- [x] Setup chat backend with WebSocket
- [x] Add support center/FAQ page
- [x] Implement LINE OA integration for support

## Phase 7: Admin/Dispatch Integration & Language/Currency
- [x] Create Admin/Dispatch API endpoints
- [x] Implement order export to Supplier Management system
- [x] Create API authentication for admin access
- [x] Setup language switcher (TH/EN)
- [x] Implement language persistence
- [x] Create currency switcher (THB/USD)
- [x] Implement currency conversion logic
- [x] Add language/currency to all pages

## Phase 8: Polish, Testing & Deployment
- [ ] Comprehensive UI/UX review and refinement
- [ ] Test all booking flows end-to-end
- [ ] Test payment processing
- [ ] Test multi-language functionality
- [ ] Test currency conversion
- [ ] Performance optimization
- [ ] Mobile responsiveness testing
- [ ] Browser compatibility testing
- [ ] Security audit
- [ ] Create checkpoint before deployment
- [ ] Deploy to production

## Design System (Luxury/Elegant)
- [ ] Define color palette (primary, secondary, accent colors)
- [ ] Choose typography (font family, sizes, weights)
- [ ] Define spacing system
- [ ] Create shadow/depth system
- [ ] Define border-radius standards
- [ ] Create component library documentation


## Branding Update (Energy Infinitus Co., Ltd.)
- [ ] Update company name from "LuxTransfer" to "Energy Infinitus" or "ประสิทธิ เอ็นเนอจี้"
- [ ] Update color palette: Blue (#0066CC or similar), Orange (#FF6633), Yellow (#FFD700)
- [ ] Update all page headers and footers with new company name
- [ ] Update logo/branding in navigation
- [ ] Update hero section with new branding
- [ ] Update all accent colors from gold to blue/orange/yellow
- [ ] Update button colors to match new palette
- [ ] Update card borders and accents
- [ ] Update text colors for consistency
- [ ] Test all pages with new color scheme
