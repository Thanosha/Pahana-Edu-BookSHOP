# 📚 Pahana Edu Bookshop API Documentation

## 🌐 Base URL
```
http://localhost:8081/bookshop/api
```

## 🔐 Authentication
Most endpoints require authentication. Use the login endpoint to get a session.

### Default Admin Credentials
- **Username**: `admin`
- **Password**: `admin123`

---

## 🔑 Authentication Endpoints

### 1. Login
**POST** `/auth/login`

**Request Body:**
```json
{
  "username": "admin",
  "password": "admin123"
}
```

**Response (Success):**
```json
{
  "success": true,
  "message": "Login successful",
  "data": {
    "user": {
      "userId": 1,
      "username": "admin",
      "fullName": "System Administrator",
      "role": "admin",
      "status": "active"
    },
    "sessionId": "ABC123..."
  }
}
```

**cURL Example:**
```bash
curl -X POST http://localhost:8081/bookshop/api/auth/login \
  -H "Content-Type: application/json" \
  -d '{"username":"admin","password":"admin123"}'
```

### 2. Logout
**POST** `/auth/logout`

**Response:**
```json
{
  "success": true,
  "message": "Logout successful"
}
```

### 3. Get Profile
**GET** `/auth/profile`
*Requires authentication*

**Response:**
```json
{
  "success": true,
  "data": {
    "userId": 1,
    "username": "admin",
    "fullName": "System Administrator",
    "email": "admin@bookshop.com",
    "role": "admin",
    "status": "active"
  }
}
```

### 4. Change Password
**POST** `/auth/change-password`
*Requires authentication*

**Request Body:**
```json
{
  "currentPassword": "admin123",
  "newPassword": "newpassword123",
  "confirmPassword": "newpassword123"
}
```

---

## 👥 User Management Endpoints
*Admin/Manager access required*

### 1. Get All Users
**GET** `/users?page=1&pageSize=20`

**Response:**
```json
{
  "success": true,
  "data": {
    "items": [
      {
        "userId": 1,
        "username": "admin",
        "fullName": "System Administrator",
        "role": "admin",
        "status": "active",
        "createdAt": "2024-01-01T10:00:00"
      }
    ],
    "pagination": {
      "page": 1,
      "pageSize": 20,
      "totalItems": 1,
      "totalPages": 1
    }
  }
}
```

### 2. Get User by ID
**GET** `/users/{id}`

### 3. Create User
**POST** `/users`
*Admin only*

**Request Body:**
```json
{
  "username": "newuser",
  "passwordHash": "password123",
  "fullName": "New User",
  "email": "user@example.com",
  "phone": "+1234567890",
  "role": "cashier",
  "status": "active"
}
```

### 4. Update User
**PUT** `/users/{id}`
*Admin only*

### 5. Delete User
**DELETE** `/users/{id}`
*Admin only*

---

## 👤 Customer Management Endpoints

### 1. Get All Customers
**GET** `/customers?page=1&pageSize=20`

**Response:**
```json
{
  "success": true,
  "data": {
    "items": [
      {
        "customerId": 1,
        "accountNo": "CUST000001",
        "fullName": "John Doe",
        "address": "123 Main St, City",
        "phone": "+1234567890",
        "email": "john@example.com",
        "status": "active",
        "totalPurchases": 150.00,
        "totalBills": 5
      }
    ],
    "pagination": {
      "page": 1,
      "pageSize": 20,
      "totalItems": 1,
      "totalPages": 1
    }
  }
}
```

### 2. Search Customers
**GET** `/customers/search?q=john&page=1&pageSize=20`

### 3. Get Customer by ID
**GET** `/customers/{id}`

### 4. Get Customer by Account Number
**GET** `/customers/account/{accountNo}`

### 5. Generate Account Number
**GET** `/customers/generate-account-no`

**Response:**
```json
{
  "success": true,
  "data": {
    "accountNo": "CUST000002"
  }
}
```

### 6. Create Customer
**POST** `/customers`

**Request Body:**
```json
{
  "accountNo": "CUST000002",
  "fullName": "Jane Smith",
  "address": "456 Oak Ave, City",
  "phone": "+1987654321",
  "email": "jane@example.com",
  "dateOfBirth": "1990-05-15",
  "gender": "female",
  "status": "active"
}
```

### 7. Update Customer
**PUT** `/customers/{id}`

### 8. Delete Customer
**DELETE** `/customers/{id}`
*Admin/Manager only*

---

