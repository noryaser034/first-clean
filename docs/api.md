====================================================================
دليل الربط الكامل لمشروع FirstClean (User & Admin Flows - Flutter)
====================================================================

قواعد عامة قبل البدء (Important for Flutter)
--------------------------------------------------------------------
1. الـ Headers:
   - Content-Type: application/json
   - أي Endpoint محمية بتحتاج في الهيدر:
     Authorization: Bearer <accessToken>

2. تسمية الحقول في الـ JSON:
   - السيرفر شغال بالإعداد الافتراضي لـ ASP.NET Core، فكل الأسماء بترجع
     camelCase (مثل: isSuccess, orderID, itemName).

3. شكل الـ Response الموحد:
   - في النجاح (200 OK):
     {
       "isSuccess": true,
       "data": { ... },
       "errorCode": null,
       "message": "رسالة النجاح"
     }

   - في خطأ التحقق أو البيانات (400 Bad Request):
     {
       "message": "سبب الخطأ",
       "data": null
     }
     (ملاحظة: ميثودز CreateService و UpdateService في Admin/Items بترجع كائن
      Result كامل في حالة الـ 400 يعني فيه isSuccess, data, errorCode, message).

   - في التوكن غير الصالح (401 Unauthorized):
     {
       "message": "Invalid user token"
     }

   - في خطأ السيرفر (500 Internal Server Error):
     {
       "message": "...",
       "innerException": "..."
     }


====================================================================
القسم الأول: دورة العميل (User Flow)
====================================================================
رحلة العميل جوه التطبيق بتمشي بالترتيب ده:
1. يفتح التطبيق يشوف الأصناف والخدمات المتاحة وأسعارها ويضيفهم للسلة (Cart).
2. يختار عنوان التوصيل (من عناوينه المسجلة أو يضيف عنوان جديد).
3. يأكد إنشاء الطلب (ويقدر يضيف كوبون خصم اختياري).
4. يتابع قائمة طلباته ويفتح تفاصيل أي طلب عشان يشوف حالة الطلب وحالة كل
   قطعة وموعد التسليم المتوقع.

--------------------------------------------------------------------
الخطوة 1: عرض الأصناف والخدمات (Home / Services Screen)
--------------------------------------------------------------------
أول ما العميل يفتح التطبيق، بنجيب كل الأصناف النشطة ومعاها قائمة الخدمات
والأسعار ومدة التنفيذ لكل خدمة (الـ Endpoint دي مفتوحة بدون Token).

- Method & URL: GET /api/User/Items/GetAll
- Auth: لا يتطلب Token
- Request: لا يوجد Body
- Response (200 OK):
{
  "isSuccess": true,
  "data": [
    {
      "itemID": 1,
      "itemName": "قميص",
      "services": [
        {
          "itemServiceID": 10,
          "serviceName": "غسيل وكوي",
          "price": 25.00,
          "durationDays": 2
        },
        {
          "itemServiceID": 11,
          "serviceName": "كوي فقط",
          "price": 15.00,
          "durationDays": 1
        }
      ]
    }
  ],
  "errorCode": null,
  "message": "Items retrieved successfully"
}

* ملاحظة للفرونت: اللي بنبعته للباك إند لما العميل يعمل أوردر هو itemServiceID (مش itemID).

--------------------------------------------------------------------
الخطوة 2: إدارة عناوين العميل (Addresses Screen / Checkout)
--------------------------------------------------------------------
قبل ما العميل يأكد الأوردر لازم يكون عنده addressID. فإما بنعرضله عناوينه
السابقة يختار منها، أو نفتحله فورم يضيف عنوان جديد.

أ) عرض عناوين العميل المسجلة:
- Method & URL: GET /api/User/Addresses/GetMyAddresses
- Auth: Bearer Token
- Response (200 OK):
{
  "isSuccess": true,
  "data": [
    {
      "addressID": 5,
      "phoneNumber": "01012345678",
      "streetName": "شارع التحرير",
      "area": "الدقي",
      "buildingNumber": "12",
      "apartmentNumber": "4",
      "landmark": "بجوار محطة المترو"
    }
  ],
  "errorCode": null,
  "message": "Addresses retrieved successfully"
}

