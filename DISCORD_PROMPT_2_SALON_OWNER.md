# Discord Prompt 2: Salon Owner Dashboard Implementation

## Task: Create Comprehensive Salon Owner Screen for Salonist Login

I need you to create a complete salon owner dashboard that appears when someone logs in as a salonist. This should be a comprehensive management interface with pixel-perfect design matching the SANOVA app's aesthetic.

### 1. Salon Owner Dashboard Screen
- **File**: `src/screens/salon/SalonOwnerDashboard.js`
- **Background**: Warm cream (#F8F6EC) - consistent with app theme
- **App Bar**: Deep forest green (#1C3521), 76px height, rounded top corners
- **Logo**: SANOVA leaf and wordmark, centered, Playfair Display serif font

### 2. Dashboard Layout Structure

#### Header Section:
- **Salon Name**: Large, bold text (Inter, 28px, #232D1E)
- **Salon Address**: Secondary text (Inter, 16px, #7B857B)
- **Status Indicator**: Online/Offline status with green/red dot
- **Quick Stats**: Today's bookings, revenue, rating

#### Main Dashboard Cards (Grid Layout):

**Card 1: Today's Bookings**
- **Background**: White (#FFFFFF), 16px radius
- **Content**: 
  - Number of bookings today
  - Next appointment time
  - "View All" button
- **Icon**: Calendar icon, 24px, gold (#CFAC4A)
- **Shadow**: Subtle green shadow (rgba(28, 53, 33, 0.1))

**Card 2: Revenue Overview**
- **Background**: White (#FFFFFF), 16px radius
- **Content**:
  - Today's revenue
  - Weekly total
  - Growth percentage
- **Icon**: Dollar/currency icon, 24px, gold (#CFAC4A)
- **Chart**: Simple mini chart or progress bar

**Card 3: Customer Reviews**
- **Background**: White (#FFFFFF), 16px radius
- **Content**:
  - Average rating (stars)
  - Total reviews count
  - Latest review preview
- **Icon**: Star icon, 24px, gold (#CFAC4A)

**Card 4: Service Management**
- **Background**: White (#FFFFFF), 16px radius
- **Content**:
  - Active services count
  - Popular service
  - "Manage Services" button
- **Icon**: Scissors/service icon, 24px, gold (#CFAC4A)

### 3. Quick Actions Section
- **Background**: Light cream (#F8F6EC)
- **Layout**: Horizontal scroll or grid
- **Actions**:
  - "Add New Booking" (primary button, deep green)
  - "View Schedule" (secondary button, pale ivory)
  - "Manage Services" (secondary button, pale ivory)
  - "View Reports" (secondary button, pale ivory)

### 4. Recent Activity Feed
- **Background**: White (#FFFFFF), 16px radius
- **Content**: List of recent bookings, cancellations, reviews
- **Styling**: Clean list with icons, timestamps, and status indicators
- **Scroll**: Vertical scroll for multiple items

### 5. Navigation Integration
- **Bottom Navigation**: Same as customer app but with salon-specific icons
- **Tabs**:
  - Dashboard (active)
  - Bookings
  - Services
  - Reports
  - Profile

### 6. Detailed Specifications

#### Typography:
- **Headers**: Inter, bold, 24-28px, #232D1E
- **Subheaders**: Inter, medium, 18-20px, #232D1E
- **Body Text**: Inter, regular, 16px, #232D1E
- **Secondary Text**: Inter, regular, 14px, #7B857B
- **Numbers/Stats**: Inter, bold, 20-24px, #232D1E

#### Colors:
- **Primary**: #1C3521 (Deep forest green)
- **Background**: #F8F6EC (Warm cream)
- **Cards**: #FFFFFF (White)
- **Accent**: #CFAC4A (Gold)
- **Text Primary**: #232D1E (Dark green)
- **Text Secondary**: #7B857B (Muted gray)
- **Success**: #3D7645 (Green)
- **Warning**: #FF9800 (Orange)

#### Spacing:
- **Card Padding**: 20px horizontal, 16px vertical
- **Card Margins**: 12px between cards
- **Section Margins**: 24px between sections
- **Button Padding**: 16px vertical, 24px horizontal

#### Shadows:
- **Card Shadows**: rgba(28, 53, 33, 0.1), offset Y: 2px, blur: 8px
- **Button Shadows**: rgba(28, 53, 33, 0.15), offset Y: 1px, blur: 6px

### 7. Interactive Elements

#### Buttons:
- **Primary**: Deep green background, white text, 16px radius
- **Secondary**: Pale ivory background, dark text, 16px radius
- **Touch Feedback**: Scale animation (0.95x) on press

#### Cards:
- **Hover Effect**: Subtle scale (1.02x) and shadow increase
- **Press Effect**: Scale down (0.98x) with ripple effect

#### Navigation:
- **Active State**: Larger icon (30px vs 24px) with accent glow
- **Inactive State**: Standard size (24px) with reduced opacity

### 8. Data Integration Requirements

#### Mock Data Structure:
```javascript
const salonData = {
  name: "Gustav Salon",
  address: "Frederiks Allé 28",
  status: "online",
  todayBookings: 12,
  todayRevenue: 2400,
  weeklyRevenue: 16800,
  averageRating: 4.8,
  totalReviews: 156,
  activeServices: 8,
  recentActivity: [
    {
      type: "booking",
      customer: "Anna Jensen",
      service: "Haircut",
      time: "14:30",
      status: "confirmed"
    },
    // ... more activities
  ]
};
```

### 9. Responsive Design
- **Grid Layout**: 2 columns on mobile, 3-4 on tablet
- **Card Sizing**: Flexible width with consistent height
- **Text Scaling**: Responsive font sizes
- **Touch Targets**: Minimum 48px for all interactive elements

### 10. Animation Requirements
- **Entrance**: Fade in with slide up (600ms duration)
- **Card Interactions**: Scale animations (120ms duration)
- **Loading States**: Skeleton screens for data loading
- **Transitions**: Smooth navigation between screens

### 11. Accessibility
- **Screen Reader**: Proper labels and descriptions
- **Color Contrast**: WCAG AA compliance
- **Touch Targets**: Minimum 48px
- **Focus States**: Clear focus indicators

### Expected Outcome:
A comprehensive, professional salon owner dashboard that provides all essential management tools in a beautiful, intuitive interface. The design should match the SANOVA app's premium aesthetic while providing powerful functionality for salon owners to manage their business effectively.

**Priority**: High - This is a core feature for salon owners using the platform.

**Integration Points**:
- Connect to existing booking system
- Link to service management screens
- Integrate with reporting functionality
- Connect to customer review system
