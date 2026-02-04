# Catering Admin App - Documentation (Bottom Navigation)

## Table of Contents

1. [Project Overview](#project-overview)
2. [Requirements](#requirements)
3. [Navigation Structure](#navigation-structure)
4. [Architecture Overview](#architecture-overview)
5. [Database Structure](#database-structure)
6. [Security Model](#security-model)
7. [Cloud Functions](#cloud-functions)
8. [Application Features](#application-features)
9. [Project Structure](#project-structure)
10. [Required Flutter Packages](#required-flutter-packages)
11. [Workflow Diagrams](#workflow-diagrams)

---

## Project Overview

A comprehensive catering service management application built with Flutter and Firebase. The system consists of two apps:

- **User App**: For customers to place orders
- **Admin App**: For managing orders, menus, and business operations

This document focuses on the Admin App implementation with **Bottom Navigation Bar** interface.

### Key Features

- Authentication (Login, Forget Password)
- Dashboard with analytics and filters
- Menu Management (Create, Edit, Delete)
- Schedule Menu with existing menus
- Sub Admin Management
- Ownership Transfer
- Payment Tracking
- Messaging System
- Order Management (Pending, Delivered, Cancelled, Returned)
- Automated Notifications
- Profile Management (Personal & Business)

---

## Navigation Structure

### Bottom Navigation Bar (5 Tabs)

The app uses a **bottom navigation bar** with 5 main sections for easy accessibility:

```
┌─────────────────────────────────────────────────────────┐
│                     APP CONTENT AREA                     │
│                                                          │
│                  (Active Screen Content)                 │
│                                                          │
└─────────────────────────────────────────────────────────┘
┌──────┬──────┬──────┬──────┬──────────────────────┐
│ Home │ Menu │Orders│ Chat │ More                 │
│  🏠  │  🍽️  │  📦  │  💬  │  ⋮                   │
└──────┴──────┴──────┴──────┴──────────────────────┘
```

### Tab 1: Home (Dashboard)
**Icon**: 🏠 Home

**Purpose**: Overview and quick actions

**Content:**
- Welcome header with admin name
- Date filter (Today, Yesterday, Custom Date)
- Statistics Cards:
    - Total Served Food
    - Total Income
    - Net Income
    - Pending Payments
- Quick Action Cards:
    - View Pending Orders (with badge count)
    - Schedule Today's Menu
    - View Pending Payments
    - View Analytics
- Recent Orders List (last 5)
- Notifications Bell Icon (top-right with badge)

**Benefits:**
- Quick overview of business performance
- Immediate access to critical metrics
- Fast navigation to urgent tasks

---

### Tab 2: Menu (Menu Management)
**Icon**: 🍽️ Menu

**Purpose**: Complete menu and scheduling management

**Content:**
- **Top Tabs/Segments** (2 sections):

  **Section A: Menu Items**
    - Search bar
    - Category filter chips (All, Breakfast, Lunch, Dinner, Snacks)
    - Grid/List view of all menu items
    - Each menu card shows:
        - Image
        - Name
        - Price
        - Category tag
        - Active/Inactive status
    - Floating Action Button (FAB) to create new menu
    - Long press or swipe for edit/delete options

  **Section B: Scheduled Menus**
    - Calendar view (monthly)
    - Selected date shows scheduled menus
    - Meal type tabs (Breakfast, Lunch, Dinner)
    - Schedule details:
        - Menu name
        - Available quantity
        - Ordered quantity
        - Active/Inactive toggle
    - FAB to create new schedule
    - Edit/Delete schedule options

**Benefits:**
- All menu-related tasks in one place
- Easy switching between menu items and schedules
- Visual calendar makes scheduling intuitive

---

### Tab 3: Orders (Order Management)
**Icon**: 📦 Orders

**Purpose**: Complete order management and tracking

**Content:**
- **Top Filter Tabs** (Status-based):
    - All (with total count)
    - Pending (with count badge)
    - Confirmed
    - Preparing
    - Out for Delivery
    - Delivered
    - Cancelled
    - Returned

- **Filter Options** (Top bar):
    - Date range picker
    - Search by customer name/order ID
    - Sort by (Date, Amount, Status)

- **Order List**:
    - Each order card shows:
        - Order ID
        - Customer name and phone
        - Menu name and quantity
        - Delivery date and time
        - Status badge (color-coded)
        - Payment status
        - Total amount
    - Tap to view details

- **Order Details Screen** (on tap):
    - Customer information
    - Order details
    - Status timeline
    - Payment information
    - Action buttons:
        - Update Status (dropdown)
        - Upload Delivery Proof
        - Mark as Paid
        - Cancel Order
        - Contact Customer (opens chat)
    - Return handling

**Benefits:**
- Quick filtering by order status
- Easy order tracking
- One-tap status updates
- Integrated customer communication

---

### Tab 4: Chat (Messaging)
**Icon**: 💬 Chat

**Purpose**: Customer communication

**Content:**
- **Conversation List**:
    - Search conversations
    - Sort by (Recent, Unread)
    - Each conversation shows:
        - User profile picture
        - User name
        - Last message preview
        - Timestamp
        - Unread count badge
    - Pinned conversations (optional)

- **Chat Screen** (on tap):
    - User info header
    - Chat messages (real-time)
    - Text input
    - Image sharing
    - Order reference sharing
    - Message timestamps
    - Read receipts

**Benefits:**
- Centralized customer communication
- Quick response to queries
- Order context in conversations

---

### Tab 5: More (Settings & Admin Tools)
**Icon**: ⋮ More

**Purpose**: Profile, settings, and administrative functions

**Content:**
- **User Profile Section**:
    - Profile picture
    - Admin name
    - Email
    - Role badge (Super Admin / Sub Admin)

- **Menu List**:

  **Account Management**
    - 👤 My Profile
    - 🏢 Business Profile
    - 🔒 Change Password
    - 🔔 Notification Settings

  **Order & Payment**
    - 💰 Pending Payments
    - 📊 Analytics & Reports
    - 📋 Order History

  **Admin Tools** (Super Admin Only)
    - 👥 Manage Sub Admins
    - 🔄 Transfer Ownership
    - ⚙️ App Settings

  **Help & Support**
    - 📖 Help Center
    - 📞 Contact Support
    - ℹ️ About App

  **Account Actions**
    - 🚪 Logout

**Benefits:**
- Organized settings and tools
- Role-based menu visibility
- Easy profile management
- Quick access to administrative functions

---

## Detailed Navigation Flow

### Home Tab Navigation
```
Home Screen
    ├── Tap "Pending Orders" → Orders Tab (Pending filter)
    ├── Tap "Schedule Menu" → Menu Tab (Schedule section)
    ├── Tap "Pending Payments" → More Tab → Pending Payments
    ├── Tap Recent Order → Order Details Screen
    ├── Tap Notification Bell → Notifications Screen
    └── Change Date Filter → Refresh Dashboard Data
```

### Menu Tab Navigation
```
Menu Tab
    ├── Menu Items Section
    │   ├── Tap FAB → Create Menu Screen
    │   ├── Tap Menu Card → Edit Menu Screen
    │   ├── Long Press → Delete Menu Dialog
    │   └── Toggle Active/Inactive → Update Status
    │
    └── Scheduled Menus Section
        ├── Tap Date → View Schedules for Date
        ├── Tap FAB → Create Schedule Screen
        │   └── Select from existing menus
        ├── Tap Schedule → Edit Schedule Screen
        └── Toggle Active/Inactive → Update Status
```

### Orders Tab Navigation
```
Orders Tab
    ├── Select Status Filter → Filter Orders
    ├── Apply Date Range → Filter by Date
    ├── Search → Filter by Name/ID
    ├── Tap Order Card → Order Details Screen
    │   ├── Update Status → Status Change Dialog
    │   ├── Upload Proof → Image Picker
    │   ├── Mark Paid → Update Payment Status
    │   ├── Contact Customer → Chat Tab (specific user)
    │   └── Cancel Order → Cancellation Dialog
    └── Swipe Order → Quick Actions Menu
```

### Chat Tab Navigation
```
Chat Tab
    ├── Search Conversations → Filter List
    ├── Tap Conversation → Chat Screen
    │   ├── Send Message → Real-time Update
    │   ├── Send Image → Image Picker
    │   ├── View Order Reference → Order Details
    │   └── User Info → View User Profile
    └── Long Press Conversation → Pin/Archive
```

### More Tab Navigation
```
More Tab
    ├── Tap "My Profile" → My Profile Screen
    │   ├── Edit Profile → Update Form
    │   ├── Change Picture → Image Picker
    │   └── Save Changes → Update Firestore
    │
    ├── Tap "Business Profile" → Business Profile Screen (Super Admin)
    │   ├── Edit Business Info → Update Form
    │   ├── Update Logo → Image Picker
    │   ├── Edit Bank Details → Bank Form
    │   └── Save Changes → Update Firestore
    │
    ├── Tap "Change Password" → Change Password Screen
    │   └── Update Password → Firebase Auth
    │
    ├── Tap "Pending Payments" → Pending Payments Screen
    │   ├── Filter by Date → Date Picker
    │   ├── Sort by Amount → Re-order List
    │   └── Tap Payment → Order Details
    │
    ├── Tap "Analytics & Reports" → Analytics Screen
    │   ├── Date Range Filter → Custom Range
    │   ├── View Charts → Detailed View
    │   └── Export Report → PDF Generation
    │
    ├── Tap "Manage Sub Admins" → Sub Admins List (Super Admin)
    │   ├── Tap FAB → Create Sub Admin Screen
    │   ├── Tap Admin → Edit Admin Screen
    │   │   ├── Edit Permissions → Permission Matrix
    │   │   ├── Activate/Deactivate → Toggle Status
    │   │   └── Delete Admin → Confirmation Dialog
    │   └── View Activity Log → Admin Activity
    │
    ├── Tap "Transfer Ownership" → Transfer Ownership Screen (Super Admin)
    │   ├── Select New Owner → Admin List
    │   ├── Confirm Transfer → Verification Dialog
    │   └── Complete Transfer → Update Firestore
    │
    └── Tap "Logout" → Confirmation Dialog → Login Screen
```

---

## Screen Organization Summary

### Screens Accessible from Bottom Nav Tabs

| Tab | Main Screens | Count |
|-----|--------------|-------|
| **Home** | Dashboard, Notifications | 2 |
| **Menu** | Menu Items List, Create/Edit Menu, Scheduled Menus, Create/Edit Schedule | 4 |
| **Orders** | Orders List (filtered), Order Details | 2 |
| **Chat** | Conversations List, Chat Screen | 2 |
| **More** | Profile, Business Profile, Settings, Sub Admins, etc. | 10+ |

### Total Screen Count: ~20 screens

---

## Architecture Overview

```
┌─────────────────────────────────────────────────────────┐
│                   AUTHENTICATION LAYER                   │
│  - Firebase Auth (Email/Password)                       │
│  - Role-based access (Super Admin / Sub Admin)          │
└─────────────────────────────────────────────────────────┘
                            ↓
┌─────────────────────────────────────────────────────────┐
│                  BOTTOM NAVIGATION BAR                   │
│   Home   |   Menu   |   Orders   |   Chat   |   More    │
└─────────────────────────────────────────────────────────┘
                            ↓
        ┌───────────────────┼───────────────────┐
        ↓                   ↓                   ↓
┌──────────────┐    ┌──────────────┐    ┌──────────────┐
│  Dashboard   │    │  Menu & Sched│    │  Settings    │
│  Analytics   │    │  Management  │    │  & Profile   │
└──────────────┘    └──────────────┘    └──────────────┘
        ↓                   ↓                   ↓
┌──────────────┐    ┌──────────────┐    ┌──────────────┐
│Order Tracking│    │  Messaging   │    │  Admin Tools │
└──────────────┘    └──────────────┘    └──────────────┘
```

---

## Database Structure

### Firestore Collections

#### 1. **admins/** Collection
Stores admin user information and permissions.

**Fields:**
- `email`: string
- `name`: string
- `phone`: string
- `profileImageUrl`: string | null
- `address`: string | null
- `dateOfBirth`: string | null (YYYY-MM-DD)
- `emergencyContact`: string | null
- `role`: "super_admin" | "sub_admin"
- `createdBy`: string (adminId)
- `createdAt`: timestamp
- `updatedAt`: timestamp
- `isActive`: boolean
- `lastLogin`: timestamp | null
- `permissions`: object
    - `canCreateMenu`: boolean
    - `canEditMenu`: boolean
    - `canDeleteMenu`: boolean
    - `canManageOrders`: boolean
    - `canViewPayments`: boolean
    - `canCreateSubAdmin`: boolean (always false for sub_admin)

#### 2. **business_profile/** Collection
Stores business information.

**Document: info**

**Fields:**
- `businessName`: string
- `businessEmail`: string
- `businessPhone`: string
- `businessAddress`: string
- `logoUrl`: string | null
- `description`: string
- `established`: string (YYYY)
- `openingTime`: string (HH:mm)
- `closingTime`: string (HH:mm)
- `bankDetails`: object
    - `bankName`: string
    - `accountNumber`: string
    - `accountName`: string
    - `branchName`: string
- `socialMedia`: object
    - `facebook`: string | null
    - `instagram`: string | null
    - `website`: string | null
- `updatedBy`: string (adminId)
- `updatedAt`: timestamp

#### 3. **menus/** Collection
Stores all menu items.

**Fields:**
- `name`: string
- `description`: string
- `category`: "breakfast" | "lunch" | "dinner" | "snacks"
- `price`: number
- `imageUrl`: string
- `isAvailable`: boolean
- `preparationTime`: number (minutes)
- `ingredients`: array<string>
- `allergens`: array<string>
- `createdBy`: string (adminId)
- `createdAt`: timestamp
- `updatedAt`: timestamp

#### 4. **scheduled_menus/** Collection
Stores scheduled menus for specific dates.

**Fields:**
- `date`: string (YYYY-MM-DD)
- `mealType`: "breakfast" | "lunch" | "dinner"
- `menuId`: string (reference to menus)
- `menuName`: string (denormalized)
- `price`: number (denormalized)
- `availableQuantity`: number
- `orderedQuantity`: number
- `isActive`: boolean
- `createdBy`: string (adminId)
- `createdAt`: timestamp
- `updatedAt`: timestamp

#### 5. **orders/** Collection
Stores all customer orders.

**Fields:**
- `userId`: string
- `userName`: string
- `userPhone`: string
- `userAddress`: string
- `scheduleId`: string
- `menuId`: string
- `menuName`: string
- `quantity`: number
- `price`: number
- `totalAmount`: number
- `deliveryDate`: string (YYYY-MM-DD)
- `deliveryTime`: string (HH:mm)
- `mealType`: string
- `status`: "pending" | "confirmed" | "preparing" | "out_for_delivery" | "delivered" | "cancelled" | "returned"
- `paymentStatus`: "pending" | "paid" | "failed"
- `paymentMethod`: "cash" | "online"
- `paymentDate`: timestamp | null
- `deliveryProof`: string (imageUrl) | null
- `cancellationReason`: string | null
- `returnReason`: string | null
- `reminderSent`: boolean
- `createdAt`: timestamp
- `updatedAt`: timestamp
- `statusHistory`: array<object>
    - `status`: string
    - `timestamp`: timestamp
    - `updatedBy`: string (adminId)

#### 6. **payments/** Collection
Stores payment information.

**Fields:**
- `orderId`: string
- `userId`: string
- `userName`: string
- `amount`: number
- `paymentMethod`: "cash" | "online"
- `status`: "pending" | "completed" | "failed"
- `transactionId`: string | null
- `paidAt`: timestamp | null
- `dueDate`: string (YYYY-MM-DD)
- `createdAt`: timestamp
- `updatedAt`: timestamp

#### 7. **messages/** Collection
Stores conversations between admins and users.

**Fields:**
- `participants`: array<string> [userId, adminId]
- `lastMessage`: string
- `lastMessageTime`: timestamp
- `unreadCount`: object
    - `userId`: number
    - `adminId`: number

**Subcollection: messages/**
- `senderId`: string
- `senderType`: "admin" | "user"
- `message`: string
- `imageUrl`: string | null
- `isRead`: boolean
- `sentAt`: timestamp

#### 8. **notifications/** Collection
Stores all notifications.

**Fields:**
- `recipientId`: string
- `recipientType`: "admin" | "user"
- `type`: "payment_success" | "order_status" | "delivery_reminder" | "food_returned" | "new_order"
- `title`: string
- `body`: string
- `data`: map<string, any>
- `isRead`: boolean
- `createdAt`: timestamp
- `relatedOrderId`: string | null

#### 9. **ownership/** Collection
Tracks super admin ownership.

**Document: current**

**Fields:**
- `superAdminId`: string
- `superAdminEmail`: string
- `transferredAt`: timestamp | null
- `transferredFrom`: string | null
- `transferHistory`: array<object>
    - `fromAdminId`: string
    - `toAdminId`: string
    - `transferredAt`: timestamp

#### 10. **analytics/daily_stats/** Collection
Stores daily analytics data.

**Document: {date} (YYYY-MM-DD)**

**Fields:**
- `totalOrders`: number
- `deliveredOrders`: number
- `cancelledOrders`: number
- `returnedOrders`: number
- `totalIncome`: number
- `totalExpenses`: number
- `netIncome`: number
- `pendingPayments`: number
- `cashPayments`: number
- `onlinePayments`: number
- `updatedAt`: timestamp

#### 11. **users/** Collection (Reference for User App)
Stores user information.

**Fields:**
- `name`: string
- `email`: string
- `phone`: string
- `address`: string
- `profileImageUrl`: string | null
- `fcmToken`: string | null
- `createdAt`: timestamp
- `isActive`: boolean

---

## Security Model

### Firestore Security Rules

**Helper Functions:**
- `isAuthenticated()`: Checks if user is logged in
- `isAdmin()`: Checks if user is an admin
- `isSuperAdmin()`: Checks if user is a super admin
- `isSubAdmin()`: Checks if user is a sub admin
- `hasPermission(permission)`: Checks specific permission
- `isActiveAdmin()`: Checks if admin account is active
- `isUser()`: Checks if user is a regular user

**Collection-Level Rules:**

1. **admins**: Only super admins can create/delete sub-admins
2. **business_profile**: Public read, super admin write
3. **menus**: Public read, permission-based write
4. **scheduled_menus**: Public read, permission-based write
5. **orders**: Admins and order owners can read, permission-based update
6. **payments**: Permission-based access
7. **messages**: Participants can read/write
8. **notifications**: Recipients can read/update/delete
9. **ownership**: Admins can read, super admins can write
10. **analytics**: Admins can read/write
11. **users**: Admins and user owners can access

### Firebase Storage Rules

**Storage Paths:**
- `admin_profiles/{adminId}/`: Admin profile images
- `business_profile/`: Business logo and images
- `menu_images/{menuId}/`: Menu item images
- `delivery_proofs/{orderId}/`: Delivery proof images
- `chat_images/{conversationId}/`: Chat message images
- `user_profiles/{userId}/`: User profile images

**Access Rules:**
- Public read for business and menu images
- Authenticated write for own content
- Admin write for business and menu images

---

## Cloud Functions

### Automated Functions

#### 1. **sendDeliveryReminder**
- **Trigger**: Scheduled (every 10 minutes)
- **Purpose**: Send delivery reminders 30 minutes before delivery
- **Actions**:
    - Query orders with status 'out_for_delivery'
    - Check delivery time
    - Send FCM notification to users
    - Create notification record
    - Update reminderSent flag

#### 2. **onPaymentSuccess**
- **Trigger**: Payment document update
- **Purpose**: Notify admins of successful payments
- **Actions**:
    - Detect payment status change to 'completed'
    - Notify all active admins
    - Update order payment status
    - Update daily analytics

#### 3. **onFoodReturned**
- **Trigger**: Order document update
- **Purpose**: Notify admins of food returns
- **Actions**:
    - Detect order status change to 'returned'
    - Notify all active admins
    - Update daily analytics

#### 4. **onNewOrder**
- **Trigger**: New order creation
- **Purpose**: Notify admins of new orders
- **Actions**:
    - Send notifications to all active admins
    - Update daily analytics

#### 5. **onOrderStatusChange**
- **Trigger**: Order document update
- **Purpose**: Notify users of order status changes
- **Actions**:
    - Detect status changes
    - Send FCM notification to user
    - Create notification record
    - Update analytics for delivered/cancelled orders

#### 6. **updateLastLogin**
- **Trigger**: HTTP callable function
- **Purpose**: Update admin's last login timestamp
- **Actions**:
    - Verify authentication
    - Update lastLogin field

---

## Application Features

### 1. Authentication Flow
- Email/password login
- Email verification for password reset
- Role-based access control
- Session management
- Last login tracking

### 2. Dashboard (Home Tab)
- Real-time statistics
- Date filter (Today, Yesterday, Custom)
- Quick action buttons
- Recent orders list
- Performance metrics
- Notification bell with badge

### 3. Menu Management (Menu Tab)
- **Menu Items Section:**
    - Create menus with images
    - Edit existing menus
    - Delete menus
    - Category filtering
    - Availability toggle
    - Ingredient and allergen management

- **Scheduled Menus Section:**
    - Calendar view
    - Select date and meal type
    - Choose from existing menus
    - Set available quantity
    - Track ordered quantity
    - Activate/deactivate schedules

### 4. Order Management (Orders Tab)
- View all orders
- Filter by status (tabs)
- Filter by date range
- Search functionality
- Update order status
- Add delivery proof
- Handle cancellations
- Process returns
- Track payment status
- Quick contact customer

### 5. Messaging System (Chat Tab)
- Real-time chat with users
- Image sharing
- Unread count badges
- Conversation history
- Message timestamps
- Search conversations
- Order reference linking

### 6. Profile & Settings (More Tab)
- **Personal Profile:**
    - Update profile information
    - Change profile picture
    - Update contact details

- **Business Profile:**
    - Update business information
    - Change business logo
    - Update bank details
    - Social media links

- **Admin Tools:**
    - Manage sub-admins
    - Set permissions
    - Transfer ownership
    - View activity logs

- **Payment Tracking:**
    - View pending payments
    - Filter by date
    - Sort by amount
    - User information display

- **Analytics:**
    - Performance reports
    - Date range selection
    - Visual charts
    - Export reports

- **Settings:**
    - Notification preferences
    - App settings
    - Change password

### 7. Notifications
- Push notifications
- In-app notifications
- Notification history
- Read/unread status
- Notification actions
- Badge counts on relevant tabs

---

## Project Structure

```
catering_admin_app/
│
├── lib/
│   ├── main.dart
│   │
│   ├── models/
│   │   ├── admin_model.dart
│   │   ├── menu_model.dart
│   │   ├── order_model.dart
│   │   ├── payment_model.dart
│   │   ├── message_model.dart
│   │   ├── notification_model.dart
│   │   └── analytics_model.dart
│   │
│   ├── services/
│   │   ├── auth_service.dart
│   │   ├── firestore_service.dart
│   │   ├── storage_service.dart
│   │   ├── notification_service.dart
│   │   └── analytics_service.dart
│   │
│   ├── providers/
│   │   ├── auth_provider.dart
│   │   ├── admin_provider.dart
│   │   ├── menu_provider.dart
│   │   ├── order_provider.dart
│   │   ├── payment_provider.dart
│   │   ├── message_provider.dart
│   │   └── navigation_provider.dart  // NEW: For bottom nav state
│   │
│   ├── screens/
│   │   ├── auth/
│   │   │   ├── login_screen.dart
│   │   │   └── forgot_password_screen.dart
│   │   │
│   │   ├── main/
│   │   │   └── main_screen.dart  // NEW: Bottom nav container
│   │   │
│   │   ├── home/  // NEW: Home tab screens
│   │   │   ├── dashboard_screen.dart
│   │   │   └── notifications_screen.dart
│   │   │
│   │   ├── menu/  // Menu tab screens
│   │   │   ├── menu_tab_screen.dart  // NEW: Tab container
│   │   │   ├── menu_items_screen.dart
│   │   │   ├── create_menu_screen.dart
│   │   │   ├── edit_menu_screen.dart
│   │   │   ├── scheduled_menus_screen.dart
│   │   │   └── create_schedule_screen.dart
│   │   │
│   │   ├── orders/  // Orders tab screens
│   │   │   ├── orders_screen.dart
│   │   │   └── order_details_screen.dart
│   │   │
│   │   ├── chat/  // Chat tab screens
│   │   │   ├── conversations_screen.dart
│   │   │   └── chat_screen.dart
│   │   │
│   │   ├── more/  // More tab screens
│   │   │   ├── more_menu_screen.dart  // NEW: More tab main menu
│   │   │   ├── my_profile_screen.dart
│   │   │   ├── business_profile_screen.dart
│   │   │   ├── change_password_screen.dart
│   │   │   ├── pending_payments_screen.dart
│   │   │   ├── analytics_screen.dart
│   │   │   ├── sub_admins_screen.dart
│   │   │   ├── create_sub_admin_screen.dart
│   │   │   ├── edit_sub_admin_screen.dart
│   │   │   ├── transfer_ownership_screen.dart
│   │   │   └── settings_screen.dart
│   │   │
│   │   └── common/
│   │       └── splash_screen.dart
│   │
│   ├── widgets/
│   │   ├── navigation/
│   │   │   └── custom_bottom_nav_bar.dart  // NEW
│   │   │
│   │   ├── cards/
│   │   │   ├── stat_card.dart
│   │   │   ├── menu_card.dart
│   │   │   ├── order_card.dart
│   │   │   ├── conversation_card.dart
│   │   │   └── quick_action_card.dart
│   │   │
│   │   ├── common/
│   │   │   ├── custom_app_bar.dart
│   │   │   ├── custom_button.dart
│   │   │   ├── custom_text_field.dart
│   │   │   ├── loading_widget.dart
│   │   │   ├── empty_state.dart
│   │   │   └── badge_icon.dart  // NEW: For notification badges
│   │   │
│   │   └── dialogs/
│   │       ├── confirmation_dialog.dart
│   │       ├── status_update_dialog.dart
│   │       └── date_filter_dialog.dart
│   │
│   ├── utils/
│   │   ├── constants.dart
│   │   ├── colors.dart
│   │   ├── validators.dart
│   │   ├── date_formatter.dart
│   │   ├── permission_helper.dart
│   │   └── navigation_helper.dart  // NEW
│   │
│   └── config/
│       └── firebase_options.dart
│
├── assets/
│   ├── images/
│   │   ├── logo.png
│   │   ├── placeholder.png
│   │   └── empty_states/
│   │       ├── no_orders.png
│   │       ├── no_messages.png
│   │       └── no_menus.png
│   │
│   └── fonts/
│
├── pubspec.yaml
├── android/
├── ios/
└── web/
```

---

## Required Flutter Packages

### Core Dependencies
- `flutter`: SDK
- `firebase_core`: ^3.0.0
- `firebase_auth`: ^5.0.0
- `cloud_firestore`: ^5.0.0
- `firebase_storage`: ^12.0.0
- `firebase_messaging`: ^15.0.0

### State Management
- `provider`: ^6.1.0

### UI Components
- `flutter_screenutil`: ^5.9.0
- `google_fonts`: ^6.2.0
- `cached_network_image`: ^3.3.0
- `flutter_svg`: ^2.0.10
- `badges`: ^3.1.0  // NEW: For notification badges

### Navigation
- `go_router`: ^13.0.0  // OPTIONAL: For advanced routing

### Utilities
- `intl`: ^0.19.0
- `image_picker`: ^1.0.0
- `fl_chart`: ^0.68.0
- `table_calendar`: ^3.0.9
- `url_launcher`: ^6.2.0

### Notifications
- `flutter_local_notifications`: ^17.0.0

### Image Handling
- `image_cropper`: ^5.0.0

### PDF Generation
- `pdf`: ^3.10.0
- `printing`: ^5.11.0

### Icons
- `cupertino_icons`: ^1.0.6
- `font_awesome_flutter`: ^10.7.0

---

## Workflow Diagrams

### Complete App Flow with Bottom Navigation

```
┌─────────────┐
│ App Launch  │
└──────┬──────┘
       │
       ├─→ Check Authentication
       │
       ├─→ If Not Logged In → Login Screen
       │                        ↓
       │                      Login
       │                        ↓
       │                   Check Admin Role
       │                        ↓
       │                Main Screen (Bottom Nav)
       │
       └─→ If Logged In → Main Screen (Bottom Nav)
                            ↓
┌───────────────────────────────────────────────────────────┐
│                    BOTTOM NAVIGATION                       │
│   [Home]  [Menu]  [Orders]  [Chat]  [More]               │
└───────────────────────────────────────────────────────────┘
     │        │        │         │         │
     │        │        │         │         └─→ More Menu
     │        │        │         │             ├─ Profile Screens
     │        │        │         │             ├─ Payment Screens
     │        │        │         │             ├─ Analytics
     │        │        │         │             ├─ Admin Tools
     │        │        │         │             └─ Settings
     │        │        │         │
     │        │        │         └─→ Chat Screens
     │        │        │             ├─ Conversations List
     │        │        │             └─ Individual Chats
     │        │        │
     │        │        └─→ Order Screens
     │        │            ├─ Orders List (Filtered)
     │        │            └─ Order Details
     │        │
     │        └─→ Menu Screens
     │            ├─ Menu Items
     │            │  ├─ Create Menu
     │            │  └─ Edit Menu
     │            │
     │            └─ Scheduled Menus
     │               └─ Create/Edit Schedule
     │
     └─→ Dashboard Screen
         ├─ Statistics Cards
         ├─ Quick Actions
         └─ Recent Orders
```

### Bottom Navigation State Flow

```
┌──────────────────────────────────────────────────────────┐
│               BOTTOM NAVIGATION CONTROLLER                │
└──────────────────────────────────────────────────────────┘
                            ↓
        ┌───────────────────┼───────────────────┐
        │                   │                   │
    Index 0             Index 1             Index 2
   [Home Tab]          [Menu Tab]         [Orders Tab]
        │                   │                   │
        ↓                   ↓                   ↓
  Dashboard          Menu Items List      Orders List
  (Always shown)    (Default section)    (All filter)
        │                   │                   │
        │                   ├─ Switch to        ├─ Switch to
        │                   │  Schedule         │  Pending
        │                   │  section          │  filter
        │                   │                   │
        └───────────────────┴───────────────────┘
                            │
        ┌───────────────────┴───────────────────┐
        │                                       │
    Index 3                                 Index 4
   [Chat Tab]                              [More Tab]
        │                                       │
        ↓                                       ↓
  Conversations                             More Menu
     List                                   (Menu List)
```

### Order Management Flow (Orders Tab)

```
Orders Tab (Bottom Nav Index 2)
    ↓
┌─────────────────────────────────────────┐
│  Status Filter Tabs (Horizontal Scroll) │
│  [All] [Pending] [Confirmed] ...       │
└─────────────────────────────────────────┘
    ↓
┌─────────────────────────────────────────┐
│         Filtered Orders List            │
│  [Order Card 1]                         │
│  [Order Card 2]                         │
│  [Order Card 3]                         │
│         ...                              │
└─────────────────────────────────────────┘
    │ (Tap Order Card)
    ↓
┌─────────────────────────────────────────┐
│        Order Details Screen             │
│  - Customer Info                        │
│  - Order Details                        │
│  - Status Timeline                      │
│  - Action Buttons                       │
│    • Update Status                      │
│    • Upload Proof                       │
│    • Contact Customer → Chat Tab        │
│    • Mark Paid                          │
└─────────────────────────────────────────┘
```

### Notification Flow with Bottom Nav

```
┌──────────────┐
│   Trigger    │
│   Event      │
└──────┬───────┘
       │
       ├─→ New Order → Badge on Home Tab
       │              Badge on Orders Tab
       │
       ├─→ Payment Success → Badge on Home Tab
       │                     Badge on More Tab (if on Payments)
       │
       ├─→ New Message → Badge on Chat Tab
       │
       └─→ Food Returned → Badge on Home Tab
                          Badge on Orders Tab
              │
              ↓
       ┌──────────────┐
       │ FCM Message  │
       │   Received   │
       └──────┬───────┘
              │
              ↓
       ┌──────────────┐
       │ Update Badge │
       │  Counters    │
       └──────┬───────┘
              │
              ↓
       ┌──────────────┐
       │ Show In-App  │
       │ Notification │
       └──────────────┘
```

### Menu Tab Internal Navigation

```
Menu Tab (Bottom Nav Index 1)
    ↓
┌─────────────────────────────────────────┐
│  Section Tabs (Top)                     │
│  [Menu Items] [Scheduled Menus]         │
└─────────────────────────────────────────┘
    │                   │
    ↓                   ↓
Menu Items         Scheduled Menus
Section            Section
    │                   │
    ├─ Category Filter  ├─ Calendar View
    ├─ Grid/List View   ├─ Date Selection
    ├─ Search           ├─ Meal Type Tabs
    │                   │
    ├─ FAB: Create      ├─ FAB: Create
    │   Menu            │   Schedule
    │   ↓               │   ↓
    │  Create           │  Select Menu
    │  Menu Form        │  from List
    │                   │  ↓
    ├─ Edit Menu ←──────┤  Create
    │  Form             │  Schedule Form
    │                   │
    └─ Delete Menu      └─ Edit Schedule
       Confirmation        Form
```

---

## Permission Matrix with Bottom Nav Access

```
┌─────────────────────┬──────────────┬──────────────┐
│   Bottom Nav Tab    │ Super Admin  │  Sub Admin   │
├─────────────────────┼──────────────┼──────────────┤
│ Home                │      ✓       │      ✓       │
│ Menu - View         │      ✓       │      ✓       │
│ Menu - Create       │      ✓       │   Optional   │
│ Menu - Edit         │      ✓       │   Optional   │
│ Menu - Delete       │      ✓       │   Optional   │
│ Menu - Schedule     │      ✓       │   Optional   │
│ Orders - View       │      ✓       │      ✓       │
│ Orders - Manage     │      ✓       │   Optional   │
│ Chat - Access       │      ✓       │      ✓       │
│ More - Profile      │      ✓       │      ✓       │
│ More - Business     │      ✓       │      ✗       │
│ More - Payments     │      ✓       │   Optional   │
│ More - Analytics    │      ✓       │   Optional   │
│ More - Sub Admins   │      ✓       │      ✗       │
│ More - Ownership    │      ✓       │      ✗       │
└─────────────────────┴──────────────┴──────────────┘
```

---

## UI/UX Best Practices for Bottom Navigation

### 1. **Tab Persistence**
- Remember last visited screen in each tab
- Preserve scroll position
- Maintain filter states

### 2. **Badge Management**
- Show unread counts on relevant tabs
- Clear badges when user views content
- Real-time badge updates

### 3. **Navigation Behavior**
- Tap same tab twice → Scroll to top
- Smooth tab transitions
- Prevent duplicate screens

### 4. **Loading States**
- Show skeleton loaders
- Maintain tab bar visibility
- Progress indicators per tab

### 5. **Accessibility**
- Clear tab labels
- Haptic feedback on tab change
- Voice-over support

---

## Summary

This updated documentation provides a comprehensive overview of the Catering Admin App with **Bottom Navigation Bar** including:

1. **5-Tab Bottom Navigation Structure**: Organized for maximum efficiency and accessibility
2. **Complete Screen Organization**: Clear hierarchy and navigation flows
3. **Detailed Navigation Patterns**: How users move through the app
4. **Role-Based Access**: Permission matrix for different admin types
5. **Badge & Notification System**: Real-time updates across tabs
6. **Best Practices**: UI/UX guidelines for optimal user experience

### Key Benefits of Bottom Navigation Design

✅ **Faster Access**: Critical features (Orders, Chat) are one tap away
✅ **Better Organization**: Related features grouped logically
✅ **Mobile-First**: Thumb-friendly navigation
✅ **Visual Clarity**: Always visible navigation options
✅ **Reduced Cognitive Load**: No need to open drawer menu
✅ **Better Discoverability**: All main sections visible at once

### Recommended Tab Order

1. **Home** (Dashboard) - Starting point, overview
2. **Menu** - Core business management
3. **Orders** - Most frequent task
4. **Chat** - Customer communication
5. **More** - Settings and advanced features

### Next Steps

1. Set up Firebase project
2. Configure Firestore database
3. Deploy security rules
4. Deploy cloud functions
5. Implement bottom navigation structure
6. Build individual tab screens
7. Test navigation flows
8. Deploy to production

---

**Document Version**: 2.0 (Bottom Navigation)  
**Last Updated**: February 2026  
**Maintained By**: Development Team