ب) إضافة عنوان جديد:
- Method & URL: POST /api/User/Addresses/Create
- Auth: Bearer Token
- Request Body:
{
  "phoneNumber": "01012345678",
  "streetName": "شارع التحرير",
  "area": "الدقي",
  "buildingNumber": "12",
  "apartmentNumber": "4",
  "landmark": "بجوار محطة المترو"
}
(كل الحقول إجبارية ما عدا landmark اختياري وممكن يتبعت null أو فاضي).
- Response (200 OK):
{
  "isSuccess": true,
  "data": true,
  "errorCode": null,
  "message": "Address created successfully"
}
(بعد ما يرجع isSuccess: true، نادي GetMyAddresses عشان تجيبي الـ addressID الجديد).

--------------------------------------------------------------------
الخطوة 3: إنشاء الطلب (Checkout / Confirm Order)
--------------------------------------------------------------------
العميل اختار الأصناف من السلة (itemServiceID + quantity) + اختار addressID
+ (اختياري) كتب couponCode. السيرفر هو اللي بيحسب subTotal و discountAmount
و totalAmount من الداتابيز لضمان الأمان.

- Method & URL: POST /api/User/Orders/Create
- Auth: Bearer Token
- Request Body:
{
  "addressID": 5,
  "couponCode": "SAVE10",
  "items": [
    {
      "itemServiceID": 10,
      "quantity": 2
    },
    {
      "itemServiceID": 11,
      "quantity": 1
    }
  ]
}
(لو مفيش كوبون، ابعتي "couponCode": null أو "").
- Response (200 OK):
{
  "isSuccess": true,
  "data": {
    "orderID": 104,
    "subTotal": 65.00,
    "discountAmount": 6.50,
    "totalAmount": 58.50
  },
  "errorCode": null,
  "message": "Order created successfully"
}
- أشهر رسائل الخطأ (400 Bad Request):
  "Address not found" | "One or more items are not available" | "Invalid or expired coupon"

--------------------------------------------------------------------
الخطوة 4: متابعة طلبات العميل (My Orders & Order Details)
--------------------------------------------------------------------
أ) قائمة طلبات العميل (كروت الطلبات):
- Method & URL: GET /api/User/Orders/GetMyOrders
- Auth: Bearer Token
- Response (200 OK):
{
  "isSuccess": true,
  "data": [
    {
      "orderID": 104,
      "totalAmount": 58.50,
      "statusID": 1,
      "statusName": "Pending"
    }
  ],
  "errorCode": null,
  "message": "Orders retrieved successfully"
}

ب) تفاصيل طلب محدد:
لما العميل يضغط على أي كارت طلب، بنبعت الـ orderID عشان يعرض الفاتورة
وتفاصيل كل قطعة وحالتها وموعد استلامها.
- Method & URL: GET /api/User/Orders/GetDetails/{orderId}
- Auth: Bearer Token
- Response (200 OK):
{
  "isSuccess": true,
  "data": {
    "orderID": 104,
    "subTotal": 65.00,
    "discountAmount": 6.50,
    "totalAmount": 58.50,
    "statusID": 1,
    "statusName": "Pending",
    "items": [
      {
        "orderItemID": 201,
        "itemID": 1,
        "itemServiceID": 10,
        "itemName": "قميص",
        "serviceName": "غسيل وكوي",
        "quantity": 2,
        "unitPrice": 25.00,
        "subTotal": 50.00,
        "durationDays": 2,
        "expectedDeliveryDate": "2026-11-30T18:00:00",
        "statusID": 1,
        "statusName": "Pending"
      }
    ]
  },
  "errorCode": null,
  "message": "Order details retrieved successfully"
}


====================================================================
القسم الثاني: دورة الأدمن (Admin Flow)
====================================================================
دورة الأدمن مقسومة لـ 4 أجزاء رئيسية في لوحة التحكم:
1. إدارة الأصناف والخدمات والأسعار (اللي بتظهر للعميل).
2. إدارة كوبونات الخصم.
3. إدارة الطلبات والحالات (جلب الحالات، متابعة طلبات الأونلاين، تغيير حالة
   الطلب أو القطعة، وإنشاء طلبات أوفلاين لعملاء المحل).
4. إدارة الأشخاص / المستخدمين (استعراض المسجلين وتفاصيلهم وعناوينهم).

(كل Endpoints الأدمن بتتطلب Bearer Token برول Admin أو SuperAdmin، ما عدا
 Admin/Items حالياً الـ [Authorize] متعلّق عليه في الكود لكن الأفضل تبعتوا
 الـ Token معاه دائماً).