## 📂 Category Management Endpoints

### 1. Get All Categories
**GET** `/categories?page=1&pageSize=20`

### 2. Get Active Categories
**GET** `/categories/active`

**Response:**
```json
{
  "success": true,
  "data": [
    {
      "categoryId": 1,
      "categoryName": "Fiction",
      "description": "Fiction books and novels",
      "status": "active"
    },
    {
      "categoryId": 2,
      "categoryName": "Educational",
      "description": "Educational and academic books",
      "status": "active"
    }
  ]
}
```

### 3. Get Category by ID
**GET** `/categories/{id}`

### 4. Create Category
**POST** `/categories`
*Admin/Manager only*

**Request Body:**
```json
{
  "categoryName": "Science Fiction",
  "description": "Science fiction books",
  "status": "active"
}
```

### 5. Update Category
**PUT** `/categories/{id}`
*Admin/Manager only*

### 6. Delete Category
**DELETE** `/categories/{id}`
*Admin only*

---

## 📦 Item Management Endpoints

### 1. Get All Items
**GET** `/items?page=1&pageSize=20`

**Response:**
```json
{
  "success": true,
  "data": {
    "items": [
      {
        "itemId": 1,
        "itemCode": "FIC000001",
        "itemName": "The Great Gatsby",
        "categoryId": 1,
        "categoryName": "Fiction",
        "price": 15.99,
        "costPrice": 10.00,
        "stockQuantity": 50,
        "minStockLevel": 5,
        "maxStockLevel": 100,
        "author": "F. Scott Fitzgerald",
        "isbn": "978-0-7432-7356-5",
        "status": "active"
      }
    ],
    "pagination": {
      "page": 1,
      "pageSize": 20,
      "totalItems": 1,
      "totalPages": 1
    }
  }
}
```

### 2. Search Items
**GET** `/items/search?q=gatsby&page=1&pageSize=20`

### 3. Get Low Stock Items
**GET** `/items/low-stock`

### 4. Get Item by ID
**GET** `/items/{id}`

### 5. Get Item by Code
**GET** `/items/code/{itemCode}`

### 6. Get Item by Barcode
**GET** `/items/barcode/{barcode}`

### 7. Get Items by Category
**GET** `/items/category/{categoryId}`

### 8. Generate Item Code
**GET** `/items/generate-code/{categoryId}`

**Response:**
```json
{
  "success": true,
  "data": {
    "itemCode": "FIC000002"
  }
}
```

### 9. Create Item
**POST** `/items`

**Request Body:**
```json
{
  "itemCode": "FIC000002",
  "itemName": "To Kill a Mockingbird",
  "categoryId": 1,
  "description": "Classic American novel",
  "price": 12.99,
  "costPrice": 8.00,
  "stockQuantity": 30,
  "minStockLevel": 5,
  "maxStockLevel": 100,
  "unit": "pcs",
  "barcode": "1234567890123",
  "isbn": "978-0-06-112008-4",
  "author": "Harper Lee",
  "publisher": "HarperCollins",
  "publicationYear": 1960,
  "status": "active"
}
```

### 10. Update Item
**PUT** `/items/{id}`

### 11. Adjust Stock
**POST** `/items/{id}/adjust-stock`

**Request Body:**
```json
{
  "newQuantity": 75,
  "reason": "Stock replenishment"
}
```

### 12. Delete Item
**DELETE** `/items/{id}`
*Admin/Manager only*

---

## 🧾 Bill Management Endpoints

### 1. Get All Bills
**GET** `/bills?page=1&pageSize=20`

### 2. Get Bill by ID
**GET** `/bills/{id}`

**Response:**
```json
{
  "success": true,
  "data": {
    "billId": 1,
    "billNumber": "BILL202401001",
    "customerId": 1,
    "customerName": "John Doe",
    "billDate": "2024-01-15",
    "billTime": "14:30:00",
    "subtotal": 28.98,
    "discountPercentage": 5.00,
    "discountAmount": 1.45,
    "taxPercentage": 8.00,
    "taxAmount": 2.20,
    "totalAmount": 29.73,
    "paymentMethod": "cash",
    "paymentStatus": "paid",
    "status": "active",
    "billItems": [
      {
        "billItemId": 1,
        "itemId": 1,
        "itemCode": "FIC000001",
        "itemName": "The Great Gatsby",
        "quantity": 2,
        "unitPrice": 15.99,
        "lineTotal": 31.98
      }
    ]
  }
}
```

