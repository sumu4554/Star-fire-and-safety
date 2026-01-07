-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Dec 01, 2025 at 10:14 AM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `starfire`
--

-- --------------------------------------------------------

--
-- Table structure for table `admin_users`
--

CREATE TABLE `admin_users` (
  `id` int(11) NOT NULL,
  `username` varchar(50) NOT NULL,
  `password` varchar(255) NOT NULL,
  `role` varchar(50) DEFAULT 'Administrator',
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `admin_users`
--

INSERT INTO `admin_users` (`id`, `username`, `password`, `role`, `created_at`, `updated_at`) VALUES
(1, 'admin', 'admin123', 'Administrator', '2025-11-18 12:58:57', '2025-11-18 12:58:57');

-- --------------------------------------------------------

--
-- Table structure for table `customers`
--

CREATE TABLE `customers` (
  `id` int(11) NOT NULL,
  `name` varchar(255) NOT NULL,
  `company_name` varchar(255) DEFAULT NULL,
  `pan_card` varchar(20) DEFAULT NULL,
  `gst` varchar(20) DEFAULT NULL,
  `mobile` varchar(20) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `description` text DEFAULT NULL,
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `customers`
--

INSERT INTO `customers` (`id`, `name`, `company_name`, `pan_card`, `gst`, `mobile`, `email`, `description`, `created_at`, `updated_at`) VALUES
(1, 'Isom Metz', 'Hartmann Group', 'kl156431152', '633', '632-415-2805', 'your.email+fakedata61905@gmail.com', 'Officia illum asperiores adipisci vitae.', '2025-11-18 15:43:07', '2025-11-18 15:43:07'),
(2, 'John brew', 'Boyle, Morissette and Crona', NULL, '156', '291-865-0266', 'your.48100@gmail.com', 'Impedit rerum nobis dignissimos cupiditate delectus excepturi.', '2025-11-20 11:19:37', '2025-11-20 12:07:15');

-- --------------------------------------------------------

--
-- Table structure for table `customer_addresses`
--

CREATE TABLE `customer_addresses` (
  `id` int(11) NOT NULL,
  `customer_id` int(11) NOT NULL,
  `type` enum('billing','delivery') NOT NULL,
  `line1` varchar(255) DEFAULT NULL,
  `line2` varchar(255) DEFAULT NULL,
  `pincode` varchar(20) DEFAULT NULL,
  `street` varchar(100) DEFAULT NULL,
  `house_flat_shop_no` varchar(100) DEFAULT NULL,
  `village` varchar(100) DEFAULT NULL,
  `mandal` varchar(100) DEFAULT NULL,
  `state` varchar(100) DEFAULT NULL,
  `mobile` varchar(20) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `created_at` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `customer_addresses`
--

INSERT INTO `customer_addresses` (`id`, `customer_id`, `type`, `line1`, `line2`, `pincode`, `street`, `house_flat_shop_no`, `village`, `mandal`, `state`, `mobile`, `email`, `created_at`) VALUES
(1, 1, 'delivery', '217-777-5675', '614-912-1843', '72045', '1540 Alexandria Vista', '518', 'Aut nobis quam magni sunt veniam a.', 'Earum suscipit autem omnis natus delectus.', 'Tennessee', 'Internal Response St', 'your.email+fakedata69645@gmail.com', '2025-11-18 15:43:57'),
(2, 2, 'billing', '731 Maverick Keys', '102-643-7653', 'Distinctio rerum ten', '797 Rogahn Pike', '305', 'Sylvia Yost', 'Judson Leffler', 'Kansas', '518-612-2460', 'your.email+fakedata75332@gmail.com', '2025-11-20 11:31:39'),
(3, 2, 'delivery', '964-255-2254', '889-888-8676', '54788', '7822 Runte Stravenue', '386', 'Eum labore asperiores provident illo doloribus laborum.', 'Nisi dolorum molestias dolorem illum voluptatum omnis omnis odio.', 'Oregon', 'Senior Communication', 'your.email+fakedata26809@gmail.com', '2025-11-20 11:32:42'),
(4, 2, 'billing', 'Sinivasa Nilayam Simon Nagar Kurmanpalem', '', '530046', 'Sinivasa Nilayam Simon Nagar Kurmanpalem', '', '', '', 'Andhra Pradesh', '09121333372', 'aksbas22@gmail.com', '2025-11-22 16:31:50'),
(5, 1, 'billing', 'Nirmala convent Road', 'Near Benz Circle', '520010', 'Murali nagar 4th line kaanur', '', '', '', 'Andhra Pradesh', '09515446080', NULL, '2025-11-22 16:32:03'),
(6, 1, 'delivery', 'gandhi naagr', 'Ponduru village ponduru mandal', '532168', 'Narasannapeta', '341', 'PATAMATS', 'VIJAYAWADA', 'Andhra Pradesh', '07901518318', 'sreeaksharatechnology@gmail.com', '2025-11-22 16:33:02');

-- --------------------------------------------------------

--
-- Table structure for table `inventory_items`
--

CREATE TABLE `inventory_items` (
  `id` int(11) NOT NULL,
  `name` varchar(255) NOT NULL,
  `unit` varchar(50) NOT NULL,
  `rate` decimal(10,2) NOT NULL,
  `hsn_code` varchar(50) DEFAULT NULL,
  `purchase_location` varchar(255) DEFAULT NULL,
  `delivery_location` varchar(255) DEFAULT NULL,
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `cost` decimal(10,2) DEFAULT 0.00,
  `quantity` decimal(10,2) DEFAULT 0.00
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `inventory_items`
--

INSERT INTO `inventory_items` (`id`, `name`, `unit`, `rate`, `hsn_code`, `purchase_location`, `delivery_location`, `created_at`, `updated_at`, `cost`, `quantity`) VALUES
(18, 'GI Pipe 2 Inch', 'pcs', 7800.00, '730630', 'Vijayawada', 'Guntur', '2025-12-01 12:42:19', '2025-12-01 12:42:19', 520.00, 15.00),
(19, 'Elbow 90° (2 Inch)', 'pcs', 4500.00, '730799', 'Hyderabad', 'Vijayawada', '2025-12-01 12:43:35', '2025-12-01 14:34:42', 520.00, 200.00);

-- --------------------------------------------------------

--
-- Table structure for table `invoices`
--

CREATE TABLE `invoices` (
  `id` int(11) NOT NULL,
  `invoice_number` text NOT NULL,
  `invoice_date` text NOT NULL,
  `waybill_number` text DEFAULT NULL,
  `po_number` text DEFAULT NULL,
  `billing_address` text DEFAULT NULL,
  `delivery_address` text DEFAULT NULL,
  `customer_id` int(11) DEFAULT NULL,
  `items` text DEFAULT NULL,
  `type` text DEFAULT 'invoice',
  `status` text DEFAULT 'unpaid',
  `approval_status` text DEFAULT 'pending',
  `user_id` int(11) DEFAULT NULL,
  `user_role` text DEFAULT NULL,
  `discount_total` double DEFAULT 0,
  `total` double DEFAULT 0,
  `submission_time` datetime DEFAULT NULL,
  `tax_types` text DEFAULT NULL,
  `created_at` text DEFAULT current_timestamp(),
  `updated_at` text DEFAULT current_timestamp(),
  `sale_type` text DEFAULT 'Intra-State',
  `total_cgst` double DEFAULT 0,
  `total_sgst` double DEFAULT 0,
  `total_igst` double DEFAULT 0,
  `notes` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `invoices`
--

INSERT INTO `invoices` (`id`, `invoice_number`, `invoice_date`, `waybill_number`, `po_number`, `billing_address`, `delivery_address`, `customer_id`, `items`, `type`, `status`, `approval_status`, `user_id`, `user_role`, `discount_total`, `total`, `submission_time`, `tax_types`, `created_at`, `updated_at`, `sale_type`, `total_cgst`, `total_sgst`, `total_igst`, `notes`) VALUES
(12, 'INV-2025-001', '2025-12-01', 'INV01', 'INVPD001', 'Nirmala convent Road, Near Benz Circle, Murali nagar 4th line kaanur, Andhra Pradesh, 520010', '217-777-5675, 614-912-1843, 518, 1540 Alexandria Vista, Aut nobis quam magni sunt veniam a., Earum suscipit autem omnis natus delectus., Tennessee, 72045', 1, '[{\"id\":1764579913625,\"type\":\"product\",\"supplier_id\":6,\"product_id\":19,\"service_id\":\"\",\"hsn\":\"730799\",\"name\":\"Elbow 90° (2 Inch)\",\"description\":\"Elbow 90° (2 Inch)\",\"unit\":\"pcs\",\"quantity\":\"30\",\"rate\":520,\"discountType\":\"amount\",\"discount\":0,\"tax\":18,\"amount\":15600,\"total\":18408,\"inventory_item_id\":19,\"stockPrice\":520,\"product_id_for_price\":8}]', 'invoice', 'paid', 'pending', 1, 'Administrator', 0, 18408, NULL, NULL, '2025-12-01 14:35:33', '2025-12-01 14:35:33', 'Intra-State', 1404, 1404, 0, 'NO INVOICE');

-- --------------------------------------------------------

--
-- Table structure for table `products`
--

CREATE TABLE `products` (
  `id` int(11) NOT NULL,
  `name` varchar(255) NOT NULL,
  `description` text DEFAULT NULL,
  `hsn_code` varchar(50) DEFAULT NULL,
  `tax` decimal(5,2) DEFAULT 18.00,
  `unit` varchar(50) DEFAULT NULL,
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `products`
--

INSERT INTO `products` (`id`, `name`, `description`, `hsn_code`, `tax`, `unit`, `created_at`, `updated_at`) VALUES
(6, 'HDPE Pipe 110mm', NULL, '39172100', 10.00, 'meter', '2025-11-22 11:29:07', '2025-11-22 11:29:07'),
(7, 'GI Pipe 2 Inch (Medium Class)', NULL, '73063090', 10.00, 'meter', '2025-11-22 14:21:25', '2025-11-22 14:21:25'),
(8, 'Elbow 90° (2 Inch)', NULL, '730799', 10.00, 'pcs', '2025-12-01 12:45:52', '2025-12-01 12:45:52');

-- --------------------------------------------------------

--
-- Table structure for table `quotes`
--

CREATE TABLE `quotes` (
  `id` int(11) NOT NULL,
  `quote_number` text NOT NULL,
  `quote_date` text NOT NULL,
  `waybill_number` text DEFAULT NULL,
  `po_number` text DEFAULT NULL,
  `billing_address` text DEFAULT NULL,
  `delivery_address` text DEFAULT NULL,
  `customer_id` int(11) DEFAULT NULL,
  `items` text DEFAULT NULL,
  `type` text DEFAULT 'quote',
  `status` text DEFAULT 'pending',
  `approval_status` text DEFAULT 'pending',
  `user_id` int(11) DEFAULT NULL,
  `user_role` text DEFAULT NULL,
  `discount_total` double DEFAULT 0,
  `total` double DEFAULT 0,
  `created_at` text DEFAULT current_timestamp(),
  `updated_at` text DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `roles`
--

CREATE TABLE `roles` (
  `id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `created_at` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `roles`
--

INSERT INTO `roles` (`id`, `name`, `created_at`) VALUES
(1, 'admin', '2025-11-18 12:53:55'),
(2, 'manager', '2025-11-18 12:53:55'),
(3, 'staff', '2025-11-18 12:53:55');

-- --------------------------------------------------------

--
-- Table structure for table `role_works`
--

CREATE TABLE `role_works` (
  `role_id` int(11) NOT NULL,
  `work_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `role_works`
--

INSERT INTO `role_works` (`role_id`, `work_id`) VALUES
(1, 1),
(1, 2),
(1, 3),
(1, 4),
(1, 5),
(1, 6),
(1, 7),
(1, 8);

-- --------------------------------------------------------

--
-- Table structure for table `services`
--

CREATE TABLE `services` (
  `id` int(11) NOT NULL,
  `name` varchar(255) NOT NULL,
  `description` text DEFAULT NULL,
  `hsn_code` varchar(50) NOT NULL,
  `tax` decimal(5,2) DEFAULT 18.00,
  `price` decimal(10,2) DEFAULT 0.00,
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `settings`
--

CREATE TABLE `settings` (
  `id` int(11) NOT NULL,
  `name` varchar(255) DEFAULT NULL,
  `email` varchar(255) DEFAULT NULL,
  `phone_number` varchar(20) DEFAULT NULL,
  `company_name` varchar(255) DEFAULT NULL,
  `gst_number` varchar(50) DEFAULT NULL,
  `address` text DEFAULT NULL,
  `theme` varchar(20) DEFAULT NULL,
  `financial_year_start` varchar(7) DEFAULT NULL,
  `logo` varchar(255) DEFAULT NULL,
  `signature` varchar(255) DEFAULT NULL,
  `bank_name` varchar(255) DEFAULT NULL,
  `bank_holder_name` varchar(255) DEFAULT NULL,
  `account_number` varchar(50) DEFAULT NULL,
  `ifsc_code` varchar(20) DEFAULT NULL,
  `branch_name` varchar(255) DEFAULT NULL,
  `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `settings`
--

INSERT INTO `settings` (`id`, `name`, `email`, `phone_number`, `company_name`, `gst_number`, `address`, `theme`, `financial_year_start`, `logo`, `signature`, `bank_name`, `bank_holder_name`, `account_number`, `ifsc_code`, `branch_name`, `updated_at`) VALUES
(1, 'Sree Akshara Technologies', 'sreeaksharatechnology@gmail.com', '07901518318', 'Sree Akshara Technologies', '', 'Narasannapeta', 'Light', '', '', '', '', '', '', '', '', '2025-11-22 16:53:26');

-- --------------------------------------------------------

--
-- Table structure for table `staff`
--

CREATE TABLE `staff` (
  `id` int(11) NOT NULL,
  `name` varchar(255) NOT NULL,
  `role_id` int(11) NOT NULL,
  `email` varchar(255) DEFAULT NULL,
  `password` varchar(255) NOT NULL,
  `mobile` varchar(20) DEFAULT NULL,
  `alternate_mobile` varchar(20) DEFAULT NULL,
  `aadhar` varchar(20) DEFAULT NULL,
  `study_certificate` varchar(255) DEFAULT NULL,
  `department` varchar(100) DEFAULT NULL,
  `date_joined` date DEFAULT NULL,
  `status` enum('active','inactive') DEFAULT 'active',
  `description` text DEFAULT NULL,
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `staff`
--

INSERT INTO `staff` (`id`, `name`, `role_id`, `email`, `password`, `mobile`, `alternate_mobile`, `aadhar`, `study_certificate`, `department`, `date_joined`, `status`, `description`, `created_at`, `updated_at`) VALUES
(1, 'Akshara ', 2, 'akshara@gmail.com', 'Akshara@05', '09121333372', '09121333372', '302156431234', '', 'fire', '2025-11-22', 'active', '', '2025-11-22 15:46:10', '2025-11-22 15:46:10'),
(2, 'Jhanavi ', 3, 'jahanavi@gmail.com', '1234456', '09293777799', '', '302156431231', '', 'electronics', '0000-00-00', 'active', '', '2025-11-22 15:50:29', '2025-11-22 15:50:29'),
(3, 'Lokesh Anakapalli', 1, 'LOKESH@GMAIL.COM', '1234456', '09515446080', '', '302156431231', '', 'SOFTWARE', '2025-11-22', 'active', '', '2025-11-22 16:09:59', '2025-11-22 16:09:59');

-- --------------------------------------------------------

--
-- Table structure for table `staff_expenditures`
--

CREATE TABLE `staff_expenditures` (
  `id` int(11) NOT NULL,
  `staff_id` int(11) NOT NULL,
  `type` enum('Salary','Bonus','Reimbursement','Other') NOT NULL,
  `amount` decimal(10,2) NOT NULL,
  `payment_date` date NOT NULL,
  `status` enum('Paid','Pending','Cancelled') DEFAULT 'Pending',
  `notes` text DEFAULT NULL,
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `stock_entries`
--

CREATE TABLE `stock_entries` (
  `id` int(11) NOT NULL,
  `product_id` int(11) NOT NULL,
  `supplier_id` int(11) NOT NULL,
  `quantity` decimal(10,2) NOT NULL,
  `unit` varchar(50) NOT NULL,
  `price` decimal(10,2) NOT NULL,
  `date` date NOT NULL,
  `discount` decimal(10,2) DEFAULT 0.00,
  `tax` decimal(5,2) DEFAULT 0.00,
  `subtotal` decimal(12,2) NOT NULL,
  `total` decimal(12,2) NOT NULL,
  `created_at` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `stock_entries`
--

INSERT INTO `stock_entries` (`id`, `product_id`, `supplier_id`, `quantity`, `unit`, `price`, `date`, `discount`, `tax`, `subtotal`, `total`, `created_at`) VALUES
(20, 8, 6, 70.00, 'pcs', 520.00, '2025-12-01', 0.00, 10.00, 36400.00, 40040.00, '2025-12-01 12:45:52');

-- --------------------------------------------------------

--
-- Table structure for table `stock_outwards`
--

CREATE TABLE `stock_outwards` (
  `id` int(11) NOT NULL,
  `invoice_id` int(11) NOT NULL,
  `product_id` int(11) NOT NULL,
  `customer_id` int(11) NOT NULL,
  `quantity` decimal(10,2) NOT NULL,
  `unit` varchar(50) NOT NULL,
  `selling_price` decimal(10,2) NOT NULL,
  `date` date NOT NULL,
  `created_at` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `stock_outwards`
--

INSERT INTO `stock_outwards` (`id`, `invoice_id`, `product_id`, `customer_id`, `quantity`, `unit`, `selling_price`, `date`, `created_at`) VALUES
(1, 12, 19, 1, 30.00, 'pcs', 520.00, '2025-12-01', '2025-12-01 14:35:33');

-- --------------------------------------------------------

--
-- Table structure for table `suppliers`
--

CREATE TABLE `suppliers` (
  `id` int(11) NOT NULL,
  `name` varchar(255) NOT NULL,
  `company_name` varchar(255) DEFAULT NULL,
  `gst` varchar(20) DEFAULT NULL,
  `phone` varchar(20) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `address` text DEFAULT NULL,
  `description` text DEFAULT NULL,
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `company_website` varchar(255) DEFAULT NULL,
  `company_number` varchar(20) DEFAULT NULL,
  `role` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `suppliers`
--

INSERT INTO `suppliers` (`id`, `name`, `company_name`, `gst`, `phone`, `email`, `address`, `description`, `created_at`, `updated_at`, `company_website`, `company_number`, `role`) VALUES
(3, 'Rajesh Sharma', 'FlowMax Pipes & Fittings Pvt. Ltd.', '27AAAPR9876K1Z3', '+91 98765 44321', NULL, NULL, NULL, '2025-11-22 10:52:15', '2025-11-22 10:52:15', 'www.flowmaxpipes.in', '020-4558 9922', 'Salesperson'),
(4, 'Anil Mehta', 'Mehta Industrial Pipelines', '24AACCM3344J1Z4', '+91 90909 66221', NULL, NULL, NULL, '2025-11-22 10:58:01', '2025-11-22 11:05:57', 'www.mehtapipelines.com', '079-2255 8811', 'Salesperson'),
(5, 'Vikram Patil', 'Patil Steel Tubes & Co.', '29AABCV2211A1Z4', '+91 99887 55441', NULL, NULL, NULL, '2025-11-22 10:59:18', '2025-11-22 10:59:18', 'www.patilsteeltubes.in', '080-3221 7710', 'Manager'),
(6, 'Deepa Ramaswamy', '33AAACD6677Q1Z2', '33AAACD6677Q1Z2', '+91 91234 00991', NULL, NULL, NULL, '2025-11-22 11:04:17', '2025-11-22 11:04:17', 'www.ramasupplyengineering.com', '044-4500 2299', 'Owner');

-- --------------------------------------------------------

--
-- Table structure for table `user_activity_log`
--

CREATE TABLE `user_activity_log` (
  `id` int(11) NOT NULL,
  `user_id` int(11) DEFAULT NULL,
  `user_name` varchar(255) DEFAULT NULL,
  `action_type` varchar(100) NOT NULL,
  `table_name` varchar(100) DEFAULT NULL,
  `record_id` int(11) DEFAULT NULL,
  `old_values` text DEFAULT NULL,
  `new_values` text DEFAULT NULL,
  `user_role` varchar(100) DEFAULT NULL,
  `description` text DEFAULT NULL,
  `ip_address` varchar(45) DEFAULT NULL,
  `user_agent` text DEFAULT NULL,
  `created_at` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `user_activity_log`
--

INSERT INTO `user_activity_log` (`id`, `user_id`, `user_name`, `action_type`, `table_name`, `record_id`, `old_values`, `new_values`, `user_role`, `description`, `ip_address`, `user_agent`, `created_at`) VALUES
(1, NULL, 'Unknown User', 'CREATE_FAILED', 'invoices', NULL, NULL, '{\"invoice_number\":\"INV-2025-001\",\"customer_id\":2,\"total\":3009}', 'Administrator', 'Failed to create invoice INV-2025-001 for customer ID 2', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36', '2025-11-20 16:15:49'),
(2, NULL, 'Unknown User', 'CREATE_FAILED', 'invoices', NULL, NULL, '{\"invoice_number\":\"INV-2025-001\",\"customer_id\":2,\"total\":6018}', 'Administrator', 'Failed to create invoice INV-2025-001 for customer ID 2', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36', '2025-11-20 16:19:46'),
(3, NULL, 'Unknown User', 'CREATE_FAILED', 'invoices', NULL, NULL, '{\"invoice_number\":\"INV-2025-001\",\"customer_id\":2,\"total\":6018}', 'Administrator', 'Failed to create invoice INV-2025-001 for customer ID 2', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36', '2025-11-20 16:19:52'),
(4, NULL, 'Unknown User', 'CREATE_FAILED', 'invoices', NULL, NULL, '{\"invoice_number\":\"INV-2025-001\",\"customer_id\":2,\"total\":6018}', 'Administrator', 'Failed to create invoice INV-2025-001 for customer ID 2', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36', '2025-11-20 16:23:47'),
(5, NULL, 'Unknown', 'CREATE', 'invoices', 1, NULL, '{\"invoice_number\":\"INV-2025-001\",\"invoice_date\":\"2025-11-20\",\"customer_id\":2,\"type\":\"invoice\",\"status\":\"unpaid\",\"total\":2242}', 'Administrator', 'Created new invoice INV-2025-001 for customer ID 2 with total ₹2242', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36', '2025-11-20 16:49:20'),
(6, NULL, 'Unknown User', 'CREATE', 'invoices', 1, NULL, '{\"invoice_number\":\"INV-2025-001\",\"invoice_date\":\"2025-11-20\",\"customer_id\":2,\"type\":\"invoice\",\"status\":\"unpaid\",\"total\":2242,\"sale_type\":\"Intra-State\"}', 'Administrator', 'Created new invoice INV-2025-001 for customer ID 2 with total ₹2242', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36', '2025-11-20 16:49:20'),
(7, NULL, 'Unknown User', 'UPDATE_FAILED', 'invoices', 1, NULL, '{\"invoice_number\":\"INV-2025-001\",\"customer_id\":2,\"total\":2242}', 'Administrator', 'Failed to update invoice INV-2025-001 for customer ID 2', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36', '2025-11-20 16:49:56'),
(8, NULL, 'Unknown User', 'UPDATE_FAILED', 'invoices', 1, NULL, '{\"invoice_number\":\"INV-2025-001\",\"customer_id\":2,\"total\":2242}', 'Administrator', 'Failed to update invoice INV-2025-001 for customer ID 2', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36', '2025-11-20 16:49:59'),
(9, NULL, 'Unknown User', 'UPDATE_FAILED', 'invoices', 1, NULL, '{\"invoice_number\":\"INV-2025-001\",\"customer_id\":2,\"total\":2242}', 'Administrator', 'Failed to update invoice INV-2025-001 for customer ID 2', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36', '2025-11-20 16:51:11'),
(10, NULL, 'Unknown User', 'UPDATE_FAILED', 'invoices', 1, NULL, '{\"invoice_number\":\"INV-2025-001\",\"customer_id\":2,\"total\":2242}', 'Administrator', 'Failed to update invoice INV-2025-001 for customer ID 2', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36', '2025-11-20 16:51:17'),
(11, NULL, 'Unknown User', 'UPDATE_FAILED', 'invoices', 1, NULL, '{\"invoice_number\":\"INV-2025-001\",\"customer_id\":2,\"total\":2242}', 'Administrator', 'Failed to update invoice INV-2025-001 for customer ID 2', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36', '2025-11-20 16:54:11'),
(12, NULL, 'Unknown', 'UPDATE', 'invoices', 1, '{\"invoice_number\":\"INV-2025-001\",\"invoice_date\":\"2025-11-20\",\"customer_id\":2,\"total\":2242,\"status\":\"unpaid\"}', '{\"invoice_number\":\"INV-2025-001\",\"invoice_date\":\"2025-11-20\",\"customer_id\":2,\"total\":2242,\"status\":\"paid\",\"sale_type\":\"Intra-State\"}', 'Administrator', 'Updated invoice INV-2025-001 for customer ID 2', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36', '2025-11-20 16:57:23'),
(13, NULL, 'Unknown User', 'UPDATE', 'invoices', 1, '{\"invoice_number\":\"INV-2025-001\",\"invoice_date\":\"2025-11-20\",\"customer_id\":2,\"total\":2242,\"status\":\"unpaid\",\"sale_type\":\"Intra-State\"}', '{\"invoice_number\":\"INV-2025-001\",\"invoice_date\":\"2025-11-20\",\"customer_id\":2,\"total\":2242,\"status\":\"paid\",\"sale_type\":\"Intra-State\"}', 'Administrator', 'Updated invoice INV-2025-001 for customer ID 2', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36', '2025-11-20 16:57:23'),
(14, NULL, 'Unknown', 'UPDATE', 'invoices', 1, '{\"invoice_number\":\"INV-2025-001\",\"invoice_date\":\"2025-11-20\",\"customer_id\":2,\"total\":2242,\"status\":\"paid\"}', '{\"invoice_number\":\"INV-2025-001\",\"invoice_date\":\"2025-11-20\",\"customer_id\":2,\"total\":2242,\"status\":\"paid\",\"sale_type\":\"Intra-State\"}', 'Administrator', 'Updated invoice INV-2025-001 for customer ID 2', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36', '2025-11-20 16:57:28'),
(15, NULL, 'Unknown User', 'UPDATE', 'invoices', 1, '{\"invoice_number\":\"INV-2025-001\",\"invoice_date\":\"2025-11-20\",\"customer_id\":2,\"total\":2242,\"status\":\"paid\",\"sale_type\":\"Intra-State\"}', '{\"invoice_number\":\"INV-2025-001\",\"invoice_date\":\"2025-11-20\",\"customer_id\":2,\"total\":2242,\"status\":\"paid\",\"sale_type\":\"Intra-State\"}', 'Administrator', 'Updated invoice INV-2025-001 for customer ID 2', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36', '2025-11-20 16:57:28'),
(16, NULL, 'Unknown', 'CREATE', 'invoices', 2, NULL, '{\"invoice_number\":\"INV-2025-002\",\"invoice_date\":\"2025-11-21\",\"customer_id\":2,\"type\":\"invoice\",\"status\":\"unpaid\",\"total\":11210}', 'Administrator', 'Created new invoice INV-2025-002 for customer ID 2 with total ₹11210', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36', '2025-11-21 15:31:51'),
(17, NULL, 'Unknown User', 'CREATE', 'invoices', 2, NULL, '{\"invoice_number\":\"INV-2025-002\",\"invoice_date\":\"2025-11-21\",\"customer_id\":2,\"type\":\"invoice\",\"status\":\"unpaid\",\"total\":11210,\"sale_type\":\"Intra-State\"}', 'Administrator', 'Created new invoice INV-2025-002 for customer ID 2 with total ₹11210', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36', '2025-11-21 15:31:51'),
(18, NULL, 'Unknown', 'CREATE', 'invoices', 3, NULL, '{\"invoice_number\":\"INV-2025-003\",\"invoice_date\":\"2025-11-21\",\"customer_id\":2,\"type\":\"invoice\",\"status\":\"unpaid\",\"total\":1230.704836}', 'Administrator', 'Created new invoice INV-2025-003 for customer ID 2 with total ₹1230.704836', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36', '2025-11-21 17:08:36'),
(19, NULL, 'Unknown User', 'CREATE', 'invoices', 3, NULL, '{\"invoice_number\":\"INV-2025-003\",\"invoice_date\":\"2025-11-21\",\"customer_id\":2,\"type\":\"invoice\",\"status\":\"unpaid\",\"total\":1230.704836,\"sale_type\":\"Intra-State\"}', 'Administrator', 'Created new invoice INV-2025-003 for customer ID 2 with total ₹1230.704836', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36', '2025-11-21 17:08:37'),
(20, 1, 'Unknown', 'CREATE', 'invoices', 4, NULL, '{\"invoice_number\":\"INV-2025-004\",\"invoice_date\":\"2025-11-22\",\"customer_id\":2,\"type\":\"invoice\",\"status\":\"unpaid\",\"total\":28750}', 'Administrator', 'Created new invoice INV-2025-004 for customer ID 2 with total ₹28750', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36', '2025-11-22 13:15:05'),
(21, 1, 'Unknown User', 'CREATE', 'invoices', 4, NULL, '{\"invoice_number\":\"INV-2025-004\",\"invoice_date\":\"2025-11-22\",\"customer_id\":2,\"type\":\"invoice\",\"status\":\"unpaid\",\"total\":28750,\"sale_type\":\"Intra-State\"}', 'Administrator', 'Created new invoice INV-2025-004 for customer ID 2 with total ₹28750', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36', '2025-11-22 13:15:05'),
(22, 1, 'Unknown', 'UPDATE', 'invoices', 4, '{\"invoice_number\":\"INV-2025-004\",\"invoice_date\":\"2025-11-22\",\"customer_id\":2,\"total\":28750,\"status\":\"unpaid\"}', '{\"invoice_number\":\"INV-2025-004\",\"invoice_date\":\"2025-11-22\",\"customer_id\":2,\"total\":28750,\"status\":\"paid\",\"sale_type\":\"Intra-State\"}', 'Administrator', 'Updated invoice INV-2025-004 for customer ID 2', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36', '2025-11-22 13:18:48'),
(23, 1, 'Unknown User', 'UPDATE', 'invoices', 4, '{\"invoice_number\":\"INV-2025-004\",\"invoice_date\":\"2025-11-22\",\"customer_id\":2,\"total\":28750,\"status\":\"unpaid\",\"sale_type\":\"Intra-State\"}', '{\"invoice_number\":\"INV-2025-004\",\"invoice_date\":\"2025-11-22\",\"customer_id\":2,\"total\":28750,\"status\":\"paid\",\"sale_type\":\"Intra-State\"}', 'Administrator', 'Updated invoice INV-2025-004 for customer ID 2', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36', '2025-11-22 13:18:48'),
(24, 1, 'Unknown', 'UPDATE', 'invoices', 4, '{\"invoice_number\":\"INV-2025-004\",\"invoice_date\":\"2025-11-22\",\"customer_id\":2,\"total\":28750,\"status\":\"paid\"}', '{\"invoice_number\":\"INV-2025-004\",\"invoice_date\":\"2025-11-22\",\"customer_id\":2,\"total\":28750,\"status\":\"paid\",\"sale_type\":\"Intra-State\"}', 'Administrator', 'Updated invoice INV-2025-004 for customer ID 2', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36', '2025-11-22 13:18:52'),
(25, 1, 'Unknown User', 'UPDATE', 'invoices', 4, '{\"invoice_number\":\"INV-2025-004\",\"invoice_date\":\"2025-11-22\",\"customer_id\":2,\"total\":28750,\"status\":\"paid\",\"sale_type\":\"Intra-State\"}', '{\"invoice_number\":\"INV-2025-004\",\"invoice_date\":\"2025-11-22\",\"customer_id\":2,\"total\":28750,\"status\":\"paid\",\"sale_type\":\"Intra-State\"}', 'Administrator', 'Updated invoice INV-2025-004 for customer ID 2', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36', '2025-11-22 13:18:52'),
(26, 1, 'Unknown User', 'STATUS_CHANGE', 'invoices', 4, '{\"status\":\"paid\",\"approval_status\":\"pending\"}', '{\"status\":\"paid\",\"approval_status\":\"approved\"}', 'Administrator', 'Changed INV-2025-004 status from \"paid\" to \"paid\" and approval from \"pending\" to \"approved\"', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36', '2025-11-22 13:22:35'),
(27, 1, 'Unknown', 'CREATE', 'invoices', 5, NULL, '{\"invoice_number\":\"INV-2025-005\",\"invoice_date\":\"2025-11-22\",\"customer_id\":2,\"type\":\"invoice\",\"status\":\"unpaid\",\"total\":29500}', 'Administrator', 'Created new invoice INV-2025-005 for customer ID 2 with total ₹29500', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36', '2025-11-22 14:25:24'),
(28, 1, 'Unknown User', 'CREATE', 'invoices', 5, NULL, '{\"invoice_number\":\"INV-2025-005\",\"invoice_date\":\"2025-11-22\",\"customer_id\":2,\"type\":\"invoice\",\"status\":\"unpaid\",\"total\":29500,\"sale_type\":\"Intra-State\"}', 'Administrator', 'Created new invoice INV-2025-005 for customer ID 2 with total ₹29500', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36', '2025-11-22 14:25:24'),
(29, 1, 'Unknown', 'CREATE', 'invoices', 6, NULL, '{\"invoice_number\":\"INV-2025-006\",\"invoice_date\":\"2025-11-22\",\"customer_id\":2,\"type\":\"invoice\",\"status\":\"unpaid\",\"total\":13750}', 'Administrator', 'Created new invoice INV-2025-006 for customer ID 2 with total ₹13750', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36', '2025-11-22 14:31:30'),
(30, 1, 'Unknown User', 'CREATE', 'invoices', 6, NULL, '{\"invoice_number\":\"INV-2025-006\",\"invoice_date\":\"2025-11-22\",\"customer_id\":2,\"type\":\"invoice\",\"status\":\"unpaid\",\"total\":13750,\"sale_type\":\"Intra-State\"}', 'Administrator', 'Created new invoice INV-2025-006 for customer ID 2 with total ₹13750', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36', '2025-11-22 14:31:30'),
(31, 1, 'Unknown', 'UPDATE', 'invoices', 6, '{\"invoice_number\":\"INV-2025-006\",\"invoice_date\":\"2025-11-22\",\"customer_id\":2,\"total\":13750,\"status\":\"unpaid\"}', '{\"invoice_number\":\"INV-2025-006\",\"invoice_date\":\"2025-11-22\",\"customer_id\":2,\"total\":13750,\"status\":\"paid\",\"sale_type\":\"Intra-State\"}', 'Administrator', 'Updated invoice INV-2025-006 for customer ID 2', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36', '2025-11-22 14:32:14'),
(32, 1, 'Unknown User', 'UPDATE', 'invoices', 6, '{\"invoice_number\":\"INV-2025-006\",\"invoice_date\":\"2025-11-22\",\"customer_id\":2,\"total\":13750,\"status\":\"unpaid\",\"sale_type\":\"Intra-State\"}', '{\"invoice_number\":\"INV-2025-006\",\"invoice_date\":\"2025-11-22\",\"customer_id\":2,\"total\":13750,\"status\":\"paid\",\"sale_type\":\"Intra-State\"}', 'Administrator', 'Updated invoice INV-2025-006 for customer ID 2', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36', '2025-11-22 14:32:14'),
(33, 1, 'Unknown', 'UPDATE', 'invoices', 6, '{\"invoice_number\":\"INV-2025-006\",\"invoice_date\":\"2025-11-22\",\"customer_id\":2,\"total\":13750,\"status\":\"paid\"}', '{\"invoice_number\":\"INV-2025-006\",\"invoice_date\":\"2025-11-22\",\"customer_id\":2,\"total\":13750,\"status\":\"paid\",\"sale_type\":\"Intra-State\"}', 'Administrator', 'Updated invoice INV-2025-006 for customer ID 2', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36', '2025-11-22 14:32:17'),
(34, 1, 'Unknown User', 'UPDATE', 'invoices', 6, '{\"invoice_number\":\"INV-2025-006\",\"invoice_date\":\"2025-11-22\",\"customer_id\":2,\"total\":13750,\"status\":\"paid\",\"sale_type\":\"Intra-State\"}', '{\"invoice_number\":\"INV-2025-006\",\"invoice_date\":\"2025-11-22\",\"customer_id\":2,\"total\":13750,\"status\":\"paid\",\"sale_type\":\"Intra-State\"}', 'Administrator', 'Updated invoice INV-2025-006 for customer ID 2', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36', '2025-11-22 14:32:17'),
(35, 1, 'Unknown', 'UPDATE', 'invoices', 6, '{\"invoice_number\":\"INV-2025-006\",\"invoice_date\":\"2025-11-22\",\"customer_id\":2,\"total\":13750,\"status\":\"paid\"}', '{\"invoice_number\":\"INV-2025-006\",\"invoice_date\":\"2025-11-22\",\"customer_id\":2,\"total\":13750,\"status\":\"paid\",\"sale_type\":\"Intra-State\"}', 'Administrator', 'Updated invoice INV-2025-006 for customer ID 2', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36', '2025-11-22 14:32:21'),
(36, 1, 'Unknown User', 'UPDATE', 'invoices', 6, '{\"invoice_number\":\"INV-2025-006\",\"invoice_date\":\"2025-11-22\",\"customer_id\":2,\"total\":13750,\"status\":\"paid\",\"sale_type\":\"Intra-State\"}', '{\"invoice_number\":\"INV-2025-006\",\"invoice_date\":\"2025-11-22\",\"customer_id\":2,\"total\":13750,\"status\":\"paid\",\"sale_type\":\"Intra-State\"}', 'Administrator', 'Updated invoice INV-2025-006 for customer ID 2', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36', '2025-11-22 14:32:21'),
(37, 1, 'Unknown User', 'STATUS_CHANGE', 'invoices', 6, '{\"status\":\"paid\",\"approval_status\":\"pending\"}', '{\"status\":\"paid\",\"approval_status\":\"approved\"}', 'Administrator', 'Changed INV-2025-006 status from \"paid\" to \"paid\" and approval from \"pending\" to \"approved\"', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36', '2025-11-22 14:32:29'),
(38, 1, 'Akshara ', 'CREATE', 'invoices', 7, NULL, '{\"invoice_number\":\"INV-2025-007\",\"invoice_date\":\"2025-11-22\",\"customer_id\":2,\"type\":\"invoice\",\"status\":\"unpaid\",\"total\":39825}', 'manager', 'Created new invoice INV-2025-007 for customer ID 2 with total ₹39825', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36', '2025-11-22 15:51:46'),
(39, 1, 'Unknown User', 'CREATE', 'invoices', 7, NULL, '{\"invoice_number\":\"INV-2025-007\",\"invoice_date\":\"2025-11-22\",\"customer_id\":2,\"type\":\"invoice\",\"status\":\"unpaid\",\"total\":39825,\"sale_type\":\"Intra-State\"}', 'Administrator', 'Created new invoice INV-2025-007 for customer ID 2 with total ₹39825', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36', '2025-11-22 15:51:46'),
(40, 1, 'Unknown User', 'STATUS_CHANGE', 'invoices', 7, '{\"status\":\"unpaid\",\"approval_status\":\"pending\"}', '{\"status\":\"paid\",\"approval_status\":\"approved\"}', 'Administrator', 'Changed INV-2025-007 status from \"unpaid\" to \"paid\" and approval from \"pending\" to \"approved\"', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36', '2025-11-22 15:52:36'),
(41, 1, 'Unknown User', 'CREATE', 'staff_expenditures', 1, NULL, '{\"staff_id\":\"2\",\"type\":\"Salary\",\"amount\":\"30000\",\"payment_date\":\"2025-11-22\",\"status\":\"Paid\"}', 'Administrator', 'Created staff expenditure: Salary of ₹30000 for staff ID 2', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36', '2025-11-22 16:22:56'),
(42, 1, 'Unknown User', 'UPDATE', 'staff_expenditures', 1, '{\"id\":1,\"staff_id\":2,\"type\":\"Salary\",\"amount\":\"30000.00\",\"payment_date\":\"2025-11-21T18:30:00.000Z\",\"status\":\"Paid\",\"notes\":null,\"created_at\":\"2025-11-22T10:52:56.000Z\",\"updated_at\":\"2025-11-22T10:52:56.000Z\",\"staff_name\":\"Jhanavi \",\"staff_email\":\"jahanavi@gmail.com\",\"staff_mobile\":\"09293777799\",\"role_name\":\"staff\"}', '{\"staff_id\":2,\"type\":\"Salary\",\"amount\":\"35000.00\",\"payment_date\":\"2025-11-22\",\"status\":\"Paid\",\"notes\":\"\"}', 'Administrator', 'Updated staff expenditure ID 1', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36', '2025-11-22 16:23:10'),
(43, 1, 'Unknown User', 'CREATE', 'staff_expenditures', 2, NULL, '{\"staff_id\":\"2\",\"type\":\"Salary\",\"amount\":\"35000\",\"payment_date\":\"2025-11-22\",\"status\":\"Paid\"}', 'Administrator', 'Created staff expenditure: Salary of ₹35000 for staff ID 2', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36', '2025-11-22 16:25:06'),
(44, 1, 'Akshara ', 'CREATE', 'invoices', 8, NULL, '{\"invoice_number\":\"INV-2025-008\",\"invoice_date\":\"2025-11-22\",\"customer_id\":1,\"type\":\"invoice\",\"status\":\"unpaid\",\"total\":17405}', 'manager', 'Created new invoice INV-2025-008 for customer ID 1 with total ₹17405', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36', '2025-11-22 16:55:16'),
(45, 1, 'Akshara ', 'CREATE', 'invoices', 8, NULL, '{\"invoice_number\":\"INV-2025-008\",\"invoice_date\":\"2025-11-22\",\"customer_id\":1,\"type\":\"invoice\",\"status\":\"unpaid\",\"total\":17405,\"sale_type\":\"Intra-State\"}', 'manager', 'Created new invoice INV-2025-008 for customer ID 1 with total ₹17405', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36', '2025-11-22 16:55:16'),
(46, 1, 'Akshara ', 'CREATE', 'invoices', 9, NULL, '{\"invoice_number\":\"INV-2025-009\",\"invoice_date\":\"2025-11-25\",\"customer_id\":1,\"type\":\"invoice\",\"status\":\"unpaid\",\"total\":53100}', 'manager', 'Created new invoice INV-2025-009 for customer ID 1 with total ₹53100', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36', '2025-11-25 16:03:26'),
(47, 1, 'Akshara ', 'CREATE', 'invoices', 9, NULL, '{\"invoice_number\":\"INV-2025-009\",\"invoice_date\":\"2025-11-25\",\"customer_id\":1,\"type\":\"invoice\",\"status\":\"unpaid\",\"total\":53100,\"sale_type\":\"Intra-State\"}', 'manager', 'Created new invoice INV-2025-009 for customer ID 1 with total ₹53100', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36', '2025-11-25 16:03:26'),
(48, 1, 'Akshara ', 'STATUS_CHANGE', 'invoices', 9, '{\"status\":\"unpaid\",\"approval_status\":\"pending\"}', '{\"status\":\"paid\",\"approval_status\":\"approved\"}', 'manager', 'Changed INV-2025-009 status from \"unpaid\" to \"paid\" and approval from \"pending\" to \"approved\"', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36', '2025-11-25 16:04:02'),
(49, NULL, 'Unknown User', 'DELETE', 'invoices', 9, '{\"invoice_number\":\"INV-2025-009\",\"customer_id\":1,\"total\":53100}', NULL, 'Unknown', 'Deleted invoice INV-2025-009 for customer ID 1', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36', '2025-12-01 12:39:24'),
(50, NULL, 'Unknown User', 'DELETE', 'invoices', 8, '{\"invoice_number\":\"INV-2025-008\",\"customer_id\":1,\"total\":17405}', NULL, 'Unknown', 'Deleted invoice INV-2025-008 for customer ID 1', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36', '2025-12-01 12:39:26'),
(51, NULL, 'Unknown User', 'DELETE', 'invoices', 7, '{\"invoice_number\":\"INV-2025-007\",\"customer_id\":2,\"total\":39825}', NULL, 'Unknown', 'Deleted invoice INV-2025-007 for customer ID 2', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36', '2025-12-01 12:39:29'),
(52, NULL, 'Unknown User', 'DELETE', 'invoices', 1, '{\"invoice_number\":\"INV-2025-001\",\"customer_id\":2,\"total\":2242}', NULL, 'Unknown', 'Deleted invoice INV-2025-001 for customer ID 2', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36', '2025-12-01 12:39:34'),
(53, NULL, 'Unknown User', 'DELETE', 'invoices', 2, '{\"invoice_number\":\"INV-2025-002\",\"customer_id\":2,\"total\":11210}', NULL, 'Unknown', 'Deleted invoice INV-2025-002 for customer ID 2', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36', '2025-12-01 12:39:36'),
(54, NULL, 'Unknown User', 'DELETE', 'invoices', 3, '{\"invoice_number\":\"INV-2025-003\",\"customer_id\":2,\"total\":1230.704836}', NULL, 'Unknown', 'Deleted invoice INV-2025-003 for customer ID 2', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36', '2025-12-01 12:39:39'),
(55, NULL, 'Unknown User', 'DELETE', 'invoices', 6, '{\"invoice_number\":\"INV-2025-006\",\"customer_id\":2,\"total\":13750}', NULL, 'Unknown', 'Deleted invoice INV-2025-006 for customer ID 2', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36', '2025-12-01 12:39:42'),
(56, NULL, 'Unknown User', 'DELETE', 'invoices', 5, '{\"invoice_number\":\"INV-2025-005\",\"customer_id\":2,\"total\":29500}', NULL, 'Unknown', 'Deleted invoice INV-2025-005 for customer ID 2', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36', '2025-12-01 12:39:45'),
(57, NULL, 'Unknown User', 'DELETE', 'invoices', 4, '{\"invoice_number\":\"INV-2025-004\",\"customer_id\":2,\"total\":28750}', NULL, 'Unknown', 'Deleted invoice INV-2025-004 for customer ID 2', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36', '2025-12-01 12:39:48'),
(58, 1, 'Akshara ', 'CREATE', 'invoices', 10, NULL, '{\"invoice_number\":\"INV-2025-001\",\"invoice_date\":\"2025-12-01\",\"customer_id\":2,\"type\":\"invoice\",\"status\":\"unpaid\",\"total\":12272}', 'manager', 'Created new invoice INV-2025-001 for customer ID 2 with total ₹12272', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36', '2025-12-01 13:14:28'),
(59, 1, 'Akshara ', 'CREATE', 'invoices', 10, NULL, '{\"invoice_number\":\"INV-2025-001\",\"invoice_date\":\"2025-12-01\",\"customer_id\":2,\"type\":\"invoice\",\"status\":\"unpaid\",\"total\":12272,\"sale_type\":\"Intra-State\"}', 'manager', 'Created new invoice INV-2025-001 for customer ID 2 with total ₹12272', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36', '2025-12-01 13:14:28'),
(60, 1, 'Akshara ', 'UPDATE', 'invoices', 10, '{\"invoice_number\":\"INV-2025-001\",\"invoice_date\":\"2025-12-01\",\"customer_id\":2,\"total\":12272,\"status\":\"unpaid\"}', '{\"invoice_number\":\"INV-2025-001\",\"invoice_date\":\"2025-12-01\",\"customer_id\":2,\"total\":12272,\"status\":\"paid\",\"sale_type\":\"Intra-State\"}', 'manager', 'Updated invoice INV-2025-001 for customer ID 2', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36', '2025-12-01 13:14:35'),
(61, 1, 'Akshara ', 'UPDATE', 'invoices', 10, '{\"invoice_number\":\"INV-2025-001\",\"invoice_date\":\"2025-12-01\",\"customer_id\":2,\"total\":12272,\"status\":\"unpaid\",\"sale_type\":\"Intra-State\"}', '{\"invoice_number\":\"INV-2025-001\",\"invoice_date\":\"2025-12-01\",\"customer_id\":2,\"total\":12272,\"status\":\"paid\",\"sale_type\":\"Intra-State\"}', 'manager', 'Updated invoice INV-2025-001 for customer ID 2', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36', '2025-12-01 13:14:35'),
(62, 1, 'Akshara ', 'CREATE', 'invoices', 11, NULL, '{\"invoice_number\":\"INV-2025-002\",\"invoice_date\":\"2025-12-01\",\"customer_id\":2,\"type\":\"invoice\",\"status\":\"paid\",\"total\":6136}', 'manager', 'Created new invoice INV-2025-002 for customer ID 2 with total ₹6136', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36', '2025-12-01 13:44:30'),
(63, 1, 'Akshara ', 'CREATE', 'invoices', 11, NULL, '{\"invoice_number\":\"INV-2025-002\",\"invoice_date\":\"2025-12-01\",\"customer_id\":2,\"type\":\"invoice\",\"status\":\"paid\",\"total\":6136,\"sale_type\":\"Intra-State\"}', 'manager', 'Created new invoice INV-2025-002 for customer ID 2 with total ₹6136', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36', '2025-12-01 13:44:30'),
(64, NULL, 'Unknown User', 'DELETE', 'invoices', 11, '{\"invoice_number\":\"INV-2025-002\",\"customer_id\":2,\"total\":6136}', NULL, 'Unknown', 'Deleted invoice INV-2025-002 for customer ID 2', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36', '2025-12-01 14:34:38'),
(65, NULL, 'Unknown User', 'DELETE', 'invoices', 10, '{\"invoice_number\":\"INV-2025-001\",\"customer_id\":2,\"total\":12272}', NULL, 'Unknown', 'Deleted invoice INV-2025-001 for customer ID 2', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36', '2025-12-01 14:34:42'),
(66, 1, 'Akshara ', 'CREATE', 'invoices', 12, NULL, '{\"invoice_number\":\"INV-2025-001\",\"invoice_date\":\"2025-12-01\",\"customer_id\":1,\"type\":\"invoice\",\"status\":\"paid\",\"total\":18408}', 'manager', 'Created new invoice INV-2025-001 for customer ID 1 with total ₹18408', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36', '2025-12-01 14:35:33'),
(67, 1, 'Akshara ', 'CREATE', 'invoices', 12, NULL, '{\"invoice_number\":\"INV-2025-001\",\"invoice_date\":\"2025-12-01\",\"customer_id\":1,\"type\":\"invoice\",\"status\":\"paid\",\"total\":18408,\"sale_type\":\"Intra-State\"}', 'manager', 'Created new invoice INV-2025-001 for customer ID 1 with total ₹18408', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36', '2025-12-01 14:35:33');

-- --------------------------------------------------------

--
-- Table structure for table `works`
--

CREATE TABLE `works` (
  `id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `category` varchar(100) DEFAULT NULL,
  `created_at` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `works`
--

INSERT INTO `works` (`id`, `name`, `category`, `created_at`) VALUES
(1, 'manage_customers', 'customers', '2025-11-18 12:53:55'),
(2, 'manage_inventory', 'inventory', '2025-11-18 12:53:55'),
(3, 'manage_services', 'services', '2025-11-18 12:53:55'),
(4, 'manage_suppliers', 'suppliers', '2025-11-18 12:53:55'),
(5, 'create_invoice', 'invoices', '2025-11-18 12:53:55'),
(6, 'view_reports', 'reports', '2025-11-18 12:53:55'),
(7, 'manage_staff', 'staff', '2025-11-18 12:53:55'),
(8, 'manage_settings', 'settings', '2025-11-18 12:53:55');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `admin_users`
--
ALTER TABLE `admin_users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `username` (`username`);

--
-- Indexes for table `customers`
--
ALTER TABLE `customers`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `customer_addresses`
--
ALTER TABLE `customer_addresses`
  ADD PRIMARY KEY (`id`),
  ADD KEY `customer_id` (`customer_id`);

--
-- Indexes for table `inventory_items`
--
ALTER TABLE `inventory_items`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `invoices`
--
ALTER TABLE `invoices`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `products`
--
ALTER TABLE `products`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `quotes`
--
ALTER TABLE `quotes`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `roles`
--
ALTER TABLE `roles`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `name` (`name`);

--
-- Indexes for table `role_works`
--
ALTER TABLE `role_works`
  ADD PRIMARY KEY (`role_id`,`work_id`),
  ADD KEY `work_id` (`work_id`);

--
-- Indexes for table `services`
--
ALTER TABLE `services`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `settings`
--
ALTER TABLE `settings`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `staff`
--
ALTER TABLE `staff`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- Indexes for table `staff_expenditures`
--
ALTER TABLE `staff_expenditures`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_staff_id` (`staff_id`),
  ADD KEY `idx_payment_date` (`payment_date`),
  ADD KEY `idx_status` (`status`);

--
-- Indexes for table `stock_entries`
--
ALTER TABLE `stock_entries`
  ADD PRIMARY KEY (`id`),
  ADD KEY `product_id` (`product_id`),
  ADD KEY `supplier_id` (`supplier_id`);

--
-- Indexes for table `stock_outwards`
--
ALTER TABLE `stock_outwards`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_invoice_id` (`invoice_id`),
  ADD KEY `idx_product_id` (`product_id`),
  ADD KEY `idx_customer_id` (`customer_id`),
  ADD KEY `idx_date` (`date`);

--
-- Indexes for table `suppliers`
--
ALTER TABLE `suppliers`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `user_activity_log`
--
ALTER TABLE `user_activity_log`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_user_id` (`user_id`),
  ADD KEY `idx_action_type` (`action_type`),
  ADD KEY `idx_table_name` (`table_name`),
  ADD KEY `idx_created_at` (`created_at`);

--
-- Indexes for table `works`
--
ALTER TABLE `works`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `admin_users`
--
ALTER TABLE `admin_users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `customers`
--
ALTER TABLE `customers`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `customer_addresses`
--
ALTER TABLE `customer_addresses`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `inventory_items`
--
ALTER TABLE `inventory_items`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=20;

--
-- AUTO_INCREMENT for table `invoices`
--
ALTER TABLE `invoices`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT for table `products`
--
ALTER TABLE `products`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `quotes`
--
ALTER TABLE `quotes`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `roles`
--
ALTER TABLE `roles`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `services`
--
ALTER TABLE `services`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `settings`
--
ALTER TABLE `settings`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `staff`
--
ALTER TABLE `staff`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `staff_expenditures`
--
ALTER TABLE `staff_expenditures`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `stock_entries`
--
ALTER TABLE `stock_entries`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

--
-- AUTO_INCREMENT for table `stock_outwards`
--
ALTER TABLE `stock_outwards`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `suppliers`
--
ALTER TABLE `suppliers`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `user_activity_log`
--
ALTER TABLE `user_activity_log`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=68;

--
-- AUTO_INCREMENT for table `works`
--
ALTER TABLE `works`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `customer_addresses`
--
ALTER TABLE `customer_addresses`
  ADD CONSTRAINT `customer_addresses_ibfk_1` FOREIGN KEY (`customer_id`) REFERENCES `customers` (`id`);

--
-- Constraints for table `role_works`
--
ALTER TABLE `role_works`
  ADD CONSTRAINT `role_works_ibfk_1` FOREIGN KEY (`role_id`) REFERENCES `roles` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `role_works_ibfk_2` FOREIGN KEY (`work_id`) REFERENCES `works` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `staff_expenditures`
--
ALTER TABLE `staff_expenditures`
  ADD CONSTRAINT `staff_expenditures_ibfk_1` FOREIGN KEY (`staff_id`) REFERENCES `staff` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `stock_entries`
--
ALTER TABLE `stock_entries`
  ADD CONSTRAINT `stock_entries_ibfk_1` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`),
  ADD CONSTRAINT `stock_entries_ibfk_2` FOREIGN KEY (`supplier_id`) REFERENCES `suppliers` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