--------------------------------------------------------------------
أولاً: إدارة الأصناف والخدمات (/api/Admin/Items)
--------------------------------------------------------------------
1) إضافة صنف جديد (مثل: بدلة، جاكيت، سجادة):
- Method & URL: POST /api/Admin/Items/Create
- Request Body:
{
  "itemName": "بدلة"
}
- Response (200 OK):
{
  "isSuccess": true,
  "data": true,
  "errorCode": null,
  "message": "Item created successfully"
}

2) إضافة خدمة على صنف موجود (سعر + مدة بالأيام):
- Method & URL: POST /api/Admin/Items/CreateService
- Request Body:
{
  "itemID": 2,
  "serviceName": "تنظيف جاف",
  "price": 120.00,
  "durationDays": 3
}
- Response (200 OK):
{
  "isSuccess": true,
  "data": true,
  "errorCode": null,
  "message": "Item service created successfully"
}

3) تعديل سعر أو مدة خدمة موجودة:
- Method & URL: PUT /api/Admin/Items/UpdateService
- Request Body:
{
  "itemServiceID": 15,
  "price": 140.00,
  "durationDays": 4
}
- Response (200 OK):
{
  "isSuccess": true,
  "data": true,
  "errorCode": null,
  "message": "Item service updated successfully"
}

4) حذف صنف (Soft Delete — بيختفي من عند العميل):
- Method & URL: PUT /api/Admin/Items/Delete/{itemId}
- Response (200 OK):
{
  "isSuccess": true,
  "data": true,
  "errorCode": null,
  "message": "Item deleted successfully"
}

--------------------------------------------------------------------
ثانياً: إدارة الكوبونات (/api/Admin/Coupons)
--------------------------------------------------------------------
إنشاء كوبون خصم جديد:
- Method & URL: POST /api/Admin/Coupons/Create
- Auth: Bearer Token (Admin or SuperAdmin)
- Request Body:
{
  "code": "FIRST20",
  "discountType": "Percentage",
  "discountValue": 20,
  "maxUses": 100,
  "expiryDate": "2026-12-31T23:59:59"
}
- شروط مهمة في الفورم:
  * discountType: قيمته لازم تكون بالظبط "Percentage" (نسبة مئوية <= 100)
    أو "Fixed" (مبلغ ثابت).
  * maxUses و expiryDate: اختياريين (null لو غير محدود / بدون تاريخ انتهاء)،
    ولو اتبعت expiryDate لازم يكون في المستقبل.
- Response (200 OK):
{
  "isSuccess": true,
  "data": true,
  "errorCode": null,
  "message": "Coupon created successfully"
}

--------------------------------------------------------------------
ثالثاً: إدارة الطلبات والحالات (/api/Admin/Orders)
--------------------------------------------------------------------
(كلها تتطلب Bearer Token برول Admin أو SuperAdmin)

1) جلب كل حالات الطلب العامة (لعمل Dropdown في شاشة تعديل حالة الطلب):
- Method & URL: GET /api/Admin/Orders/GetAllStatuses
- Response (200 OK):
{
  "isSuccess": true,
  "data": [
    {
      "statusID": 1,
      "statusName": "Pending"
    },
    {
      "statusID": 2,
      "statusName": "InProgress"
    }
  ],
  "errorCode": null,
  "message": "Order statuses retrieved successfully"
}

2) جلب كل حالات العناصر داخل الطلب (لعمل Dropdown في شاشة تعديل حالة القطعة):
- Method & URL: GET /api/Admin/Orders/GetAllItemStatuses
- Response (200 OK):
{
  "isSuccess": true,
  "data": [
    {
      "statusID": 1,
      "statusName": "Pending"
    },
    {
      "statusID": 2,
      "statusName": "Washing"
    }
  ],
  "errorCode": null,
  "message": "Order item statuses retrieved successfully"
}

3) عرض كل الطلبات (أونلاين + أوفلاين):
- Method & URL: GET /api/Admin/Orders/GetAll
- Response (200 OK):
{
  "isSuccess": true,
  "data": [
    {
      "orderID": 104,
      "personID": 12,
      "customerID": null,
      "totalAmount": 58.50,
      "statusID": 1,
      "statusName": "Pending"
    },
    {
      "orderID": 105,
      "personID": null,
      "customerID": 7,
      "totalAmount": 80.00,
      "statusID": 1,
      "statusName": "Pending"
    }
  ],
  "errorCode": null,
  "message": "Orders retrieved successfully"
}
* ملاحظة للفرونت: لو personID له قيمة يبقى طلب عميل أونلاين (من التطبيق)،
  ولو customerID له قيمة يبقى طلب أوفلاين (اتعمل من لوحة الأدمن).