### 3. Get Bill by Number
**GET** `/bills/number/{billNumber}`

### 4. Get Bills by Customer
**GET** `/bills/customer/{customerId}?page=1&pageSize=20`

### 5. Get Bills by Date Range
**GET** `/bills/date-range?startDate=2024-01-01&endDate=2024-01-31&page=1&pageSize=20`

### 6. Generate Bill Number
**GET** `/bills/generate-number`

**Response:**
```json
{
  "success": true,
  "data": {
    "billNumber": "BILL202401002"
  }
}
```

### 7. Create Bill
**POST** `/bills`

**Request Body:**
```json
{
  "bill": {
    "billNumber": "BILL202401002",
    "customerId": 1,
    "billDate": "2024-01-16",
    "billTime": "15:45:00",
    "discountPercentage": 0.00,
    "taxPercentage": 8.00,
    "paymentMethod": "card",
    "paymentStatus": "paid",
    "notes": "Customer purchase"
  },
  "billItems": [
    {
      "itemId": 1,
      "quantity": 1,
      "unitPrice": 15.99,
      "discountPercentage": 0.00
    },
    {
      "itemId": 2,
      "quantity": 2,
      "unitPrice": 12.99,
      "discountPercentage": 0.00
    }
  ]
}
```

### 8. Generate Bill PDF
**GET** `/bills/{id}/pdf`

**Response**: PDF file download

**Example:**
```bash
# Download PDF for bill ID 1
curl -X GET http://localhost:8081/bookshop/api/bills/1/pdf \
  -b cookies.txt \
  --output bill-1.pdf
```

### 9. Generate Bill PDF by Number
**GET** `/bills/number/{billNumber}/pdf`

**Response**: PDF file download

**Example:**
```bash
# Download PDF for bill number
curl -X GET http://localhost:8081/bookshop/api/bills/number/BILL202401001/pdf \
  -b cookies.txt \
  --output bill-BILL202401001.pdf
```

### 10. Cancel Bill
**POST** `/bills/{id}/cancel`

---

## 📊 Response Format

### Success Response
```json
{
  "success": true,
  "message": "Operation successful",
  "data": { ... }
}
```

### Error Response
```json
{
  "success": false,
  "message": "Error description",
  "errors": {
    "field": "Error message"
  }
}
```

### Pagination Response
```json
{
  "success": true,
  "data": {
    "items": [ ... ],
    "pagination": {
      "page": 1,
      "pageSize": 20,
      "totalItems": 100,
      "totalPages": 5
    }
  }
}
```

---

## 🔒 Access Control

### Role Permissions:
- **Admin**: Full access to all endpoints
- **Manager**: All except user management (create/update/delete users)
- **Cashier**: Read access + customer/bill management

### Authentication Required:
- All endpoints except login require authentication
- Session-based authentication using cookies
- Session timeout: 30 minutes

---

## 🧪 Testing with cURL

### Login and Save Session
```bash
# Login and save cookies
curl -X POST http://localhost:8081/bookshop/api/auth/login \
  -H "Content-Type: application/json" \
  -d '{"username":"admin","password":"admin123"}' \
  -c cookies.txt

# Use saved session for subsequent requests
curl -X GET http://localhost:8081/bookshop/api/categories/active \
  -b cookies.txt
```

### Create a Customer
```bash
curl -X POST http://localhost:8081/bookshop/api/customers \
  -H "Content-Type: application/json" \
  -b cookies.txt \
  -d '{
    "accountNo": "CUST000003",
    "fullName": "Alice Johnson",
    "address": "789 Pine St, City",
    "phone": "+1122334455",
    "email": "alice@example.com"
  }'
```

### Create a Bill
```bash
curl -X POST http://localhost:8081/bookshop/api/bills \
  -H "Content-Type: application/json" \
  -b cookies.txt \
  -d '{
    "bill": {
      "customerId": 1,
      "paymentMethod": "cash",
      "paymentStatus": "paid"
    },
    "billItems": [
      {
        "itemId": 1,
        "quantity": 2,
        "unitPrice": 15.99
      }
    ]
  }'
```

---

## 🚀 Quick Start Guide

1. **Start the application**: `mvn tomcat7:run`
2. **Login**: POST to `/auth/login` with admin credentials
3. **Get categories**: GET `/categories/active`
4. **Create a customer**: POST to `/customers`
5. **Add items**: POST to `/items`
6. **Create bills**: POST to `/bills`

For more examples and testing, use the provided cURL commands or import into Postman!
