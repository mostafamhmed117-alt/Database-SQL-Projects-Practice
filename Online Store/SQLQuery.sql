Create database OlineStore;

use OlineStore;

create table ProductCategories (
CategoryID int constraint PK_Category primary key,
CategoryName nvarchar(100)
);

create table ProductCatalog (
ProductID int constraint PK_Product primary key,
ProductName nvarchar(100) not null,
Description nvarchar(500),
Price decimal not null,
QuantityInStock int not null,
CategoryID int Constraint FK_Category references ProductCategories(CategoryID)
);

create table ProductImages(
ImageID int Constraint PK_Image primary key,
ImageURL nvarchar(400) not null,
ProductID int Constraint FK_ProductImage references ProductCatalog(ProductID),
ImageOrder tinyint not null
);


create table Customers(
CustomerID int Constraint PK_Customer primary key,
Name nvarchar(100) not null,
Email nvarchar(100) not null,
Phone nvarchar(20) not null,
Address nvarchar(200) not null,
Username nvarchar(100) not null,
Password nvarchar(100) not null
);

create table Reviews(
ReviewID int primary key,
ProductID int Constraint FK_ProductReview references ProductCatalog(ProductID),
CustomerID int Constraint FK_CustomerReview references Customers(CustomerID),
ReviewText nvarchar(500) not null,
Rating tinyint not null,
ReviewDate datetime2 not null
);

create table Orders(
OrderID int Constraint PK_Order primary key,
CustomerID int Constraint FK_CustomerOrder references Customers(CustomerID),
OrderDate datetime2 not null,
TotalAmount decimal not null,
Status tinyint not null
);

create table OrderItems(
OrderID int Constraint FK_OrderItem references Orders(OrderID),
ProductID int Constraint FK_ProductOrder references ProductCatalog(ProductID),
Quantity int not null,
Price decimal not null,
TotalItemsPrice decimal not null,
Constraint PK_OrderItem Primary key(OrderID, ProductID)
);

create table Payments(
PaymentID int Constraint PK_Payment primary key,
OrderID int Constraint FK_OrderPayment references Orders(OrderID),
Amount decimal not null,
PaymentMethod nvarchar(50) not null,
TransactionDate datetime2 not null
);

Create table Shippings (
ShippingID int primary key,
OrderID int Constraint FK_OrderShipping references Orders(OrderID),
CarrierName nvarchar(100) not null,
TrackingNumber nvarchar(50) not null,
ShippingStatus tinyint not null,
EstimatedDeliveryDate datetime2 not null,
ActualDeliveryDate datetime2
);