4) عرض تفاصيل أي طلب للأدمن:
- Method & URL: GET /api/Admin/Orders/GetDetails/{orderId}
- Response (200 OK):
{
  "isSuccess": true,
  "data": {
    "orderID": 104,
    "personID": 12,
    "customerID": null,
    "subTotal": 65.00,
    "discountAmount": 6.50,
    "totalAmount": 58.50,
    "statusID": 1,
    "statusName": "Pending",
    "items": [
      {
        "orderItemID": 201,
        "itemID": 1,
        "itemName": "قميص",
        "itemServiceID": 10,
        "serviceName": "غسيل وكوي",
        "quantity": 2,
        "unitPrice": 25.00,
        "subTotal": 50.00,
        "durationDays": 2,
        "expectedDeliveryDate": "2026-11-30T18:00:00",
        "statusID": 1,
        "statusName": "Pending"
      }
    ]
  },
  "errorCode": null,
  "message": "Order details retrieved successfully"
}

5) تحديث حالة الطلب ككل (تستخدمي statusID من GetAllStatuses):
- Method & URL: PUT /api/Admin/Orders/UpdateStatus
- Request Body:
{
  "orderID": 104,
  "statusID": 2
}
- Response (200 OK):
{
  "isSuccess": true,
  "data": true,
  "errorCode": null,
  "message": "Order status updated successfully"
}

6) تحديث حالة قطعة معينة داخل الطلب (تستخدمي statusID من GetAllItemStatuses):
- Method & URL: PUT /api/Admin/Orders/UpdateItemStatus
- Request Body:
{
  "orderItemID": 201,
  "statusID": 2
}
- Response (200 OK):
{
  "isSuccess": true,
  "data": true,
  "errorCode": null,
  "message": "Order item status updated successfully"
}

7) إنشاء طلب أوفلاين (عميل جاي المغسلة مباشرة ومش مسجل على التطبيق):
- Method & URL: POST /api/Admin/Orders/CreateOfflineOrder
- Request Body:
{
  "fullName": "أحمد محمد",
  "phoneNumber": "01099887766",
  "address": "المهندسين",
  "items": [
    {
      "itemServiceID": 10,
      "quantity": 3
    }
  ]
}
(fullName و items إجباريين؛ phoneNumber و address اختياريين).
- Response (200 OK):
{
  "isSuccess": true,
  "data": {
    "orderID": 105,
    "customerID": 7,
    "totalAmount": 75.00
  },
  "errorCode": null,
  "message": "Offline order created successfully"
}

--------------------------------------------------------------------
رابعاً: إدارة الأشخاص / المستخدمين (/api/Admin/Persons)
--------------------------------------------------------------------
(كلها تتطلب Bearer Token برول Admin أو SuperAdmin)

1) عرض كل الأشخاص المسجلين:
- Method & URL: GET /api/Admin/Persons/GetAll
- Response (200 OK):
{
  "isSuccess": true,
  "data": [
    {
      "personID": 12,
      "firstName": "محمد",
      "lastName": "علي",
      "email": "mohamed@example.com",
      "role": "User",
      "phoneNumber": "01012345678"
    }
  ],
  "errorCode": null,
  "message": "Persons retrieved successfully"
}

2) عرض تفاصيل شخص معين + عناوينه:
- Method & URL: GET /api/Admin/Persons/GetById/{personId}
- Response (200 OK):
{
  "isSuccess": true,
  "data": {
    "personID": 12,
    "firstName": "محمد",
    "lastName": "علي",
    "email": "mohamed@example.com",
    "role": "User",
    "phoneNumber": "01012345678",
    "addresses": [
      {
        "addressID": 5,
        "phoneNumber": "01012345678",
        "streetName": "شارع التحرير",
        "area": "الدقي",
        "buildingNumber": "12",
        "apartmentNumber": "4",
        "landmark": "بجوار محطة المترو"
      }
    ]
  },
  "errorCode": null,
  "message": "Person details retrieved successfully"
}


====================================================================
ملخص سريع لكل الـ Endpoints بالترتيب
====================================================================
[User]
- GET  /api/User/Items/GetAll                   (مفتوح)
- GET  /api/User/Addresses/GetMyAddresses       (Token)
- POST /api/User/Addresses/Create               (Token)
- POST /api/User/Orders/Create                  (Token)
- GET  /api/User/Orders/GetMyOrders             (Token)
- GET  /api/User/Orders/GetDetails/{orderId}    (Token)

