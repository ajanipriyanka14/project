-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Sep 29, 2026 at 09:58 PM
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
-- Database: `cakeshop`
--

-- --------------------------------------------------------

--
-- Table structure for table `admin`
--

CREATE TABLE `admin` (
  `id` int(100) NOT NULL,
  `name` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `password` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `admin`
--

INSERT INTO `admin` (`id`, `name`, `email`, `password`) VALUES
(1, 'admin', 'admin@gmail.com', '12345');

-- --------------------------------------------------------

--
-- Table structure for table `cake`
--

CREATE TABLE `cake` (
  `id` int(100) NOT NULL,
  `cake_name` varchar(200) NOT NULL,
  `category` varchar(200) NOT NULL,
  `category_id` int(100) DEFAULT NULL,
  `flavor_id` int(11) DEFAULT NULL,
  `price` decimal(10,2) NOT NULL,
  `flavour` varchar(200) NOT NULL,
  `weight` varchar(200) NOT NULL,
  `image` varchar(200) NOT NULL,
  `description` text NOT NULL,
  `stock` int(11) NOT NULL DEFAULT 0,
  `status` varchar(50) NOT NULL DEFAULT 'Out of Stock'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `cake`
--

INSERT INTO `cake` (`id`, `cake_name`, `category`, `category_id`, `flavor_id`, `price`, `flavour`, `weight`, `image`, `description`, `stock`, `status`) VALUES
(1, 'chocklet', 'Chocolate Cakes', 13, NULL, 800.00, 'chocolate', '1 kg', 'choc.jpg', 'fresh chocolate birthday cake', 7, 'Available'),
(2, 'black forest cake', 'Birthday Cakes, Chocolate Cakes', 13, NULL, 650.00, 'black forest cake', '2 kg', 'black.jpg', 'soft black forest cake', 0, 'Out of Stock'),
(3, 'red velvet cake', 'Premium Cakes', 19, NULL, 900.00, 'red velvet', '1 kg', 'red.jpg', 'delicious red velvet cake', 13, 'Available'),
(4, 'butterscotch cake', 'Premium Cakes, Designer Cakes', 16, NULL, 450.00, 'butterscotch', '500 gm', 'butter.jpg', 'creamy butterscotch cake', 6, 'Available'),
(5, 'pineapple cake ', 'Anniversary Cakes', 12, NULL, 400.00, 'pineapple', '500 gm', 'pineapple.jpg', 'fresh eggless pineapple cake', 4, 'Available'),
(6, 'vanilla cake', 'Birthday Cakes', 11, NULL, 550.00, 'vanilla', '1 kg', 'vanilla.jpg', 'soft vanilla sponge cake ', 0, 'Out of Stock'),
(7, 'kitkat cake', 'Chocolate Cakes', 13, NULL, 900.00, 'kitkat', '2 kg', 'kitkat.jpg', 'chocolate cake with kitkat decoration', 55, 'Available'),
(8, 'strawberry cake', 'Birthday Cakes', 11, NULL, 700.00, 'strawberry ', '2 kg', 'strawberry .jpg', 'fresh strawberry  cream cake', 25, 'Available'),
(9, 'oreo cake', 'Chocolate Cakes', 13, NULL, 750.00, 'oreo', '1 kg', 'oreo.jpg', 'rich oreo cream cake', 52, 'Available'),
(10, 'Custom Photo Cake', 'Photo Cakes, Custom Photo', 14, NULL, 850.00, 'vanilla', '1 kg', 'photo5.jpg', 'Personalized photo cake with fresh cream.', 20, 'Available'),
(11, 'Cartoon Theme Cake', 'Photo Cakes, Theme Cakes, Cartoon Theme', 14, NULL, 950.00, 'chocolate', '1 kg', 'photo1.jpg', 'Fun cartoon theme cake specially designed for kids.', 15, 'Available'),
(12, 'Rose Designer Cake', 'Designer Cakes, Rose Design', 16, NULL, 1100.00, 'red velvet', '1 kg', 'designer.jpg', 'Beautiful rose designer cake for special occasions.', 12, 'Available'),
(13, 'Royal Wedding Cake', 'Wedding Cakes', 17, NULL, 1800.00, 'vanilla', '2 kg', 'wedding.jpg', 'Elegant multi-layer wedding cake with premium decoration.', 8, 'Available'),
(14, 'Kids Rainbow Cake', 'Theme Cakes', 15, NULL, 900.00, 'strawberry', '1 kg', 'rainbow.jpg', 'Colourful rainbow cake specially made for kids.', 18, 'Available'),
(15, 'Premium Truffle Cake', 'Chocolate Cakes, Premium Cakes, Truffle Cakes', 13, NULL, 1400.00, 'chocolate', '1 kg', 'tuffle.jpg', 'Rich premium chocolate truffle cake.', 10, 'Available'),
(16, 'Red Velvet Cream Cake', 'Premium Cakes, Anniversary Cakes', 12, NULL, 950.00, 'red velvet', '1 kg', 'redvelvet.jpg', 'Soft red velvet cake with creamy frosting.', 14, 'Available'),
(17, 'Fresh Mango Cake', 'Wedding Cakes', 17, NULL, 750.00, 'mango', '1 kg', 'mango.jpg', 'Fresh mango cream cake with delicious mango flavour.', 16, 'Available'),
(18, 'Fresh Fruit Cake', 'Anniversary Cakes', 12, NULL, 800.00, 'vanilla', '1 kg', 'fr.jpg', 'Fresh fruit cake topped with seasonal fruits.', 13, 'Available'),
(19, 'Chocolate Pinata Cake', 'Birthday Cakes, Chocolate Cakes', 13, NULL, 1000.00, 'chocolate', '1 kg', 'choco3.jpg', 'Chocolate pinata cake with a surprise inside.', 16, 'Available'),
(20, 'Half Kg Birthday Cake', 'Birthday Cakes, 1/2 Kg Cakes', 11, NULL, 450.00, 'vanilla', '500 gm', 'halfkg.jpg', 'Fresh and delicious half kg birthday cake.', 15, 'Available'),
(21, 'Two Kg Birthday Cake', 'Birthday Cakes, 2 Kg Cakes', 11, NULL, 1300.00, 'chocolate', '2 kg', 'twokg.jpg', 'Grand two kg birthday cake for special celebrations.', 13, 'Available'),
(22, 'Anniversary Special Cake', 'Anniversary Cakes, Heart Shape, Couple Cakes, Rose Cakes', 12, NULL, 1000.00, 'red velvet', '1 kg', 'anniversary.jpg', 'Beautiful anniversary cake for couples.', 20, 'Available'),
(23, 'Chocolate Duo Cake', 'Chocolate Cakes, Dark Chocolate, Milk Chocolate', 13, NULL, 850.00, 'chocolate', '1 kg', 'chocolateduo.jpg', 'Rich dark and creamy milk chocolate cake.', 17, 'Available'),
(24, 'Photo Special Cake', 'Photo Cakes, Single Photo, Collage Photo', 14, NULL, 950.00, 'vanilla', '1 kg', 'photo4.jpg', 'Personalized photo cake with single or collage photo.', 16, 'Available'),
(25, 'Princess Character Cake', 'Theme Cakes, Princess Theme, Character Theme', 15, NULL, 1050.00, 'strawberry', '1 kg', 'princess.jpg', 'Beautiful princess and character theme cake.', 13, 'Available'),
(26, 'Premium Floral Designer Cake', 'Designer Cakes, Floral Design, Premium Design', NULL, NULL, 1400.00, 'red velvet', '1 kg', 'custom.jpg', 'Elegant premium floral designer cake.', 11, 'Available'),
(27, 'Three Tier Wedding Cake', 'Wedding Cakes, 2 Tier, 3 Tier', NULL, NULL, 2800.00, 'vanilla', '3 kg', '3tier.jpg', 'Elegant multi-tier wedding cake.', 7, 'Available'),
(28, 'Premium Celebration Cake', 'Premium Cakes, Premium Red Velvet, Premium Fruit', NULL, NULL, 1200.00, 'red velvet', '1 kg', 'premiumcelebration.jpg', 'Premium celebration cake with rich cream and fresh decoration.', 6, 'Out of Stock'),
(79, 'Heart Shape Cake', 'Heart Shape', 23, 3, 1000.00, '', '1.5kg', 'heart.jpg', 'best cake for the anniversary', 16, 'Available'),
(80, 'Rose Cake', 'Rose Cakes', 25, 6, 1200.00, '', '1.5kg', 'rosecake.jpg', 'A beautiful and delicious cake decorated with elegant rose-shaped cream flowers. Made with soft, fresh sponge layers and rich cream, this cake is perfect for birthdays, anniversaries, and special celebrations. 🌹🎂', 10, 'Available');

-- --------------------------------------------------------

--
-- Table structure for table `carts`
--

CREATE TABLE `carts` (
  `id` int(100) NOT NULL,
  `customer_name` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `customer_id` int(11) DEFAULT NULL,
  `cake_name` varchar(100) NOT NULL,
  `cake_id` int(11) DEFAULT NULL,
  `quantity` int(11) NOT NULL,
  `price` decimal(10,2) NOT NULL,
  `total` decimal(10,2) NOT NULL,
  `otp` varchar(6) NOT NULL,
  `otp_status` varchar(20) NOT NULL,
  `cart_date` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `mobile` varchar(15) DEFAULT NULL,
  `address` text DEFAULT NULL,
  `payment_method` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `carts`
--

INSERT INTO `carts` (`id`, `customer_name`, `email`, `customer_id`, `cake_name`, `cake_id`, `quantity`, `price`, `total`, `otp`, `otp_status`, `cart_date`, `mobile`, `address`, `payment_method`) VALUES
(2, 'priyanka ajani', 'ajanipriyanka13@gmail.com', NULL, 'pineapple cake ', 5, 1, 400.00, 400.00, '156456', 'Verified', '2026-08-25 06:24:50', NULL, NULL, NULL),
(3, 'priyanka', 'ajanipriyanka13@gmail.com', 1, 'black forest cake', 2, 1, 650.00, 650.00, '', 'Verified', '2026-08-25 06:24:50', NULL, NULL, NULL),
(5, 'priyanka', 'ajanipriyanka13@gmail.com', 1, 'black forest cake', 2, 1, 650.00, 650.00, '', '', '2026-08-25 06:24:50', NULL, NULL, NULL),
(6, 'priyanka', 'ajanipriyanka13@gmail.com', 1, 'chocklet', 1, 3, 800.00, 2400.00, '', '', '2026-08-25 06:24:50', NULL, NULL, NULL),
(7, 'yash', 'yash@gmail.com', NULL, 'vanilla cake', 6, 2, 550.00, 1100.00, '', '', '2026-08-25 06:24:50', '9087654326', 'amreli', NULL),
(9, 'priyanka', 'ajanipriyanka13@gmail.com', 1, 'pineapple cake ', 5, 1, 400.00, 400.00, '', '', '2026-08-25 06:24:50', '8767564545', 'amreli', 'PhonePe'),
(18, '', '', NULL, 'kitkat cake', 7, 1, 900.00, 900.00, '', '', '2026-08-25 06:24:50', NULL, NULL, NULL),
(25, '', '', NULL, 'strawberry cake', 8, 1, 700.00, 700.00, '', '', '2026-08-25 06:24:50', NULL, NULL, NULL),
(27, 'priyanka', 'priyanka@gmail.com', 1, 'Premium Floral Designer Cake', 26, 3, 1400.00, 4200.00, '', '', '2026-09-14 02:53:28', NULL, NULL, NULL),
(28, 'priyanka', 'priyanka@gmail.com', 1, 'Premium Floral Designer Cake', 26, 1, 1400.00, 1400.00, '', '', '2026-09-14 02:53:23', NULL, NULL, NULL),
(29, 'priyanka', 'priyanka@gmail.com', 1, 'Heart Shape Cake', 79, 1, 1000.00, 1000.00, '', '', '2026-09-14 02:53:42', NULL, NULL, NULL),
(31, 'priyanka', 'priyanka@gmail.com', 1, 'Rose Cake', 80, 3, 1200.00, 3600.00, '', '', '2026-09-14 02:57:26', NULL, NULL, NULL),
(33, 'pinuu', 'pinuu@gmail.com', 5, 'Premium Celebration Cake', 28, 2, 1200.00, 2400.00, '', '', '2026-09-14 20:32:48', NULL, NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `category`
--

CREATE TABLE `category` (
  `id` int(100) NOT NULL,
  `category_name` varchar(100) NOT NULL,
  `parent_id` int(11) NOT NULL DEFAULT 0,
  `description` varchar(200) NOT NULL,
  `image` varchar(255) DEFAULT NULL,
  `status` varchar(100) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `category`
--

INSERT INTO `category` (`id`, `category_name`, `parent_id`, `description`, `image`, `status`, `created_at`) VALUES
(11, 'Birthday Cakes', 0, 'Delicious cakes perfect for birthday celebrations.', NULL, 'Active', '2026-09-04 17:51:41'),
(12, 'Anniversary Cakes', 0, 'Special cakes for memorable anniversary celebrations.', NULL, 'Active', '2026-09-04 17:51:41'),
(13, 'Chocolate Cakes', 0, 'Rich and delicious chocolate cakes for every occasion.', NULL, 'Active', '2026-09-04 17:51:41'),
(14, 'Photo Cakes', 0, 'Personalized cakes with your favourite photo design.', NULL, 'Active', '2026-09-04 17:51:41'),
(15, 'Theme Cakes', 0, 'Creative theme cakes for kids and special occasions.', NULL, 'Active', '2026-09-04 17:51:41'),
(16, 'Designer Cakes', 0, 'Beautiful premium designer cakes with unique designs.', NULL, 'Active', '2026-09-04 17:51:41'),
(17, 'Wedding Cakes', 0, 'Elegant and beautiful cakes for wedding celebrations.', NULL, 'Active', '2026-09-04 17:51:41'),
(19, 'Premium Cakes', 0, 'Luxury cakes made with premium ingredients.', NULL, 'Active', '2026-09-04 17:51:41'),
(22, '2 Kg Cakes', 11, 'Premium 2 Kg cake made with soft, fresh sponge layers and rich cream. Perfect for birthdays, anniversaries, weddings, and special celebrations. Available in delicious flavors with beautiful designs an', NULL, 'Active', '2026-09-09 02:23:30'),
(23, 'Heart Shape', 12, 'Elegant heart-shaped cake for special moments.', NULL, 'Active', '2026-09-09 02:30:06'),
(24, 'Couple Cakes', 12, 'Special cake for couples and romantic occasions.', NULL, 'Active', '2026-09-09 02:29:47'),
(25, 'Rose Cakes', 12, 'Beautiful cake decorated with cream roses.', NULL, 'Active', '2026-09-09 02:29:34'),
(26, 'Dark Chocolate', 13, 'Beautiful cake decorated with cream roses.', NULL, 'Active', '2026-09-09 02:29:14'),
(27, 'Truffle Cakes', 13, 'Soft chocolate cake with rich truffle cream.', NULL, 'Active', '2026-09-09 02:28:58'),
(28, 'Single Photo', 14, 'Personalized cake with one special photo.', NULL, 'Active', '2026-09-09 02:28:45'),
(29, 'Collage Photo', 14, 'Cake decorated with multiple memorable photos.', NULL, 'Active', '2026-09-09 02:28:28'),
(30, 'Custom Photo', 14, 'Personalized cake with your favorite photo.', NULL, 'Active', '2026-09-09 02:28:13'),
(31, 'Cartoon Theme', 15, 'Fun cartoon-themed cake for kids.', NULL, 'Active', '2026-09-09 02:28:00'),
(32, 'Princess Theme', 15, 'Fun cartoon-themed cake for kids.', NULL, 'Active', '2026-09-09 02:27:49'),
(33, 'Floral Design', 16, 'Elegant cake decorated with cream flowers.', NULL, 'Active', '2026-09-09 02:27:36'),
(34, 'Rose Design', 16, 'Cake decorated with beautiful cream roses.', NULL, 'Active', '2026-09-09 02:27:24'),
(35, 'Premium Design', 16, 'Elegant premium cake featuring a stylish and attractive design with rich cream decoration. Perfect for birthdays, anniversaries, weddings, and special celebrations. 🎂✨', NULL, 'Active', '2026-09-09 02:22:51'),
(36, '2 Tier', 17, 'Beautiful 2-tier cake for special occasions.', NULL, 'Active', '2026-09-09 02:27:05'),
(37, '3 Tier', 17, 'Elegant 3-tier cake with beautiful decoration, perfect for weddings, anniversaries and grand celebrations.', NULL, 'Active', '2026-09-09 02:26:43'),
(38, 'Premium Truffle', 19, 'Rich and creamy premium truffle cake made with soft chocolate sponge and delicious chocolate truffle cream.', NULL, 'Active', '2026-09-09 02:26:26'),
(39, 'Premium Red Velvet', 19, 'Rich and creamy premium truffle cake made with soft chocolate sponge and delicious chocolate truffle cream.', NULL, 'Active', '2026-09-09 02:26:13'),
(40, 'Premium Fruit', 19, 'Delicious premium fruit cake made with soft sponge, fresh fruits and rich cream. Perfect for birthdays and special celebrations.', NULL, 'Active', '2026-09-09 02:25:59'),
(41, '1/2 Kg Cakes', 11, 'Half kilogram birthday cakes', NULL, 'Active', '2026-09-06 03:39:51'),
(42, 'Milk Chocolate', 13, 'Delicious milk chocolate cakes', NULL, 'Active', '2026-09-06 03:39:51'),
(43, 'Character Theme', 15, 'Character theme cakes', NULL, 'Active', '2026-09-06 03:39:51');

-- --------------------------------------------------------

--
-- Table structure for table `customer`
--

CREATE TABLE `customer` (
  `id` int(11) NOT NULL,
  `customer_name` varchar(200) NOT NULL,
  `email` varchar(100) NOT NULL,
  `mobile` varchar(100) NOT NULL,
  `address` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `customer`
--

INSERT INTO `customer` (`id`, `customer_name`, `email`, `mobile`, `address`) VALUES
(1, 'priyanka', 'priyanka@gmail.com', '8767564545', 'amreli'),
(2, 'dharvi', 'dharvi2@gmail.com', '8907654432', 'surat gujrat'),
(3, 'twinsi', 'twinsi45@gmail.com', '9087654326', 'rajkot gujrat'),
(4, 'trusha', 'trusha23@gmail.com', '8765409873', 'ahemdabad gujrat'),
(5, 'pinuu', 'pinuu@gmail.com', '0987654321', '');

-- --------------------------------------------------------

--
-- Table structure for table `delivery`
--

CREATE TABLE `delivery` (
  `id` int(11) NOT NULL,
  `order_id` int(11) NOT NULL,
  `customer_name` varchar(100) NOT NULL,
  `mobile` varchar(15) NOT NULL,
  `address` text NOT NULL,
  `delivery_person` varchar(100) DEFAULT NULL,
  `staff_id` int(11) DEFAULT NULL,
  `delivery_status` varchar(50) NOT NULL DEFAULT 'Pending',
  `delivery_date` datetime DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `delivery`
--

INSERT INTO `delivery` (`id`, `order_id`, `customer_name`, `mobile`, `address`, `delivery_person`, `staff_id`, `delivery_status`, `delivery_date`, `created_at`) VALUES
(1, 19, 'miraa', '0987654321', 'lilyaa gujrat chora pase', 'priyanka', NULL, 'Delivered', '2026-08-16 21:16:26', '2026-08-17 02:13:56'),
(2, 20, 'krishna', '0987654321', 'amrpur varudi', 'priyanka', NULL, 'Pending', '2026-08-16 22:26:47', '2026-08-17 03:26:47'),
(3, 21, 'rutu', '8765409873', 'amreli', 'priyanka', NULL, 'Delivered', '2026-08-17 00:54:55', '2026-08-17 05:35:04'),
(4, 22, 'Ajani Priyanka 14', '8907654432', 'lilyaaa', 'priyanka', NULL, 'Out For Delivery', '2026-08-17 00:38:01', '2026-08-17 05:38:01'),
(5, 23, 'Ajani', '0987654321', 'surat', '', NULL, 'Pending', '2026-08-17 00:41:52', '2026-08-17 05:41:52'),
(6, 24, 'twinsi', '8769504324', 'chital', 'nisha', NULL, 'Delivered', '2026-08-17 00:54:24', '2026-08-17 05:42:59'),
(7, 25, 'riya', '0987654321', 'surat', 'priyanka', NULL, 'Delivered', '2026-08-17 01:39:19', '2026-08-17 06:38:14'),
(8, 26, 'priyanka', '', '', '', NULL, 'Pending', '2026-09-14 04:56:07', '2026-09-14 02:56:07'),
(9, 27, 'pinuu', '', '', '', NULL, 'Pending', '2026-09-14 18:08:30', '2026-09-14 16:08:30'),
(10, 28, 'pinuu', '', '', '', NULL, 'Pending', '2026-09-14 22:36:32', '2026-09-14 20:36:32'),
(11, 29, 'pinuu', '', '', '', NULL, 'Pending', '2026-09-16 02:54:39', '2026-09-16 00:54:39');

-- --------------------------------------------------------

--
-- Table structure for table `enquiry`
--

CREATE TABLE `enquiry` (
  `id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `mobile` varchar(15) NOT NULL,
  `subject` varchar(150) NOT NULL,
  `message` text NOT NULL,
  `status` varchar(20) NOT NULL DEFAULT 'Pending',
  `enquiry_date` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `enquiry`
--

INSERT INTO `enquiry` (`id`, `name`, `email`, `mobile`, `subject`, `message`, `status`, `enquiry_date`) VALUES
(1, 'priyanka', 'prisha@gmail.com', '8769504324', 'Birthday Cake Enquiry', 'I want to order a chocolate cake for a birthday celebration. Please provide the available sizes and prices.', 'Pending', '2026-08-16 18:52:30');

-- --------------------------------------------------------

--
-- Table structure for table `feedback`
--

CREATE TABLE `feedback` (
  `id` int(11) NOT NULL,
  `order_id` int(11) DEFAULT NULL,
  `customer_id` int(11) DEFAULT NULL,
  `customer_name` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `cake_name` varchar(100) DEFAULT NULL,
  `cake_id` int(11) DEFAULT NULL,
  `rating` int(1) NOT NULL,
  `message` text NOT NULL,
  `feedback_date` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `feedback`
--

INSERT INTO `feedback` (`id`, `order_id`, `customer_id`, `customer_name`, `email`, `cake_name`, `cake_id`, `rating`, `message`, `feedback_date`) VALUES
(1, NULL, NULL, 'priyanka ajani', 'ajanipriyanka13@gmail.com', NULL, NULL, 5, 'Cake bahut tasty tha aur delivery bhi time par hui.', '2026-08-16 21:21:16'),
(2, 24, 3, 'twinsi', 'twinsi45@gmail.com', 'pineapple cake ', 5, 5, 'Cake ખૂબ જ fresh અને delicious હતો 😍 Chocolate flavor બહુ જ સરસ હતો અને cake soft & creamy હતો. Delivery પણ time પર મળી. Overall ખૂબ જ સરસ experience. Definitely recommended! ❤️', '2026-08-16 15:58:36'),
(3, 25, NULL, 'riya', 'riya@gmail.com', 'oreo cake', 9, 5, 'best cake and happy moment thankyou so much❤️👌', '2026-08-16 16:41:04');

-- --------------------------------------------------------

--
-- Table structure for table `flavor`
--

CREATE TABLE `flavor` (
  `id` int(11) NOT NULL,
  `flavor_name` varchar(200) NOT NULL,
  `status` varchar(20) NOT NULL DEFAULT 'Active'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `flavor`
--

INSERT INTO `flavor` (`id`, `flavor_name`, `status`) VALUES
(1, 'chocolate', 'Active'),
(2, 'black forest cake', 'Active'),
(3, 'red velvet', 'Active'),
(4, 'butterscotch', 'Active'),
(5, 'pineapple', 'Active'),
(6, 'vanilla', 'Active'),
(7, 'kitkat', 'Active'),
(8, 'strawberry', 'Active'),
(9, 'oreo', 'Active');

-- --------------------------------------------------------

--
-- Table structure for table `offers`
--

CREATE TABLE `offers` (
  `id` int(11) NOT NULL,
  `cake_id` int(11) NOT NULL,
  `offer_title` varchar(100) NOT NULL,
  `description` text NOT NULL,
  `discount` int(3) NOT NULL,
  `start_date` date NOT NULL,
  `end_date` date NOT NULL,
  `status` varchar(20) NOT NULL DEFAULT 'Active'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `offers`
--

INSERT INTO `offers` (`id`, `cake_id`, `offer_title`, `description`, `discount`, `start_date`, `end_date`, `status`) VALUES
(3, 7, 'KitKat Cake Delight', '🍫 Enjoy our delicious KitKat Cake with a special discount! Perfectly layered with rich chocolate cream and KitKat chocolates. Treat yourself and your loved ones to this sweet delight at a special price.', 5, '2026-08-16', '2026-09-05', 'Active'),
(4, 9, 'Oreo Cake Festive Offer', 'Enjoy our delicious Oreo Cake with a special discount! 🍪🎂 Rich chocolate cake layered with creamy Oreo filling and crunchy Oreo cookies. Perfect for birthdays and every special celebration. Order now and enjoy this sweet delight!”', 30, '2026-08-28', '2026-09-08', 'Active'),
(5, 5, 'Pineapple Cake Fresh Delight 🍍🎂', '“Enjoy our delicious Pineapple Cake made with soft vanilla sponge, creamy pineapple filling and juicy pineapple pieces. A perfect combination of sweetness and freshness for every celebration. Order now and enjoy this delightful cake!”', 50, '2026-08-16', '2026-09-10', 'Active');

-- --------------------------------------------------------

--
-- Table structure for table `orders`
--

CREATE TABLE `orders` (
  `id` int(11) NOT NULL,
  `customer_name` varchar(100) NOT NULL,
  `customer_id` int(11) DEFAULT NULL,
  `cake_name` varchar(100) NOT NULL,
  `cake_id` int(11) DEFAULT NULL,
  `quantity` int(11) NOT NULL,
  `amount` decimal(10,2) NOT NULL,
  `payment_method` varchar(50) DEFAULT NULL,
  `status` varchar(100) NOT NULL DEFAULT 'Pending',
  `order_date` date DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `orders`
--

INSERT INTO `orders` (`id`, `customer_name`, `customer_id`, `cake_name`, `cake_id`, `quantity`, `amount`, `payment_method`, `status`, `order_date`) VALUES
(6, 'prisha', NULL, 'vanilla cake', 6, 3, 1650.00, NULL, 'Pending', '2026-08-04'),
(8, 'twinsi', 3, 'black forest cake', 2, 1, 650.00, NULL, 'Pending', '2026-08-13'),
(11, 'priyanka', 1, 'pineapple cake ', 5, 1, 400.00, 'PhonePe', 'Pending', NULL),
(12, 'niva', NULL, 'butterscotch cake', 4, 1, 450.00, NULL, 'Pending', '2026-08-16'),
(13, 'dharvi', 2, 'pineapple cake ', 5, 1, 400.00, NULL, 'Pending', '2026-08-16'),
(14, 'krishna', NULL, 'pineapple cake ', 5, 1, 400.00, NULL, 'Pending', '2026-08-16'),
(15, 'nisha', NULL, 'strawberry cake', 8, 1, 700.00, NULL, 'Pending', '2026-08-16'),
(16, 'gudi', NULL, 'pineapple cake ', 5, 1, 400.00, NULL, 'Pending', '2026-08-16'),
(17, 'drasti', NULL, 'butterscotch cake', 4, 1, 450.00, NULL, 'Pending', '2026-08-16'),
(18, 'pratik', NULL, 'strawberry cake', 8, 1, 700.00, NULL, 'Pending', '2026-08-16'),
(19, 'miraa', NULL, 'strawberry cake', 8, 1, 700.00, NULL, 'Pending', '2026-08-16'),
(20, 'krishna', NULL, 'pineapple cake ', 5, 1, 400.00, NULL, 'Pending', '2026-08-16'),
(21, 'rutu', NULL, 'butterscotch cake', 4, 1, 450.00, NULL, 'Pending', '2026-08-17'),
(22, 'Ajani Priyanka 14', NULL, 'butterscotch cake', 4, 1, 450.00, NULL, 'Pending', '2026-08-17'),
(23, 'Ajani', NULL, 'chocklet', 1, 1, 800.00, NULL, 'Pending', '2026-08-17'),
(24, 'twinsi', 3, 'pineapple cake ', 5, 1, 400.00, NULL, 'Pending', '2026-08-17'),
(25, 'riya', NULL, 'oreo cake', 9, 1, 750.00, NULL, 'Pending', '2026-08-17'),
(26, 'priyanka', 1, 'Premium Celebration Cake', 28, 1, 1200.00, 'UPI Payment', 'Pending', '2026-09-14'),
(27, 'pinuu', 5, 'Anniversary Special Cake', 22, 1, 1000.00, 'Cash on Delivery', 'Pending', '2026-09-14'),
(28, 'pinuu', 5, 'Premium Celebration Cake', 28, 6, 7200.00, 'Cash on Delivery', 'Pending', '2026-09-14'),
(29, 'pinuu', 5, 'Premium Floral Designer Cake', 26, 1, 1400.00, 'Cash on Delivery', 'Pending', '2026-09-16');

-- --------------------------------------------------------

--
-- Table structure for table `payment`
--

CREATE TABLE `payment` (
  `id` int(11) NOT NULL,
  `order_id` int(11) NOT NULL,
  `order_ref_id` int(11) DEFAULT NULL,
  `customer_name` varchar(200) NOT NULL,
  `payment_method` varchar(200) NOT NULL,
  `amount` decimal(10,2) NOT NULL,
  `payment_status` varchar(200) NOT NULL,
  `payment_date` date NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `payment`
--

INSERT INTO `payment` (`id`, `order_id`, `order_ref_id`, `customer_name`, `payment_method`, `amount`, `payment_status`, `payment_date`) VALUES
(2, 3, NULL, 'priyanka', 'COD', 300000.00, 'Pending', '2026-07-08'),
(3, 5, NULL, 'pinu', 'UPI', 50000.00, 'Failed', '2026-07-07'),
(4, 1, NULL, 'rutu', 'Card', 80000.00, 'Paid', '2026-07-29'),
(5, 1, NULL, 'yash', 'Cash On Delivery', 3600.00, 'Pending', '2026-08-13'),
(6, 4, NULL, 'twinsi', 'PhonePe', 650.00, 'Paid', '2026-08-13'),
(7, 8, 8, 'priyanka', 'Debit / Credit Card', 450.00, 'Paid', '2026-08-16'),
(8, 26, 26, 'priyanka', 'UPI Payment', 1200.00, 'Paid', '2026-09-13'),
(9, 27, 27, 'pinuu', 'Cash on Delivery', 1000.00, 'Pending', '2026-09-14'),
(10, 28, 28, 'pinuu', 'Cash on Delivery', 7200.00, 'Pending', '2026-09-14'),
(11, 29, 29, 'pinuu', 'Cash on Delivery', 1400.00, 'Pending', '2026-09-15');

-- --------------------------------------------------------

--
-- Table structure for table `reg`
--

CREATE TABLE `reg` (
  `reg_id` int(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `name` varchar(100) NOT NULL,
  `password` varchar(255) NOT NULL,
  `Mobile` varchar(15) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `reg`
--

INSERT INTO `reg` (`reg_id`, `email`, `name`, `password`, `Mobile`) VALUES
(16, 'riyan@gmail.com', '', '2345', '8907654432'),
(17, 'pratik@gmail.com', 'pratik', '2345', '0987654321'),
(18, 'bhumi@gmail.com', 'bhumi', 'bbb', '9087654326'),
(19, 'priyanka@gmail.com', 'priyanka', '2714', '0987654321'),
(20, 'ajanipriyanka13@gmail.com', 'priyanka', '2714', '0987654321'),
(21, 'ajanipriyanka13@gmail.com', 'Ajani Priyanka 14', '12345', '0987654321'),
(22, 'ajanipriyanka13@gmail.com', 'Ajani Priyanka 14', '12345', '0987654321'),
(23, 'ajanipriyanka13@gmail.com', 'Ajani Priyanka 14', '12345', '0987654321'),
(24, 'ajanipriyanka13@gmail.com', 'Ajani Priyanka 14', '1234', '0987654321');

-- --------------------------------------------------------

--
-- Table structure for table `staff`
--

CREATE TABLE `staff` (
  `id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `mobile` varchar(15) NOT NULL,
  `position` varchar(50) NOT NULL,
  `salary` decimal(10,2) NOT NULL,
  `status` varchar(20) NOT NULL DEFAULT 'Active'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `staff`
--

INSERT INTO `staff` (`id`, `name`, `email`, `mobile`, `position`, `salary`, `status`) VALUES
(1, 'yag', 'yag@gmail.com', '8767564545', 'Manager', 10000.00, 'Active'),
(2, 'yug', 'yug@gamil.com', '8767564545', 'Cashier', 9000.00, 'Active');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `admin`
--
ALTER TABLE `admin`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `cake`
--
ALTER TABLE `cake`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_cake_category_id` (`category_id`),
  ADD KEY `idx_cake_flavor_id` (`flavor_id`);

--
-- Indexes for table `carts`
--
ALTER TABLE `carts`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_carts_cake_id` (`cake_id`),
  ADD KEY `idx_carts_customer_id` (`customer_id`);

--
-- Indexes for table `category`
--
ALTER TABLE `category`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `customer`
--
ALTER TABLE `customer`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `delivery`
--
ALTER TABLE `delivery`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_delivery_order_id` (`order_id`),
  ADD KEY `idx_delivery_staff_id` (`staff_id`);

--
-- Indexes for table `enquiry`
--
ALTER TABLE `enquiry`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `feedback`
--
ALTER TABLE `feedback`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_feedback_order_id` (`order_id`),
  ADD KEY `idx_feedback_customer_id` (`customer_id`),
  ADD KEY `idx_feedback_cake_id` (`cake_id`);

--
-- Indexes for table `flavor`
--
ALTER TABLE `flavor`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_flavor_name` (`flavor_name`);

--
-- Indexes for table `offers`
--
ALTER TABLE `offers`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_offers_cake_id` (`cake_id`);

--
-- Indexes for table `orders`
--
ALTER TABLE `orders`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_orders_cake_id` (`cake_id`),
  ADD KEY `idx_orders_customer_id` (`customer_id`);

--
-- Indexes for table `payment`
--
ALTER TABLE `payment`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_payment_order_ref_id` (`order_ref_id`);

--
-- Indexes for table `reg`
--
ALTER TABLE `reg`
  ADD PRIMARY KEY (`reg_id`);

--
-- Indexes for table `staff`
--
ALTER TABLE `staff`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `admin`
--
ALTER TABLE `admin`
  MODIFY `id` int(100) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `cake`
--
ALTER TABLE `cake`
  MODIFY `id` int(100) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=81;

--
-- AUTO_INCREMENT for table `carts`
--
ALTER TABLE `carts`
  MODIFY `id` int(100) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=37;

--
-- AUTO_INCREMENT for table `category`
--
ALTER TABLE `category`
  MODIFY `id` int(100) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=45;

--
-- AUTO_INCREMENT for table `customer`
--
ALTER TABLE `customer`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `delivery`
--
ALTER TABLE `delivery`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT for table `enquiry`
--
ALTER TABLE `enquiry`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `feedback`
--
ALTER TABLE `feedback`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `flavor`
--
ALTER TABLE `flavor`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT for table `offers`
--
ALTER TABLE `offers`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `orders`
--
ALTER TABLE `orders`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=30;

--
-- AUTO_INCREMENT for table `payment`
--
ALTER TABLE `payment`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT for table `reg`
--
ALTER TABLE `reg`
  MODIFY `reg_id` int(100) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=25;

--
-- AUTO_INCREMENT for table `staff`
--
ALTER TABLE `staff`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `cake`
--
ALTER TABLE `cake`
  ADD CONSTRAINT `fk_cake_category` FOREIGN KEY (`category_id`) REFERENCES `category` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_cake_flavor` FOREIGN KEY (`flavor_id`) REFERENCES `flavor` (`id`) ON DELETE SET NULL ON UPDATE CASCADE;

--
-- Constraints for table `carts`
--
ALTER TABLE `carts`
  ADD CONSTRAINT `fk_carts_cake` FOREIGN KEY (`cake_id`) REFERENCES `cake` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_carts_customer` FOREIGN KEY (`customer_id`) REFERENCES `customer` (`id`) ON DELETE SET NULL ON UPDATE CASCADE;

--
-- Constraints for table `delivery`
--
ALTER TABLE `delivery`
  ADD CONSTRAINT `fk_delivery_order` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`) ON DELETE NO ACTION ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_delivery_staff` FOREIGN KEY (`staff_id`) REFERENCES `staff` (`id`) ON DELETE SET NULL ON UPDATE CASCADE;

--
-- Constraints for table `feedback`
--
ALTER TABLE `feedback`
  ADD CONSTRAINT `fk_feedback_cake` FOREIGN KEY (`cake_id`) REFERENCES `cake` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_feedback_customer` FOREIGN KEY (`customer_id`) REFERENCES `customer` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_feedback_order` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`) ON DELETE SET NULL ON UPDATE CASCADE;

--
-- Constraints for table `offers`
--
ALTER TABLE `offers`
  ADD CONSTRAINT `fk_offers_cake` FOREIGN KEY (`cake_id`) REFERENCES `cake` (`id`) ON DELETE NO ACTION ON UPDATE CASCADE;

--
-- Constraints for table `orders`
--
ALTER TABLE `orders`
  ADD CONSTRAINT `fk_orders_cake` FOREIGN KEY (`cake_id`) REFERENCES `cake` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_orders_customer` FOREIGN KEY (`customer_id`) REFERENCES `customer` (`id`) ON DELETE SET NULL ON UPDATE CASCADE;

--
-- Constraints for table `payment`
--
ALTER TABLE `payment`
  ADD CONSTRAINT `fk_payment_order_ref` FOREIGN KEY (`order_ref_id`) REFERENCES `orders` (`id`) ON DELETE SET NULL ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
