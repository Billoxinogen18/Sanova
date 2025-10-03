# Discord Prompt 1: Proper Image Implementation for SANOVA App

## Task: Implement High-Quality Images in All Screens

I need you to properly implement all the images in the SANOVA salon booking app screens with pixel-perfect accuracy. Here are the specific requirements:

### 1. Hero Images for Salon Detail Screen
- **Location**: SalonDetailScreen.js - hero image section
- **Specifications**: 
  - Full width, 168px height
  - 30px top radius (borderTopLeftRadius: 30, borderTopRightRadius: 30)
  - High-resolution salon interior photos
  - Crisp, never pixelated
  - Proper aspect ratio maintained
- **Implementation**: Replace placeholder URLs with actual salon interior images
- **Fallback**: Use high-quality salon stock photos if specific salon images unavailable

### 2. Photo Gallery in Salon Detail Screen
- **Location**: SalonDetailScreen.js - photos section
- **Specifications**:
  - 70px × 70px square images
  - 14px border radius
  - 12px horizontal spacing between images
  - Horizontal scroll implementation
  - High-resolution, never pixelated
- **Content**: Salon interior shots, service examples, before/after photos
- **Implementation**: Create horizontal ScrollView with proper image cards

### 3. Profile Avatar Images
- **Location**: ReviewScreen.js - profile circle
- **Specifications**:
  - 44px × 44px circular avatars
  - Dark green background (#294C3B) with white initials
  - Fallback to initials if no image available
- **Implementation**: Support both image and initial fallback

### 4. Payment Method Logos
- **Location**: PaymentMethodScreen.js - payment option cards
- **Specifications**:
  - 32px wide logos
  - Right-aligned in payment cards
  - Color-accurate brand logos
- **Required Logos**:
  - Visa logo (blue and white)
  - Apple Pay logo (black and white)
  - Mobile Pay logo (appropriate colors)
- **Implementation**: Use proper brand-compliant logos

### 5. Navigation Icons
- **Location**: All screens with navigation bars
- **Specifications**:
  - 24px size (30px for active state)
  - Flat, vector icons
  - Pure white color (#FFFFFF)
  - Sharp, never pixelated
- **Required Icons**:
  - Map icon
  - Marketplace/Storefront icon
  - Urgent/Flash icon
  - Bookings/Calendar icon

### 6. Star Rating Icons
- **Location**: ReviewScreen.js and SalonDetailScreen.js
- **Specifications**:
  - 32px size for review screen
  - 14px size for salon detail rating
  - Gold color (#CFAC4A)
  - Filled and outline variants
- **Implementation**: Proper filled/outline star states

### 7. Search and UI Icons
- **Location**: AvailableTimesScreen.js and other screens
- **Specifications**:
  - Search glass: 20px, black (#232D1E)
  - Location pin: 14px, light gray (#A0AEA8)
  - Call icon: 16px, black
  - Camera icon: 25px, medium green (#294C3B)
  - Chevron arrows: 16-17px, appropriate colors

### Technical Implementation Requirements:

1. **Image Optimization**:
   - Use proper image formats (WebP preferred, PNG/JPG fallback)
   - Implement proper loading states
   - Add error handling for failed image loads
   - Use appropriate image caching

2. **Responsive Design**:
   - Images should scale properly on different screen sizes
   - Maintain aspect ratios
   - Ensure images don't break layout

3. **Performance**:
   - Lazy load images where appropriate
   - Use proper image dimensions to avoid scaling
   - Implement proper memory management

4. **Accessibility**:
   - Add proper alt text for screen readers
   - Ensure sufficient color contrast
   - Maintain minimum touch targets (48px)

### File Structure:
```
src/
├── assets/
│   ├── images/
│   │   ├── salons/
│   │   │   ├── hero-images/
│   │   │   └── gallery/
│   │   ├── icons/
│   │   │   ├── payment/
│   │   │   ├── navigation/
│   │   │   └── ui/
│   │   └── avatars/
│   └── fonts/
```

### Color Specifications:
- **Primary Green**: #1C3521 (Deep forest green)
- **Warm Cream**: #F8F6EC (Background)
- **Gold**: #CFAC4A (Star ratings)
- **Light Green**: #294C3B (Avatar backgrounds)
- **White**: #FFFFFF (Icons on dark backgrounds)
- **Black**: #232D1E (Icons on light backgrounds)

### Expected Outcome:
All images should be implemented with pixel-perfect accuracy matching the design specifications. The app should have a professional, polished appearance with high-quality imagery that enhances the user experience. All images should load quickly, display correctly, and maintain the app's premium aesthetic.

**Priority**: High - This directly affects the visual quality and user experience of the app.