[Admin]
- POST /api/Admin/Items/Create                  (Admin - معلق مؤقتاً)
- POST /api/Admin/Items/CreateService           (Admin - معلق مؤقتاً)
- PUT  /api/Admin/Items/UpdateService           (Admin - معلق مؤقتاً)
- PUT  /api/Admin/Items/Delete/{itemId}         (Admin - معلق مؤقتاً)
- POST /api/Admin/Coupons/Create                (Admin, SuperAdmin)
- GET  /api/Admin/Orders/GetAllStatuses         (Admin, SuperAdmin)
- GET  /api/Admin/Orders/GetAllItemStatuses     (Admin, SuperAdmin)
- GET  /api/Admin/Orders/GetAll                 (Admin, SuperAdmin)
- GET  /api/Admin/Orders/GetDetails/{orderId}   (Admin, SuperAdmin)
- PUT  /api/Admin/Orders/UpdateStatus           (Admin, SuperAdmin)
- PUT  /api/Admin/Orders/UpdateItemStatus       (Admin, SuperAdmin)
- POST /api/Admin/Orders/CreateOfflineOrder     (Admin, SuperAdmin)
- GET  /api/Admin/Persons/GetAll                (Admin, SuperAdmin)
- GET  /api/Admin/Persons/GetById/{personId}    (Admin, SuperAdmin)

====================================================================
Live server notes (verified 2026-11-30, these win over the text above)
====================================================================
- POST /api/Auth/registered: firstName, lastName, phoneNumber, password, email, role.
  Only role "User" was accepted, "Admin" returns 400 "Invalid role".
  A taken phone returns 400 {"message": "Email already exists"}.
- POST /api/Auth/Login: {phoneNumber, passwordHash} (changed 2026-12-01; was {email, passwordHash}).
  Send the plain phone in phoneNumber and the plain password in passwordHash.
  Returns {isSuccess, data, errorCode, message};
  data = personID, firstName, lastName, email, role, accessToken, refreshToken.
  Wrong login returns 400 text/plain "Invalid credentials".
- POST /api/Auth/RefreshAccessToken: {email, refreshToken}. data = accessToken, refreshToken (rotated).
  Still keyed by email, so the app keeps building the internal email for refresh only.
  IMPORTANT (verified 2026-12-01): refresh only succeeds when {email} matches the account's
  stored email. The admin account (personID 7) has email null and an empty JWT emailaddress
  claim, so refresh returns 400 "Invalid refresh token" for any email the app can send
  (constructed or empty). Customer refresh works because the constructed
  <phone>@firstclean.invalid matches the registered email. Effect: when the admin access
  token expires, the app cannot refresh and the admin is logged out. There is no app-only
  fix while the admin has no server email; the proper fix is a backend one (give admins an
  email, or let RefreshAccessToken accept phoneNumber / personID).
- JWT: first name in http://schemas.xmlsoap.org/ws/2005/05/identity/claims/name,
  role in http://schemas.microsoft.com/ws/2008/06/identity/claims/role.
- Login is by phone now; the app builds the internal email 01XXXXXXXXX@firstclean.invalid only for register and refresh. Accounts registered through the app carry that email.
- Addresses/Create: landmark must be "" when empty, null returns 400 (validation errors).
- Orders/Create: couponCode must be "" when empty, null returns 400 (validation errors).
- Orders/Create: itemServiceID 0 returns 400 "Invalid item", IDs 1 and 2 work.
- statusName is Arabic on every endpoint. Order statuses (1..4): جاري الاستلام, تم الاستلام بواسطة المغسلة, جاري التسليم, تم التسليم. Item statuses (1..4): قيد الغسيل, تم الغسيل, تم الكي, تم الانتهاء (verified live 2026-12-01). UpdateStatus/UpdateItemStatus fields are unchanged (orderID|orderItemID + statusID).
- Validation errors are problem+json with "errors" and no "message". A 401 has an empty body.
- Dates have no timezone and follow the server clock, assumed Central European Time (UTC+1, UTC+2 from the last Sunday of March to the last Sunday of October). Only UTC+1 in winter is verified. The app reads and writes them only through `ServerDate` in `core/utils`, which converts to the device local time.
- GetAllStatuses and GetAllItemStatuses return 403 for a User token. GetDetails of an unknown order returns 400 "Order not found".
- The JWT has no last name and no phone. The app keeps lastName from the Login response and shows the login as the contact.
- A missing personID or customerID can be null or 0. The app treats both as missing through `OptionalId` in `core/utils`.
