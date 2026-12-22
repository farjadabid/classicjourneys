-- phpMyAdmin SQL Dump
-- version 5.2.0
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Generation Time: Sep 14, 2023 at 06:18 PM
-- Server version: 5.7.33
-- PHP Version: 8.1.5

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `could_u_tell`
--

-- --------------------------------------------------------

--
-- Table structure for table `fb_add_spot`
--

CREATE TABLE `fb_add_spot` (
  `add_spot_id` int(10) UNSIGNED NOT NULL,
  `add_spot_name` varchar(255) DEFAULT NULL,
  `add_spot_description` varchar(255) DEFAULT NULL,
  `add_spot_adds_limit` varchar(255) DEFAULT NULL,
  `add_spot_day_limit` varchar(255) DEFAULT NULL,
  `add_spot_price_stripe_id` varchar(255) DEFAULT NULL,
  `add_spot_amount` float DEFAULT NULL,
  `add_spot_created` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `add_spot_slug` varchar(100) DEFAULT NULL,
  `add_spot_status` tinyint(1) DEFAULT '1'
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Dumping data for table `fb_add_spot`
--

INSERT INTO `fb_add_spot` (`add_spot_id`, `add_spot_name`, `add_spot_description`, `add_spot_adds_limit`, `add_spot_day_limit`, `add_spot_price_stripe_id`, `add_spot_amount`, `add_spot_created`, `add_spot_slug`, `add_spot_status`) VALUES
(5, 'Package 1', 'You can upload up to 2 Adds which will be available at our website for 3 days', '2', '3', NULL, 29.99, '2023-09-13 22:07:33', 'package-1', 1),
(6, 'Package 2', 'You can upload up to 5 Adds which will be available at our website for 5 days', '5', '5', NULL, 59, '2023-09-13 22:34:59', 'package-2', 1),
(7, 'Package 3', 'You can upload up to 7 Adds which will be available at our website for 7 days', '7', '7', NULL, 99.99, '2023-09-13 23:01:38', 'package-3', 1);

-- --------------------------------------------------------

--
-- Table structure for table `fb_admin_event`
--

CREATE TABLE `fb_admin_event` (
  `admin_event_id` int(11) NOT NULL,
  `admin_event_name` varchar(255) DEFAULT NULL,
  `admin_event_category` varchar(40) DEFAULT NULL,
  `admin_event_created` date DEFAULT NULL,
  `admin_event_status` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- --------------------------------------------------------

--
-- Table structure for table `fb_banner`
--

CREATE TABLE `fb_banner` (
  `banner_id` int(11) NOT NULL,
  `banner_title` varchar(255) DEFAULT NULL,
  `banner_heading` varchar(255) NOT NULL,
  `banner_sub_heading` varchar(255) DEFAULT NULL,
  `banner_description` mediumtext,
  `banner_image` varchar(255) NOT NULL,
  `banner_video` varchar(255) DEFAULT NULL,
  `banner_image_thumb` varchar(255) NOT NULL,
  `banner_image_path` tinytext NOT NULL,
  `banner_page` varchar(255) DEFAULT NULL,
  `banner_url` mediumtext NOT NULL,
  `banner_position` int(10) NOT NULL DEFAULT '0',
  `banner_button_1` varchar(255) DEFAULT NULL,
  `banner_button_1_link` varchar(255) DEFAULT NULL,
  `banner_button_2` varchar(255) DEFAULT NULL,
  `banner_button_2_link` varchar(255) DEFAULT NULL,
  `banner_status` int(1) NOT NULL,
  `banner_createdon` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `banner_logo` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `fb_banner`
--

INSERT INTO `fb_banner` (`banner_id`, `banner_title`, `banner_heading`, `banner_sub_heading`, `banner_description`, `banner_image`, `banner_video`, `banner_image_thumb`, `banner_image_path`, `banner_page`, `banner_url`, `banner_position`, `banner_button_1`, `banner_button_1_link`, `banner_button_2`, `banner_button_2_link`, `banner_status`, `banner_createdon`, `banner_logo`) VALUES
(1, 'Home Banner', 'Could You Tell', NULL, '&lt;p&gt;It&amp;#39;s common to believe that no one else could possibly be going through what we are experiencing. It&amp;#39;s easy to isolate ourselves when we feel helpless.&lt;/p&gt;', 'banner169420798185.jpg', 'file_example_4_1280_10169421530326.mp4', '', 'assets/uploads/banner/', NULL, '', 0, NULL, NULL, NULL, NULL, 1, '2023-09-09 02:15:59', ''),
(2, 'About Us Banner', 'About Us', NULL, '&lt;p&gt;It&amp;#39;s common to believe that no one else could possibly be going through what we are experiencing. It&amp;#39;s easy to isolate ourselves when we feel helpless.&lt;/p&gt;', 'banner169420807871.jpg', NULL, '', 'assets/uploads/banner/', NULL, '', 0, NULL, NULL, NULL, NULL, 1, '2023-09-09 02:20:33', ''),
(3, 'Virtual Event Banner', 'Virtual Event', 'Virtual Event', '&lt;p&gt;Duis aute irure dolor in reprehenderit in voluptate velit esse cillum dolore eu fugiat nulla pariatur cepteur sint occaecat cupidatat non proid.Duis aute irure dolor in reprehenderit in voluptate velit esse cillum dolore eu fugiat nulla pariatur cepteur sint occaecat cupidatat non proid.&lt;/p&gt;', 'banner169420818670.jpg', NULL, '', 'assets/uploads/banner/', NULL, '', 0, NULL, NULL, NULL, NULL, 1, '2023-09-09 02:22:34', ''),
(4, 'Faq banner', 'Faqs', 'Faqs', '&lt;p&gt;Duis aute irure dolor in reprehenderit in voluptate velit esse cillum dolore eu fugiat nulla pariatur cepteur sint occaecat cupidatat non proid.Duis aute irure dolor in reprehenderit in voluptate velit esse cillum dolore eu fugiat nulla pariatur cepteur sint occaecat cupidatat non proid.&lt;/p&gt;', 'banner169420824318.jpg', NULL, '', 'assets/uploads/banner/', NULL, '', 0, NULL, NULL, NULL, NULL, 1, '2023-09-09 02:23:41', ''),
(5, 'Contact Us Banner', 'Contact Us', 'Contact Us', '&lt;p&gt;Duis aute irure dolor in reprehenderit in voluptate velit esse cillum dolore eu fugiat nulla pariatur cepteur sint occaecat cupidatat non proid.Duis aute irure dolor in reprehenderit in voluptate velit esse cillum dolore eu fugiat nulla pariatur cepteur sint occaecat cupidatat non proid.&lt;/p&gt;', 'banner169420829127.jpg', NULL, '', 'assets/uploads/banner/', NULL, '', 0, NULL, NULL, NULL, NULL, 1, '2023-09-09 02:24:21', ''),
(6, 'Stories Banner', 'Stories', NULL, '&lt;p&gt;Duis aute irure dolor in reprehenderit in voluptate velit esse cillum dolore eu fugiat nulla pariatur cepteur sint occaecat cupidatat non proid.Duis aute irure dolor in reprehenderit in voluptate velit esse cillum dolore eu fugiat nulla pariatur cepteur sint occaecat cupidatat non proid.&lt;/p&gt;', 'banner169420977241.jpg', NULL, 'banner169420977241.jpg', 'assets/uploads/banner/', NULL, '', 0, NULL, NULL, NULL, NULL, 1, '2023-09-09 02:49:33', ''),
(7, 'Privacy &amp; Policies', 'Policies', NULL, '&lt;p&gt;Duaais aute irure dolor in reprehenderit in voluptate velit esse cillum dolore eu fugiat nulla pariatur cepteur sint occaecat cupidatat non proid.&lt;/p&gt;', 'banner169421598243.jpg', NULL, 'banner169421598243.jpg', 'assets/uploads/banner/', NULL, '', 0, NULL, NULL, NULL, NULL, 1, '2023-09-09 04:33:03', '');

-- --------------------------------------------------------

--
-- Table structure for table `fb_ci_sessions`
--

CREATE TABLE `fb_ci_sessions` (
  `id` varchar(128) NOT NULL,
  `ip_address` varchar(45) NOT NULL,
  `timestamp` int(10) UNSIGNED NOT NULL DEFAULT '0',
  `data` blob NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `fb_ci_sessions`
--

INSERT INTO `fb_ci_sessions` (`id`, `ip_address`, `timestamp`, `data`) VALUES
('2vg85vasncle63gh8bdciafv6862oekf', '::1', 1694710939, 0x5f5f63695f6c6173745f726567656e65726174657c693a313639343731303933393b75736572646174617c613a31373a7b733a393a227369676e75705f6964223b733a323a223132223b733a31313a227369676e75705f74797065223b733a313a2232223b733a31363a227369676e75705f66697273746e616d65223b733a353a22436c61726b223b733a31353a227369676e75705f6c6173746e616d65223b733a343a224b656e74223b733a31343a227369676e75705f636f6d70616e79223b4e3b733a31323a227369676e75705f656d61696c223b733a31353a22636c61726b4061646d696e2e636f6d223b733a31353a227369676e75705f757365726e616d65223b4e3b733a31343a227369676e75705f61646472657373223b4e3b733a31303a227369676e75705f7a6970223b4e3b733a31313a227369676e75705f63697479223b733a303a22223b733a31323a227369676e75705f7374617465223b733a303a22223b733a31343a227369676e75705f636f756e747279223b4e3b733a31343a227369676e75705f636f6e74616374223b4e3b733a31323a227369676e75705f696d616765223b733a34313a226173736574732f75706c6f6164732f7369676e75702f3130393939333634353664616d5f342e6a7067223b733a31363a227369676e75705f637265617465646f6e223b733a31393a22323032332d30382d31352030313a34373a3539223b733a31313a227369676e75705f75736572223b733a31323a2247656e6572616c2055736572223b733a31343a22557365725f6c6f676765645f696e223b693a313b7d6c6f676765645f696e7c613a31313a7b733a323a226964223b733a313a2231223b733a383a22757365726e616d65223b733a353a2261646d696e223b733a31303a2266697273745f6e616d65223b733a343a224d696b65223b733a393a226c6173745f6e616d65223b733a353a224a61736f6e223b733a31303a226e616d65707265666978223b4e3b733a353a22656d61696c223b733a32303a2261646d696e40636f756c647574656c6c2e636f6d223b733a373a22636f756e747279223b733a313a2230223b733a333a22646f62223b4e3b733a31303a22757365725f7469746c65223b733a31313a22436f6e6e6f697373657572223b733a31333a2270726f66696c655f696d616765223b733a303a22223b733a383a2269735f61646d696e223b733a313a2231223b7d),
('7re5871qt6rldsh7h0bs2jge5981rsh4', '::1', 1694711515, 0x5f5f63695f6c6173745f726567656e65726174657c693a313639343731313531353b75736572646174617c613a31373a7b733a393a227369676e75705f6964223b733a323a223132223b733a31313a227369676e75705f74797065223b733a313a2232223b733a31363a227369676e75705f66697273746e616d65223b733a353a22436c61726b223b733a31353a227369676e75705f6c6173746e616d65223b733a343a224b656e74223b733a31343a227369676e75705f636f6d70616e79223b4e3b733a31323a227369676e75705f656d61696c223b733a31353a22636c61726b4061646d696e2e636f6d223b733a31353a227369676e75705f757365726e616d65223b4e3b733a31343a227369676e75705f61646472657373223b4e3b733a31303a227369676e75705f7a6970223b4e3b733a31313a227369676e75705f63697479223b733a303a22223b733a31323a227369676e75705f7374617465223b733a303a22223b733a31343a227369676e75705f636f756e747279223b4e3b733a31343a227369676e75705f636f6e74616374223b4e3b733a31323a227369676e75705f696d616765223b733a34313a226173736574732f75706c6f6164732f7369676e75702f3130393939333634353664616d5f342e6a7067223b733a31363a227369676e75705f637265617465646f6e223b733a31393a22323032332d30382d31352030313a34373a3539223b733a31313a227369676e75705f75736572223b733a31323a2247656e6572616c2055736572223b733a31343a22557365725f6c6f676765645f696e223b693a313b7d6c6f676765645f696e7c613a31313a7b733a323a226964223b733a313a2231223b733a383a22757365726e616d65223b733a353a2261646d696e223b733a31303a2266697273745f6e616d65223b733a343a224d696b65223b733a393a226c6173745f6e616d65223b733a353a224a61736f6e223b733a31303a226e616d65707265666978223b4e3b733a353a22656d61696c223b733a32303a2261646d696e40636f756c647574656c6c2e636f6d223b733a373a22636f756e747279223b733a313a2230223b733a333a22646f62223b4e3b733a31303a22757365725f7469746c65223b733a31313a22436f6e6e6f697373657572223b733a31333a2270726f66696c655f696d616765223b733a303a22223b733a383a2269735f61646d696e223b733a313a2231223b7d),
('849v7dfupfmoabmhrk2rlsc8ngrq6o7a', '::1', 1694713523, 0x5f5f63695f6c6173745f726567656e65726174657c693a313639343731333532333b75736572646174617c613a31373a7b733a393a227369676e75705f6964223b733a323a223132223b733a31313a227369676e75705f74797065223b733a313a2232223b733a31363a227369676e75705f66697273746e616d65223b733a353a22436c61726b223b733a31353a227369676e75705f6c6173746e616d65223b733a343a224b656e74223b733a31343a227369676e75705f636f6d70616e79223b4e3b733a31323a227369676e75705f656d61696c223b733a31353a22636c61726b4061646d696e2e636f6d223b733a31353a227369676e75705f757365726e616d65223b4e3b733a31343a227369676e75705f61646472657373223b4e3b733a31303a227369676e75705f7a6970223b4e3b733a31313a227369676e75705f63697479223b733a303a22223b733a31323a227369676e75705f7374617465223b733a303a22223b733a31343a227369676e75705f636f756e747279223b4e3b733a31343a227369676e75705f636f6e74616374223b4e3b733a31323a227369676e75705f696d616765223b733a34313a226173736574732f75706c6f6164732f7369676e75702f3130393939333634353664616d5f342e6a7067223b733a31363a227369676e75705f637265617465646f6e223b733a31393a22323032332d30382d31352030313a34373a3539223b733a31313a227369676e75705f75736572223b733a31323a2247656e6572616c2055736572223b733a31343a22557365725f6c6f676765645f696e223b693a313b7d6c6f676765645f696e7c613a31313a7b733a323a226964223b733a313a2231223b733a383a22757365726e616d65223b733a353a2261646d696e223b733a31303a2266697273745f6e616d65223b733a343a224d696b65223b733a393a226c6173745f6e616d65223b733a353a224a61736f6e223b733a31303a226e616d65707265666978223b4e3b733a353a22656d61696c223b733a32303a2261646d696e40636f756c647574656c6c2e636f6d223b733a373a22636f756e747279223b733a313a2230223b733a333a22646f62223b4e3b733a31303a22757365725f7469746c65223b733a31313a22436f6e6e6f697373657572223b733a31333a2270726f66696c655f696d616765223b733a303a22223b733a383a2269735f61646d696e223b733a313a2231223b7d),
('cuviqn36oh5hn9bbpa4td6od41q4avdt', '::1', 1694714763, 0x5f5f63695f6c6173745f726567656e65726174657c693a313639343731343736333b75736572646174617c613a31373a7b733a393a227369676e75705f6964223b733a323a223132223b733a31313a227369676e75705f74797065223b733a313a2232223b733a31363a227369676e75705f66697273746e616d65223b733a353a22436c61726b223b733a31353a227369676e75705f6c6173746e616d65223b733a343a224b656e74223b733a31343a227369676e75705f636f6d70616e79223b4e3b733a31323a227369676e75705f656d61696c223b733a31353a22636c61726b4061646d696e2e636f6d223b733a31353a227369676e75705f757365726e616d65223b4e3b733a31343a227369676e75705f61646472657373223b4e3b733a31303a227369676e75705f7a6970223b4e3b733a31313a227369676e75705f63697479223b733a303a22223b733a31323a227369676e75705f7374617465223b733a303a22223b733a31343a227369676e75705f636f756e747279223b4e3b733a31343a227369676e75705f636f6e74616374223b4e3b733a31323a227369676e75705f696d616765223b733a34313a226173736574732f75706c6f6164732f7369676e75702f3130393939333634353664616d5f342e6a7067223b733a31363a227369676e75705f637265617465646f6e223b733a31393a22323032332d30382d31352030313a34373a3539223b733a31313a227369676e75705f75736572223b733a31323a2247656e6572616c2055736572223b733a31343a22557365725f6c6f676765645f696e223b693a313b7d6c6f676765645f696e7c613a31313a7b733a323a226964223b733a313a2231223b733a383a22757365726e616d65223b733a353a2261646d696e223b733a31303a2266697273745f6e616d65223b733a343a224d696b65223b733a393a226c6173745f6e616d65223b733a353a224a61736f6e223b733a31303a226e616d65707265666978223b4e3b733a353a22656d61696c223b733a32303a2261646d696e40636f756c647574656c6c2e636f6d223b733a373a22636f756e747279223b733a313a2230223b733a333a22646f62223b4e3b733a31303a22757365725f7469746c65223b733a31313a22436f6e6e6f697373657572223b733a31333a2270726f66696c655f696d616765223b733a303a22223b733a383a2269735f61646d696e223b733a313a2231223b7d),
('de7mep8dm9gu3qnq5180c1i6kdcalm99', '::1', 1694711839, 0x5f5f63695f6c6173745f726567656e65726174657c693a313639343731313833393b75736572646174617c613a31373a7b733a393a227369676e75705f6964223b733a323a223132223b733a31313a227369676e75705f74797065223b733a313a2232223b733a31363a227369676e75705f66697273746e616d65223b733a353a22436c61726b223b733a31353a227369676e75705f6c6173746e616d65223b733a343a224b656e74223b733a31343a227369676e75705f636f6d70616e79223b4e3b733a31323a227369676e75705f656d61696c223b733a31353a22636c61726b4061646d696e2e636f6d223b733a31353a227369676e75705f757365726e616d65223b4e3b733a31343a227369676e75705f61646472657373223b4e3b733a31303a227369676e75705f7a6970223b4e3b733a31313a227369676e75705f63697479223b733a303a22223b733a31323a227369676e75705f7374617465223b733a303a22223b733a31343a227369676e75705f636f756e747279223b4e3b733a31343a227369676e75705f636f6e74616374223b4e3b733a31323a227369676e75705f696d616765223b733a34313a226173736574732f75706c6f6164732f7369676e75702f3130393939333634353664616d5f342e6a7067223b733a31363a227369676e75705f637265617465646f6e223b733a31393a22323032332d30382d31352030313a34373a3539223b733a31313a227369676e75705f75736572223b733a31323a2247656e6572616c2055736572223b733a31343a22557365725f6c6f676765645f696e223b693a313b7d6c6f676765645f696e7c613a31313a7b733a323a226964223b733a313a2231223b733a383a22757365726e616d65223b733a353a2261646d696e223b733a31303a2266697273745f6e616d65223b733a343a224d696b65223b733a393a226c6173745f6e616d65223b733a353a224a61736f6e223b733a31303a226e616d65707265666978223b4e3b733a353a22656d61696c223b733a32303a2261646d696e40636f756c647574656c6c2e636f6d223b733a373a22636f756e747279223b733a313a2230223b733a333a22646f62223b4e3b733a31303a22757365725f7469746c65223b733a31313a22436f6e6e6f697373657572223b733a31333a2270726f66696c655f696d616765223b733a303a22223b733a383a2269735f61646d696e223b733a313a2231223b7d),
('g2juh0pi3vck98br5biq6i0f3kcqb7vn', '::1', 1694714457, 0x5f5f63695f6c6173745f726567656e65726174657c693a313639343731343435373b75736572646174617c613a31373a7b733a393a227369676e75705f6964223b733a323a223132223b733a31313a227369676e75705f74797065223b733a313a2232223b733a31363a227369676e75705f66697273746e616d65223b733a353a22436c61726b223b733a31353a227369676e75705f6c6173746e616d65223b733a343a224b656e74223b733a31343a227369676e75705f636f6d70616e79223b4e3b733a31323a227369676e75705f656d61696c223b733a31353a22636c61726b4061646d696e2e636f6d223b733a31353a227369676e75705f757365726e616d65223b4e3b733a31343a227369676e75705f61646472657373223b4e3b733a31303a227369676e75705f7a6970223b4e3b733a31313a227369676e75705f63697479223b733a303a22223b733a31323a227369676e75705f7374617465223b733a303a22223b733a31343a227369676e75705f636f756e747279223b4e3b733a31343a227369676e75705f636f6e74616374223b4e3b733a31323a227369676e75705f696d616765223b733a34313a226173736574732f75706c6f6164732f7369676e75702f3130393939333634353664616d5f342e6a7067223b733a31363a227369676e75705f637265617465646f6e223b733a31393a22323032332d30382d31352030313a34373a3539223b733a31313a227369676e75705f75736572223b733a31323a2247656e6572616c2055736572223b733a31343a22557365725f6c6f676765645f696e223b693a313b7d6c6f676765645f696e7c613a31313a7b733a323a226964223b733a313a2231223b733a383a22757365726e616d65223b733a353a2261646d696e223b733a31303a2266697273745f6e616d65223b733a343a224d696b65223b733a393a226c6173745f6e616d65223b733a353a224a61736f6e223b733a31303a226e616d65707265666978223b4e3b733a353a22656d61696c223b733a32303a2261646d696e40636f756c647574656c6c2e636f6d223b733a373a22636f756e747279223b733a313a2230223b733a333a22646f62223b4e3b733a31303a22757365725f7469746c65223b733a31313a22436f6e6e6f697373657572223b733a31333a2270726f66696c655f696d616765223b733a303a22223b733a383a2269735f61646d696e223b733a313a2231223b7d),
('gi0q4ca7g6gkj045kqh2el659b2uvh30', '::1', 1694712502, 0x5f5f63695f6c6173745f726567656e65726174657c693a313639343731323530323b75736572646174617c613a31373a7b733a393a227369676e75705f6964223b733a323a223132223b733a31313a227369676e75705f74797065223b733a313a2232223b733a31363a227369676e75705f66697273746e616d65223b733a353a22436c61726b223b733a31353a227369676e75705f6c6173746e616d65223b733a343a224b656e74223b733a31343a227369676e75705f636f6d70616e79223b4e3b733a31323a227369676e75705f656d61696c223b733a31353a22636c61726b4061646d696e2e636f6d223b733a31353a227369676e75705f757365726e616d65223b4e3b733a31343a227369676e75705f61646472657373223b4e3b733a31303a227369676e75705f7a6970223b4e3b733a31313a227369676e75705f63697479223b733a303a22223b733a31323a227369676e75705f7374617465223b733a303a22223b733a31343a227369676e75705f636f756e747279223b4e3b733a31343a227369676e75705f636f6e74616374223b4e3b733a31323a227369676e75705f696d616765223b733a34313a226173736574732f75706c6f6164732f7369676e75702f3130393939333634353664616d5f342e6a7067223b733a31363a227369676e75705f637265617465646f6e223b733a31393a22323032332d30382d31352030313a34373a3539223b733a31313a227369676e75705f75736572223b733a31323a2247656e6572616c2055736572223b733a31343a22557365725f6c6f676765645f696e223b693a313b7d6c6f676765645f696e7c613a31313a7b733a323a226964223b733a313a2231223b733a383a22757365726e616d65223b733a353a2261646d696e223b733a31303a2266697273745f6e616d65223b733a343a224d696b65223b733a393a226c6173745f6e616d65223b733a353a224a61736f6e223b733a31303a226e616d65707265666978223b4e3b733a353a22656d61696c223b733a32303a2261646d696e40636f756c647574656c6c2e636f6d223b733a373a22636f756e747279223b733a313a2230223b733a333a22646f62223b4e3b733a31303a22757365725f7469746c65223b733a31313a22436f6e6e6f697373657572223b733a31333a2270726f66696c655f696d616765223b733a303a22223b733a383a2269735f61646d696e223b733a313a2231223b7d),
('kf3cscst0mgehlabc2vrgnvpiitohvt3', '::1', 1694715082, 0x5f5f63695f6c6173745f726567656e65726174657c693a313639343731353038323b75736572646174617c613a31373a7b733a393a227369676e75705f6964223b733a323a223132223b733a31313a227369676e75705f74797065223b733a313a2232223b733a31363a227369676e75705f66697273746e616d65223b733a353a22436c61726b223b733a31353a227369676e75705f6c6173746e616d65223b733a343a224b656e74223b733a31343a227369676e75705f636f6d70616e79223b4e3b733a31323a227369676e75705f656d61696c223b733a31353a22636c61726b4061646d696e2e636f6d223b733a31353a227369676e75705f757365726e616d65223b4e3b733a31343a227369676e75705f61646472657373223b4e3b733a31303a227369676e75705f7a6970223b4e3b733a31313a227369676e75705f63697479223b733a303a22223b733a31323a227369676e75705f7374617465223b733a303a22223b733a31343a227369676e75705f636f756e747279223b4e3b733a31343a227369676e75705f636f6e74616374223b4e3b733a31323a227369676e75705f696d616765223b733a34313a226173736574732f75706c6f6164732f7369676e75702f3130393939333634353664616d5f342e6a7067223b733a31363a227369676e75705f637265617465646f6e223b733a31393a22323032332d30382d31352030313a34373a3539223b733a31313a227369676e75705f75736572223b733a31323a2247656e6572616c2055736572223b733a31343a22557365725f6c6f676765645f696e223b693a313b7d6c6f676765645f696e7c613a31313a7b733a323a226964223b733a313a2231223b733a383a22757365726e616d65223b733a353a2261646d696e223b733a31303a2266697273745f6e616d65223b733a343a224d696b65223b733a393a226c6173745f6e616d65223b733a353a224a61736f6e223b733a31303a226e616d65707265666978223b4e3b733a353a22656d61696c223b733a32303a2261646d696e40636f756c647574656c6c2e636f6d223b733a373a22636f756e747279223b733a313a2230223b733a333a22646f62223b4e3b733a31303a22757365725f7469746c65223b733a31313a22436f6e6e6f697373657572223b733a31333a2270726f66696c655f696d616765223b733a303a22223b733a383a2269735f61646d696e223b733a313a2231223b7d),
('lod8r0g9qukbenv1qi5541ffku4meh5t', '::1', 1694712835, 0x5f5f63695f6c6173745f726567656e65726174657c693a313639343731323833353b75736572646174617c613a31373a7b733a393a227369676e75705f6964223b733a323a223132223b733a31313a227369676e75705f74797065223b733a313a2232223b733a31363a227369676e75705f66697273746e616d65223b733a353a22436c61726b223b733a31353a227369676e75705f6c6173746e616d65223b733a343a224b656e74223b733a31343a227369676e75705f636f6d70616e79223b4e3b733a31323a227369676e75705f656d61696c223b733a31353a22636c61726b4061646d696e2e636f6d223b733a31353a227369676e75705f757365726e616d65223b4e3b733a31343a227369676e75705f61646472657373223b4e3b733a31303a227369676e75705f7a6970223b4e3b733a31313a227369676e75705f63697479223b733a303a22223b733a31323a227369676e75705f7374617465223b733a303a22223b733a31343a227369676e75705f636f756e747279223b4e3b733a31343a227369676e75705f636f6e74616374223b4e3b733a31323a227369676e75705f696d616765223b733a34313a226173736574732f75706c6f6164732f7369676e75702f3130393939333634353664616d5f342e6a7067223b733a31363a227369676e75705f637265617465646f6e223b733a31393a22323032332d30382d31352030313a34373a3539223b733a31313a227369676e75705f75736572223b733a31323a2247656e6572616c2055736572223b733a31343a22557365725f6c6f676765645f696e223b693a313b7d6c6f676765645f696e7c613a31313a7b733a323a226964223b733a313a2231223b733a383a22757365726e616d65223b733a353a2261646d696e223b733a31303a2266697273745f6e616d65223b733a343a224d696b65223b733a393a226c6173745f6e616d65223b733a353a224a61736f6e223b733a31303a226e616d65707265666978223b4e3b733a353a22656d61696c223b733a32303a2261646d696e40636f756c647574656c6c2e636f6d223b733a373a22636f756e747279223b733a313a2230223b733a333a22646f62223b4e3b733a31303a22757365725f7469746c65223b733a31313a22436f6e6e6f697373657572223b733a31333a2270726f66696c655f696d616765223b733a303a22223b733a383a2269735f61646d696e223b733a313a2231223b7d),
('m8fe1t76rr16msvbcp5h5fdqoffo2gat', '::1', 1694712178, 0x5f5f63695f6c6173745f726567656e65726174657c693a313639343731323137383b75736572646174617c613a31373a7b733a393a227369676e75705f6964223b733a323a223132223b733a31313a227369676e75705f74797065223b733a313a2232223b733a31363a227369676e75705f66697273746e616d65223b733a353a22436c61726b223b733a31353a227369676e75705f6c6173746e616d65223b733a343a224b656e74223b733a31343a227369676e75705f636f6d70616e79223b4e3b733a31323a227369676e75705f656d61696c223b733a31353a22636c61726b4061646d696e2e636f6d223b733a31353a227369676e75705f757365726e616d65223b4e3b733a31343a227369676e75705f61646472657373223b4e3b733a31303a227369676e75705f7a6970223b4e3b733a31313a227369676e75705f63697479223b733a303a22223b733a31323a227369676e75705f7374617465223b733a303a22223b733a31343a227369676e75705f636f756e747279223b4e3b733a31343a227369676e75705f636f6e74616374223b4e3b733a31323a227369676e75705f696d616765223b733a34313a226173736574732f75706c6f6164732f7369676e75702f3130393939333634353664616d5f342e6a7067223b733a31363a227369676e75705f637265617465646f6e223b733a31393a22323032332d30382d31352030313a34373a3539223b733a31313a227369676e75705f75736572223b733a31323a2247656e6572616c2055736572223b733a31343a22557365725f6c6f676765645f696e223b693a313b7d6c6f676765645f696e7c613a31313a7b733a323a226964223b733a313a2231223b733a383a22757365726e616d65223b733a353a2261646d696e223b733a31303a2266697273745f6e616d65223b733a343a224d696b65223b733a393a226c6173745f6e616d65223b733a353a224a61736f6e223b733a31303a226e616d65707265666978223b4e3b733a353a22656d61696c223b733a32303a2261646d696e40636f756c647574656c6c2e636f6d223b733a373a22636f756e747279223b733a313a2230223b733a333a22646f62223b4e3b733a31303a22757365725f7469746c65223b733a31313a22436f6e6e6f697373657572223b733a31333a2270726f66696c655f696d616765223b733a303a22223b733a383a2269735f61646d696e223b733a313a2231223b7d),
('mejn8ob3umale336uqcu2s59h0t0afb5', '::1', 1694715464, 0x5f5f63695f6c6173745f726567656e65726174657c693a313639343731353435333b6c6f676765645f696e7c613a31313a7b733a323a226964223b733a313a2231223b733a383a22757365726e616d65223b733a353a2261646d696e223b733a31303a2266697273745f6e616d65223b733a343a224d696b65223b733a393a226c6173745f6e616d65223b733a353a224a61736f6e223b733a31303a226e616d65707265666978223b4e3b733a353a22656d61696c223b733a32303a2261646d696e40636f756c647574656c6c2e636f6d223b733a373a22636f756e747279223b733a313a2230223b733a333a22646f62223b4e3b733a31303a22757365725f7469746c65223b733a31313a22436f6e6e6f697373657572223b733a31333a2270726f66696c655f696d616765223b733a303a22223b733a383a2269735f61646d696e223b733a313a2231223b7d),
('r9jrfarkr93ls765unr15c74vmd0s8re', '::1', 1694715453, 0x5f5f63695f6c6173745f726567656e65726174657c693a313639343731353435333b75736572646174617c613a31373a7b733a393a227369676e75705f6964223b733a323a223132223b733a31313a227369676e75705f74797065223b733a313a2232223b733a31363a227369676e75705f66697273746e616d65223b733a353a22436c61726b223b733a31353a227369676e75705f6c6173746e616d65223b733a343a224b656e74223b733a31343a227369676e75705f636f6d70616e79223b4e3b733a31323a227369676e75705f656d61696c223b733a31353a22636c61726b4061646d696e2e636f6d223b733a31353a227369676e75705f757365726e616d65223b4e3b733a31343a227369676e75705f61646472657373223b4e3b733a31303a227369676e75705f7a6970223b4e3b733a31313a227369676e75705f63697479223b733a303a22223b733a31323a227369676e75705f7374617465223b733a303a22223b733a31343a227369676e75705f636f756e747279223b4e3b733a31343a227369676e75705f636f6e74616374223b4e3b733a31323a227369676e75705f696d616765223b733a34313a226173736574732f75706c6f6164732f7369676e75702f3130393939333634353664616d5f342e6a7067223b733a31363a227369676e75705f637265617465646f6e223b733a31393a22323032332d30382d31352030313a34373a3539223b733a31313a227369676e75705f75736572223b733a31323a2247656e6572616c2055736572223b733a31343a22557365725f6c6f676765645f696e223b693a313b7d6c6f676765645f696e7c613a31313a7b733a323a226964223b733a313a2231223b733a383a22757365726e616d65223b733a353a2261646d696e223b733a31303a2266697273745f6e616d65223b733a343a224d696b65223b733a393a226c6173745f6e616d65223b733a353a224a61736f6e223b733a31303a226e616d65707265666978223b4e3b733a353a22656d61696c223b733a32303a2261646d696e40636f756c647574656c6c2e636f6d223b733a373a22636f756e747279223b733a313a2230223b733a333a22646f62223b4e3b733a31303a22757365725f7469746c65223b733a31313a22436f6e6e6f697373657572223b733a31333a2270726f66696c655f696d616765223b733a303a22223b733a383a2269735f61646d696e223b733a313a2231223b7d);

-- --------------------------------------------------------

--
-- Table structure for table `fb_ci_sessions_structure`
--

CREATE TABLE `fb_ci_sessions_structure` (
  `id` varchar(128) NOT NULL,
  `ip_address` varchar(45) NOT NULL,
  `timestamp` int(10) UNSIGNED NOT NULL DEFAULT '0',
  `data` blob NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- --------------------------------------------------------

--
-- Table structure for table `fb_cms_page`
--

CREATE TABLE `fb_cms_page` (
  `cms_page_id` int(10) UNSIGNED NOT NULL,
  `cms_page_page` varchar(256) NOT NULL DEFAULT '0',
  `cms_page_name` varchar(256) NOT NULL DEFAULT '0',
  `cms_page_status` tinyint(4) NOT NULL DEFAULT '1',
  `cms_page_content` text CHARACTER SET utf8 NOT NULL,
  `cms_page_content_2` text NOT NULL,
  `cms_page_content_3` text NOT NULL,
  `cms_page_image` varchar(255) NOT NULL,
  `cms_page_image_2` varchar(255) NOT NULL,
  `cms_page_image_3` varchar(255) NOT NULL,
  `cms_page_image_4` varchar(255) NOT NULL,
  `cms_page_image_5` varchar(255) NOT NULL,
  `cms_page_image_path` varchar(255) NOT NULL,
  `cms_page_title` varchar(255) DEFAULT NULL,
  `cms_page_title_2` varchar(255) NOT NULL,
  `cms_page_title_3` varchar(500) DEFAULT NULL,
  `cms_page_title_4` varchar(500) DEFAULT NULL,
  `cms_page_meta_title` varchar(512) NOT NULL DEFAULT '0',
  `cms_page_meta_keyword` varchar(512) NOT NULL DEFAULT '0',
  `cms_page_meta_description` varchar(512) NOT NULL DEFAULT '0',
  `cms_page_button_label` varchar(50) DEFAULT NULL,
  `cms_page_button_url` varchar(60) DEFAULT NULL,
  `cms_page_other_content` text NOT NULL,
  `cms_page_other_content_4` text NOT NULL,
  `cms_page_other_content_3` text NOT NULL,
  `cms_page_video_url` varchar(255) DEFAULT NULL,
  `cms_page_logo_1` varchar(255) NOT NULL,
  `cms_page_logo_2` varchar(255) NOT NULL,
  `cms_page_logo_link_1` varchar(255) NOT NULL,
  `cms_page_logo_link_2` varchar(255) NOT NULL,
  `cms_page_text_1` varchar(100) NOT NULL,
  `cms_page_text_2` varchar(100) NOT NULL,
  `cms_page_text_3` varchar(100) NOT NULL,
  `cms_page_upload_video` varchar(254) NOT NULL,
  `cms_page_reg_date` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `fb_cms_page`
--

INSERT INTO `fb_cms_page` (`cms_page_id`, `cms_page_page`, `cms_page_name`, `cms_page_status`, `cms_page_content`, `cms_page_content_2`, `cms_page_content_3`, `cms_page_image`, `cms_page_image_2`, `cms_page_image_3`, `cms_page_image_4`, `cms_page_image_5`, `cms_page_image_path`, `cms_page_title`, `cms_page_title_2`, `cms_page_title_3`, `cms_page_title_4`, `cms_page_meta_title`, `cms_page_meta_keyword`, `cms_page_meta_description`, `cms_page_button_label`, `cms_page_button_url`, `cms_page_other_content`, `cms_page_other_content_4`, `cms_page_other_content_3`, `cms_page_video_url`, `cms_page_logo_1`, `cms_page_logo_2`, `cms_page_logo_link_1`, `cms_page_logo_link_2`, `cms_page_text_1`, `cms_page_text_2`, `cms_page_text_3`, `cms_page_upload_video`, `cms_page_reg_date`) VALUES
(1, 'Home Page', '0', 1, '&lt;p&gt;At some point in time, we have all met someone who has chosen to share their life&amp;#39;s stories, baring it all. The intricate details often leave us dumbfounded and questioning their validity. It&amp;#39;s hard and shocking to believe that someone who appears so normal has gone through such ordeals, struggles, or misery. We find ourselves in need of assistance, overwhelmed by the lack of knowledge on how to find relief. We are bombarded with feelings of despair and embarrassment, wondering if we should ask for help or how the person will view us if we share our struggles. The thought of being alone in our experiences weighs heavily on us.&lt;/p&gt;\r\n\r\n&lt;p&gt;However, when we find the courage to break the silence and confide in someone, we often discover that our situation is more common than we thought. The person we open up to, may have gone through a similar ordeal in the past. This realization may possibly open up a pathway for us to access the resources we need.&lt;/p&gt;\r\n\r\n&lt;p&gt;It&amp;#39;s common to believe that no one else could possibly be going through what we are experiencing. It&amp;#39;s easy to isolate ourselves when we feel helpless.&lt;/p&gt;', '', '', 'about-us169421749484.jpg', '', '', '', '', 'assets/uploads/cms/', 'Welcome Section', 'WELLCOME TO COULDUTELL!', NULL, NULL, '0', '0', '0', NULL, NULL, '', '', '', NULL, '', '', '', '', '', '', '', '', '0000-00-00 00:00:00'),
(2, 'Home Page', '0', 1, '', '', '', 'vr1169421876628.jpg', 'vr2169421876673.jpg', 'vr3169421876647.jpg', 'counter_bg169421876616.jpg', 'contact-us169421876620.jpg', 'assets/uploads/cms/', 'Bottom Image Slider', '', NULL, NULL, '0', '0', '0', NULL, NULL, '', '', '', NULL, '', '', '', '', '', '', '', '', '0000-00-00 00:00:00'),
(3, 'About Us', '0', 1, '&lt;p&gt;At some point in time, we have all met someone who has chosen to share their life&amp;#39;s stories, baring it all. The intricate details often leave us dumbfounded and questioning their validity. It&amp;#39;s hard and shocking to believe that someone who appears so normal has gone through such ordeals, struggles, or misery. We find ourselves in need of assistance, overwhelmed by the lack of knowledge on how to find relief. We are bombarded with feelings of despair and embarrassment, wondering if we should ask for help or how the person will view us if we share our struggles. The thought of being alone in our experiences weighs heavily on us.&lt;/p&gt;\r\n\r\n&lt;p&gt;However, when we find the courage to break the silence and confide in someone, we often discover that our situation is more common than we thought. The person we open up to, may have gone through a similar ordeal in the past. This realization may possibly open up a pathway for us to access the resources we need.&lt;/p&gt;\r\n\r\n&lt;p&gt;It&amp;#39;s common to believe that no one else could possibly be going through what we are experiencing. It&amp;#39;s easy to isolate ourselves when we feel helpless.&lt;/p&gt;\r\n\r\n&lt;p&gt;To combat this, we are proud to introduce CouldUTell.com.&lt;/p&gt;', '&lt;p&gt;CouldUTell.com is a platform created to empower you to share your stories without having to write a formal book. Only you can tell the world about all you&amp;#39;ve been through. Your outer appearance may hide the layers of your life, but on this platform, your voice will be heard. As a member of CouldUtell.com, you not only have a voice, but you also have the opportunity to connect with others who have had similar experiences.&lt;/p&gt;\r\n\r\n&lt;p&gt;Each member can upload their stories in video, audio, or written form, and visitors can access them for a fee set by you as the member. Additionally, there is a virtual room where you can create a virtual event of your choice. You have the option to upgrade your access status in the virtual room at your convenience.&lt;/p&gt;\r\n\r\n&lt;p&gt;Don&amp;#39;t hesitate, seize this opportunity now!&lt;/p&gt;\r\n\r\n&lt;p&gt;To become a member of COULDUTELL.COM, please select the subscription tab that suits you best.&lt;/p&gt;', '', 'about-us169421923880.jpg', '', '', '', '', 'assets/uploads/cms/', 'About Us', 'WELLCOME TO COULDUTELL!', NULL, NULL, '0', '0', '0', NULL, NULL, '', '', '', NULL, '', '', '', '', '', '', '', '', '0000-00-00 00:00:00'),
(4, 'FAQ', '0', 1, '&lt;p&gt;Lorem ipsum dolor sit amet, consectetur adipisicing elit, sed do eiusmod tempor incididunt ut labore et dolore magna aliqua enim ad minim veniam, quis nostrud exercitation ullamco laboris.Lorem ipsum dolor sit amet, consectetur adipisicing elit, sed do eiusmod tempor incididunt ut labore et dolore magna aliqua enim ad minim veniam, quis nostrud exercitation ullamco laboris.&lt;/p&gt;', '', '', '', '', '', '', '', '', 'FAQ Body', 'THE PRESENTS PRESENTS FAQ&rsquo;S', NULL, NULL, '0', '0', '0', NULL, NULL, '', '', '', NULL, '', '', '', '', '', '', '', '', '0000-00-00 00:00:00'),
(5, 'Contact Us', '0', 1, '&lt;p&gt;Lorem ipsum dolor sit amet, consectetur adipisicing elit, sed do eiusmod tempor incididunt ut labore et dolore magna aliqua. Ut enim ad minim veniam, quis nostrud exercitation ullamco laboris&lt;/p&gt;', '', '', '', '', '', '', '', '', 'GET IN TOUCH', '', NULL, NULL, '0', '0', '0', NULL, NULL, '', '', '', NULL, '', '', '', '', '', '', '', '', '0000-00-00 00:00:00'),
(6, 'Policies', '0', 1, '&lt;h2&gt;Acceptable use policy&lt;/h2&gt;\r\n\r\n&lt;p&gt;This acceptable use policy (&amp;ldquo;Policy&amp;rdquo;) sets forth the general guidelines and acceptable and prohibited uses of the&amp;nbsp;&lt;a href=&quot;http://www.couldutell.com/&quot; target=&quot;_blank&quot;&gt;COULDUTELL.COM&lt;/a&gt;&amp;nbsp;website (&amp;ldquo;Website&amp;rdquo; or &amp;ldquo;Service&amp;rdquo;) and any of its related products and services (collectively, &amp;ldquo;Services&amp;rdquo;). This Policy is a legally binding agreement between you (&amp;ldquo;User&amp;rdquo;, &amp;ldquo;you&amp;rdquo; or &amp;ldquo;your&amp;rdquo;) and this Website operator (&amp;ldquo;Operator&amp;rdquo;, &amp;ldquo;we&amp;rdquo;, &amp;ldquo;us&amp;rdquo; or &amp;ldquo;our&amp;rdquo;). If you are entering into this Policy on behalf of a business or other legal entity, you represent that you have the authority to bind such entity to this Policy, in which case the terms &amp;ldquo;User&amp;rdquo;, &amp;ldquo;you&amp;rdquo; or &amp;ldquo;your&amp;rdquo; shall refer to such entity. If you do not have such authority, or if you do not agree with the terms of this Policy, you must not accept this Policy and may not access and use the Website and Services. By accessing and using the Website and Services, you acknowledge that you have read, understood, and agree to be bound by the terms of this Policy. You acknowledge that this Policy is a contract between you and the Operator, even though it is electronic and is not physically signed by you, and it governs your use of the Website and Services.&lt;/p&gt;\r\n\r\n&lt;h3&gt;Table Of Contents&lt;/h3&gt;\r\n\r\n&lt;ol&gt;\r\n	&lt;li&gt;Prohibited activities and uses&lt;/li&gt;\r\n	&lt;li&gt;System abuse&lt;/li&gt;\r\n	&lt;li&gt;Service resources&lt;/li&gt;\r\n	&lt;li&gt;No spam policy&lt;/li&gt;\r\n	&lt;li&gt;Defamation and objectionable content&lt;/li&gt;\r\n	&lt;li&gt;Copyrighted content&lt;/li&gt;\r\n	&lt;li&gt;Security&lt;/li&gt;\r\n	&lt;li&gt;Enforcement&lt;/li&gt;\r\n	&lt;li&gt;Reporting violations&lt;/li&gt;\r\n	&lt;li&gt;Changes and amendments&lt;/li&gt;\r\n	&lt;li&gt;Acceptance of this policy&lt;/li&gt;\r\n	&lt;li&gt;Contacting us&lt;/li&gt;\r\n&lt;/ol&gt;\r\n\r\n&lt;h3&gt;Prohibited Activities And Uses&lt;/h3&gt;\r\n\r\n&lt;p&gt;You may not use the Website and Services to publish content or engage in activity that is illegal under applicable law, that is harmful to others, or that would subject us to liability, including, without limitation, in connection with any of the following, each of which is prohibited under this Policy:&lt;/p&gt;\r\n\r\n&lt;ol&gt;\r\n	&lt;li&gt;Distributing malware or other malicious code.&lt;/li&gt;\r\n	&lt;li&gt;Disclosing sensitive personal information about others.&lt;/li&gt;\r\n	&lt;li&gt;Collecting, or attempting to collect, personal information about third parties without their knowledge or consent.&lt;/li&gt;\r\n	&lt;li&gt;Distributing pornography or adult related content.&lt;/li&gt;\r\n	&lt;li&gt;Promoting or facilitating prostitution or any escort services.&lt;/li&gt;\r\n	&lt;li&gt;Hosting, distributing or linking to child pornography or content that is harmful to minors.&lt;/li&gt;\r\n	&lt;li&gt;Promoting or facilitating gambling, violence, terrorist activities or selling weapons or ammunition.&lt;/li&gt;\r\n	&lt;li&gt;Engaging in the unlawful distribution of controlled substances, drug contraband or prescription medications.&lt;/li&gt;\r\n	&lt;li&gt;Managing payment aggregators or facilitators such as processing payments on behalf of other businesses or charities.&lt;/li&gt;\r\n	&lt;li&gt;Facilitating pyramid schemes or other models intended to seek payments from public actors.&lt;/li&gt;\r\n	&lt;li&gt;Threatening harm to persons or property or otherwise harassing behavior.&lt;/li&gt;\r\n	&lt;li&gt;Purchasing any of the offered Services on someone else&amp;rsquo;s behalf.&lt;/li&gt;\r\n	&lt;li&gt;Misrepresenting or fraudulently representing products or services.&lt;/li&gt;\r\n	&lt;li&gt;Infringing the intellectual property or other proprietary rights of others.&lt;/li&gt;\r\n	&lt;li&gt;Facilitating, aiding, or encouraging any of the above activities through the Website and Services.&lt;/li&gt;\r\n&lt;/ol&gt;\r\n\r\n&lt;h3&gt;System Abuse&lt;/h3&gt;\r\n\r\n&lt;p&gt;Any User in violation of the Website and Services security is subject to criminal and civil liability, as well as immediate account termination. Examples include, but are not limited to the following:&lt;/p&gt;\r\n\r\n&lt;ol&gt;\r\n	&lt;li&gt;&amp;nbsp;Use or distribution of tools designed for compromising security of the Website and Services.&lt;/li&gt;\r\n	&lt;li&gt;&amp;nbsp;Intentionally or negligently transmitting files containing a computer virus or corrupted data.&lt;/li&gt;\r\n	&lt;li&gt;&amp;nbsp;Accessing another network without permission, including to probe or scan for vulnerabilities or breach security or authentication measures.&lt;/li&gt;\r\n	&lt;li&gt;&amp;nbsp;Unauthorized scanning or monitoring of data on any network or system without proper authorization of the owner of the system or network&lt;/li&gt;\r\n&lt;/ol&gt;\r\n\r\n&lt;h3&gt;Service Resources&lt;/h3&gt;\r\n\r\n&lt;p&gt;You may not consume excessive amounts of the resources of the Website and Services or use the Website and Services in any way which results in performance issues or which interrupts the Services for other Users. Prohibited activities that contribute to excessive use, include without limitation:&lt;/p&gt;\r\n\r\n&lt;ol&gt;\r\n	&lt;li&gt;Deliberate attempts to overload the Website and Services and broadcast attacks (i.e. denial of service attacks).&lt;/li&gt;\r\n	&lt;li&gt;&amp;nbsp;Engaging in any other activities that degrade the usability and performance of the Website and Services.&lt;/li&gt;\r\n&lt;/ol&gt;\r\n\r\n&lt;h3&gt;No Spam Policy&lt;/h3&gt;\r\n\r\n&lt;p&gt;You may not use the Website and Services to send spam or bulk unsolicited messages. We maintain a zero tolerance policy for use of the Website and Services in any manner associated with the transmission, distribution or delivery of unsolicited bulk or unsolicited commercial e-mail, or the sending, assisting, or commissioning the transmission of commercial e-mail that does not comply with the U.S. CAN-SPAM Act of 2003 (&amp;ldquo;SPAM&amp;rdquo;).&lt;/p&gt;\r\n\r\n&lt;p&gt;Your products or services advertised via SPAM (i.e. Spamvertised) may not be used in conjunction with the Website and Services. This provision includes, but is not limited to, SPAM sent via fax, phone, postal mail, email, instant messaging, or newsgroups.&lt;/p&gt;\r\n\r\n&lt;p&gt;Sending emails through the Website and Services to purchased email lists (&amp;ldquo;safe lists&amp;rdquo;) will be treated as SPAM. We may terminate the Service of any User who sends out SPAM with or without notice.&lt;/p&gt;\r\n\r\n&lt;h3&gt;Defamation And Objectionable Content&lt;/h3&gt;\r\n\r\n&lt;p&gt;We value the freedom of expression and encourage Users to be respectful with the content they post. We are not a publisher of User content and are not in a position to investigate the veracity of individual defamation claims or to determine whether certain material, which we may find objectionable, should be censored. However, we reserve the right to moderate, disable or remove any content to prevent harm to others or to us or the Website and Services, as determined in our sole discretion.&lt;/p&gt;\r\n\r\n&lt;h3&gt;Copyrighted Content&lt;/h3&gt;\r\n\r\n&lt;p&gt;Copyrighted material must not be published via the Website and Services without the explicit permission of the copyright owner or a person explicitly authorized to give such permission by the copyright owner. Upon receipt of a claim for copyright infringement, or a notice of such violation, we will immediately run full investigation. However, we generally require a court order from a court of competent jurisdiction, as determined by us in our sole discretion, to take down alleged infringing material from the Website and Services. We may terminate the Service of Users with repeated copyright infringements. Further procedures may be carried out if necessary. We will assume no liability to any User of the Website and Services for the removal of any such material. If you believe your copyright is being infringed by a person or persons using the Website and Services, please get in touch with us to report copyright infringement.&lt;/p&gt;\r\n\r\n&lt;h3&gt;Security&lt;/h3&gt;\r\n\r\n&lt;p&gt;You take full responsibility for maintaining reasonable security precautions for your account. You are responsible for protecting and updating any login account provided to you for the Website and Services.&lt;/p&gt;\r\n\r\n&lt;h3&gt;Enforcement&lt;/h3&gt;\r\n\r\n&lt;p&gt;We reserve our right to be the sole arbiter in determining the seriousness of each infringement and to immediately take corrective actions, including but not limited to:&lt;/p&gt;\r\n\r\n&lt;ol&gt;\r\n	&lt;li&gt;&amp;nbsp;Suspending or terminating your Service with or without notice upon any violation of this Policy. Any violations may also result in the immediate suspension or termination of your account.&lt;/li&gt;\r\n	&lt;li&gt;&amp;nbsp;Disabling or removing any content which is prohibited by this Policy, including to prevent harm to others or to us or the Website and Services, as determined by us in our sole discretion.&lt;/li&gt;\r\n	&lt;li&gt;Reporting violations to law enforcement as determined by us in our sole discretion.&lt;/li&gt;\r\n	&lt;li&gt;&amp;nbsp;A failure to respond to an email from our abuse team within 2 days, or as otherwise specified in the communication to you, may result in the suspension or termination of your account.&lt;/li&gt;\r\n&lt;/ol&gt;\r\n\r\n&lt;p&gt;Suspended and terminated User accounts due to violations will not be re-activated.&lt;/p&gt;\r\n\r\n&lt;p&gt;Nothing contained in this Policy shall be construed to limit our actions or remedies in any way with respect to any of the prohibited activities. In addition, we reserve at all times all rights and remedies available to us with respect to such activities at law or in equity.&lt;/p&gt;\r\n\r\n&lt;h3&gt;Reporting Violations&lt;/h3&gt;\r\n\r\n&lt;p&gt;If you have discovered and would like to report a violation of this Policy, please contact us immediately. We will investigate the situation and provide you with full assistance.&lt;/p&gt;\r\n\r\n&lt;h3&gt;Changes And Amendments&lt;/h3&gt;\r\n\r\n&lt;p&gt;We reserve the right to modify this Policy or its terms related to the Website and Services at any time at our discretion. When we do, we will revise the updated date at the bottom of this page. We may also provide notice to you in other ways at our discretion, such as through the contact information you have provided.&lt;/p&gt;\r\n\r\n&lt;p&gt;An updated version of this Policy will be effective immediately upon the posting of the revised Policy unless otherwise specified. Your continued use of the Website and Services after the effective date of the revised Policy (or such other act specified at that time) will constitute your consent to those changes.&lt;/p&gt;\r\n\r\n&lt;h3&gt;Acceptance Of This Policy&lt;/h3&gt;\r\n\r\n&lt;p&gt;You acknowledge that you have read this Policy and agree to all its terms and conditions. By accessing and using the Website and Services you agree to be bound by this Policy. If you do not agree to abide by the terms of this Policy, you are not authorized to access or use the Website and Services.&lt;/p&gt;', '', '', '', '', '', '', '', '', 'Policy Content', '', NULL, NULL, '0', '0', '0', NULL, NULL, '', '', '', NULL, '', '', '', '', '', '', '', '', '0000-00-00 00:00:00');

-- --------------------------------------------------------

--
-- Table structure for table `fb_cms_page1`
--

CREATE TABLE `fb_cms_page1` (
  `cms_page_id` int(10) UNSIGNED NOT NULL,
  `cms_page_page` varchar(256) NOT NULL DEFAULT '0',
  `cms_page_name` varchar(256) NOT NULL DEFAULT '0',
  `cms_page_title` varchar(255) DEFAULT NULL,
  `cms_page_meta_title` varchar(512) NOT NULL DEFAULT '0',
  `cms_page_meta_keyword` varchar(512) NOT NULL DEFAULT '0',
  `cms_page_meta_description` varchar(512) NOT NULL DEFAULT '0',
  `cms_page_button_label` varchar(50) DEFAULT NULL,
  `cms_page_button_url` varchar(60) DEFAULT NULL,
  `cms_page_status` tinyint(4) NOT NULL DEFAULT '1',
  `cms_page_content` text CHARACTER SET utf8 NOT NULL,
  `cms_page_other_content` text NOT NULL,
  `cms_page_other_content_3` text NOT NULL,
  `cms_page_other_content_4` text NOT NULL,
  `cms_page_image_path` varchar(255) NOT NULL,
  `cms_page_image` varchar(255) NOT NULL,
  `cms_page_image_2` varchar(255) NOT NULL,
  `cms_page_image_3` varchar(255) NOT NULL,
  `cms_page_image_4` varchar(255) NOT NULL,
  `cms_page_video_url` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COMMENT='CMS Elements' ROW_FORMAT=COMPACT;

-- --------------------------------------------------------

--
-- Table structure for table `fb_cms_title`
--

CREATE TABLE `fb_cms_title` (
  `cms_title_id` int(10) UNSIGNED NOT NULL,
  `cms_title_text` varchar(255) DEFAULT NULL,
  `cms_title_page` varchar(50) DEFAULT NULL,
  `cms_title_status` tinyint(4) NOT NULL DEFAULT '1'
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COMMENT='CMS Elements' ROW_FORMAT=COMPACT;

-- --------------------------------------------------------

--
-- Table structure for table `fb_config`
--

CREATE TABLE `fb_config` (
  `config_id` int(10) UNSIGNED NOT NULL,
  `config_variable` varchar(50) DEFAULT NULL,
  `config_value` varchar(550) DEFAULT NULL,
  `config_type` enum('admin','system') DEFAULT 'system' COMMENT '1-Admin; 2-System',
  `config_status` int(10) NOT NULL DEFAULT '1'
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Dumping data for table `fb_config`
--

INSERT INTO `fb_config` (`config_id`, `config_variable`, `config_value`, `config_type`, `config_status`) VALUES
(1, 'twitter', 'https://twitter.com/', 'admin', 1),
(2, 'youtube', 'https://www.youtube.com/', 'admin', 1),
(3, 'facebook', 'https://www.facebook.com/', 'admin', 1),
(4, 'timings', '7:00 AM CST to 6:00 PM (Monday to Friday)', 'admin', 2),
(5, 'instagram', 'https://www.instagram.com/', 'admin', 1),
(6, 'linkedin', 'https://www.linkedin.com/', 'admin', 1),
(8, 'website_2', 'http://www.yourdomain.com', 'admin', 2),
(9, 'address', '1234 ABC St. Fremont CA 123456, USA', 'admin', 1),
(10, 'phone', '+1 (123) 456-7890', 'admin', 1),
(11, 'phone_2', '844-796-6638', 'admin', 2),
(12, 'email', 'couldutell@admin.com', 'admin', 1),
(13, 'order_email', 'support@psilonaut.com', 'admin', 2),
(14, 'contact_info', '1304 South Grant Street Boomington', 'admin', 2),
(34, 'copyright', 'Could U Tell Copyrights, 2023. All Rights Reserved.', 'admin', 1),
(35, 'paypal_email', 'seller.paypal@gmail.com', 'admin', 2),
(38, 'noreply_email', 'noreply@Auction.com', 'admin', 2),
(111, 'apple_store', 'apple_store', 'admin', 2),
(121, 'google_play', 'google_play', 'admin', 2),
(123, 'stripe_publishable_key', 'pk_test_51Npz8pLZBgZHlWEXr6NZIW6UnueuXWeCBn1ApD05b8Cu5LBquigpNmjrmyEBzHfsnY3fy2PGSBVSjOgaBm95CWmQ00q6yUekOy', 'admin', 1),
(124, 'stripe_secret_key', 'sk_test_51Npz8pLZBgZHlWEXU1wGx5v33CN9LcHlyI9ABXZ4g8Scn4Sf4PFChsUNU7bMtv3tg47BEkXNKmTIQ9YCIc9WCCZb00B6YWgBSr', 'admin', 1),
(125, 'authorize_transaction_key', '4667cpQwmU44cmXb#', 'admin', 2),
(126, 'authorize_login_id', '659g8FxEFq', 'admin', 2),
(127, 'merchant', 'stripe', 'admin', 1),
(128, 'custom_charges', '25', 'admin', 2),
(129, 'authorize_client_key', '6M3fFqg6Eaj25Z4kGUr59SSh3wUCqCXMd94YX74KhZHjB3shbZevcUc7yQYUmSEK#', 'admin', 2),
(444, 'youtube', 'https://www.youtube.com/', 'admin', 2),
(777, 'pinterest', 'https://pinterest.com/', 'admin', 2),
(778, 'fedex_auth_url', 'https://apis-sandbox.fedex.com/oauth/token#', 'admin', 2),
(779, 'fedex_rates_url', 'https://apis-sandbox.fedex.com/rate/v1/rates/quotes#', 'admin', 2),
(780, 'fedex_account_no', '740561073', 'admin', 2),
(781, 'authorize_environment', 'production', 'admin', 2),
(782, 'zoom_api_secret', 'W8zzqzWNu75JlMoGccvsECQazHjO1HKKF9jh', 'admin', 2),
(783, 'zoom_api_key', '98dvKGUuT4ajhl6qxJ7ieA', 'admin', 2),
(784, 'zoom_email', 'mark.developer50@gmail.com', 'admin', 2);

-- --------------------------------------------------------

--
-- Table structure for table `fb_country`
--

CREATE TABLE `fb_country` (
  `country` varchar(255) CHARACTER SET latin1 NOT NULL DEFAULT '',
  `id` bigint(20) NOT NULL,
  `sb_countrycode` int(11) NOT NULL DEFAULT '0',
  `sb_faxprice` double NOT NULL DEFAULT '0',
  `sb_country_alias` char(2) CHARACTER SET latin1 DEFAULT NULL,
  `sb_in_countrysearch` tinyint(1) UNSIGNED NOT NULL DEFAULT '0',
  `sb_synonyms` varchar(255) CHARACTER SET latin1 DEFAULT NULL,
  `country_ar` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin DEFAULT NULL,
  `country_cn` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin DEFAULT NULL,
  `country_es` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin DEFAULT NULL,
  `country_jp` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin DEFAULT NULL,
  `country_fr` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin DEFAULT NULL,
  `sb_continent` varchar(30) CHARACTER SET latin1 DEFAULT NULL COMMENT 'Country''s Continent name',
  `sb_iso_code` char(2) CHARACTER SET latin1 DEFAULT NULL COMMENT 'Country''s ISO Code',
  `sb_country_name_native_lang` varchar(255) NOT NULL DEFAULT '' COMMENT 'Country name in it''s native language'
) ENGINE=InnoDB DEFAULT CHARSET=utf8 ROW_FORMAT=COMPACT;

--
-- Dumping data for table `fb_country`
--

INSERT INTO `fb_country` (`country`, `id`, `sb_countrycode`, `sb_faxprice`, `sb_country_alias`, `sb_in_countrysearch`, `sb_synonyms`, `country_ar`, `country_cn`, `country_es`, `country_jp`, `country_fr`, `sb_continent`, `sb_iso_code`, `sb_country_name_native_lang`) VALUES
('Afghanistan', 1, 93, 1, 'af', 0, 'sele', 'Afghanistan', 'Afghanistan', 'Afghanistan', 'Afghanistan', 'Afghanistan', 'Asia', 'AF', ''),
('Albania', 2, 355, 1, 'al', 0, 'Albanian', 'Albania', 'Albania', 'Albania', 'Albania', 'Albania', 'Europe', 'AL', ''),
('Algeria', 3, 213, 1, 'dz', 0, 'Algerian', 'Algeria', 'Algeria', 'Algeria', 'Algeria', 'Algeria', 'Africa', 'DZ', ''),
('Andorra', 4, 376, 1, 'ad', 0, 'Andorran', 'Andorra', 'Andorra', 'Andorra', 'Andorra', 'Andorra', 'Europe', 'AD', ''),
('Angola', 5, 244, 1, 'ao', 0, 'Angola', 'Angola', 'Angola', 'Angola', 'Angola', 'Angola', 'Africa', 'AO', ''),
('Anguilla', 6, 264, 1, 'ai', 0, 'Anguillan', 'Anguilla', 'Anguilla', 'Anguilla', 'Anguilla', 'Anguilla', 'Asia', 'AI', ''),
('Antigua and Barbuda', 7, 268, 1, 'ag', 0, 'Antiguans, Barbudans', 'Antigua & Barbuda', 'Antigua & Barbuda', 'Antigua & Barbuda', 'Antigua & Barbuda', 'Antigua and Barbuda', 'North America', 'AG', ''),
('Argentina', 8, 54, 1, 'ar', 0, 'Argentine', 'Argentina', 'Argentina', 'Argentina', 'Argentina', 'Argentina', 'South America', 'AR', ''),
('Armenia', 9, 374, 1, 'am', 0, 'Armenian', 'Armenia', 'Armenia', 'Armenia', 'Armenia', 'Armenia', 'Europe', 'AM', ''),
('Austria', 10, 43, 1, 'at', 0, 'Austrians', 'Austria', 'Austria', 'Austria', 'Austria', 'Austria', 'Europe', 'AT', ''),
('Azerbaijan', 11, 994, 1, 'az', 0, 'Azeris', 'Azerbaijan', 'Azerbaijan', 'Azerbaijan', 'Azerbaijan', 'Azerbaijan', 'Europe', 'AZ', ''),
('Bahamas', 12, 242, 1, 'bs', 0, 'Bahamas', 'Bahamas', 'Bahamas', 'Bahamas', 'Bahamas', 'Bahamas', 'North America', 'BS', ''),
('Bahrain', 13, 973, 1, 'bh', 0, 'Bahraini', 'Bahrain', 'Bahrain', 'Bahrain', 'Bahrain', 'Bahrain', 'Asia', 'BH', ''),
('Bangladesh', 14, 880, 2, 'bd', 0, 'Bangladeshi', 'Bangladesh', 'Bangladesh', 'Bangladesh', 'Bangladesh', 'Bangladesh', 'Asia', 'BD', ''),
('Barbados', 15, 246, 2, 'bb', 0, 'Barbadian', 'Barbados', 'Barbados', 'Barbados', 'Barbados', 'Barbados', 'North America', 'BB', ''),
('Belarus', 16, 375, 2, 'by', 0, 'Belarus', 'Belarus', 'Belarus', 'Belarus', 'Belarus', 'Belarus', 'Europe', 'BY', ''),
('Belgium', 17, 32, 2, 'be', 0, 'Belgian', 'Belgium', 'Belgium', 'Belgium', 'Belgium', 'Belgium', 'Europe', 'BE', ''),
('Belize', 19, 501, 2, 'bz', 0, 'Belizean', 'Belize', 'Belize', 'Belize', 'Belize', 'Belize', 'North America', 'BZ', ''),
('Bermuda', 20, 440, 2, 'bm', 0, 'Bermudian', 'Bermuda', 'Bermuda', 'Bermuda', 'Bermuda', 'Bermuda', 'Asia', 'BM', ''),
('Bhutan', 21, 975, 2, 'bt', 0, 'Bhutanese', 'Bhutan', 'Bhutan', 'Bhutan', 'Bhutan', 'Bhutan', 'Asia', 'BT', ''),
('Bolivia', 22, 591, 2, 'bo', 0, 'Bolivian', 'Bolivia', 'Bolivia', 'Bolivia', 'Bolivia', 'Bolivia', 'South America', 'BO', ''),
('Bosnia Herzegovina', 23, 387, 2, 'ba', 0, 'Bosnian', 'Bosnia-Herzegovina', 'Bosnia-Herzegovina', 'Bosnia-Herzegovina', 'Bosnia-Herzegovina', 'Bosnia Herzegovina', 'Europe', 'BA', ''),
('Botswana', 24, 267, 2, 'bw', 0, 'Botswana', 'Botswana', 'Botswana', 'Botswana', 'Botswana', 'Botswana', 'Africa', 'BW', ''),
('Brazil', 25, 55, 2, 'br', 0, 'Brazilian', 'Brazil', 'Brazil', 'Brazil', 'Brazil', 'Brazil', 'South America', 'BR', ''),
('Brunei', 26, 673, 2, 'bn', 0, 'Brunei', 'Brunei', 'Brunei', 'Brunei', 'Brunei', 'Brunei', 'Asia', 'BN', ''),
('Bulgaria', 27, 359, 2, 'bg', 0, 'Bulgarian', 'Bulgaria', 'Bulgaria', 'Bulgaria', 'Bulgaria', 'Bulgaria', 'Europe', 'BG', ''),
('Burkina Faso', 28, 226, 2, 'bf', 0, 'Burkinabe', 'Burkina Faso', 'Burkina Faso', 'Burkina Faso', 'Burkina Faso', 'Burkina Faso', 'Africa', 'BF', ''),
('Burundi', 29, 257, 2, 'bi', 0, ' Burundian', 'Burundi', 'Burundi', 'Burundi', 'Burundi', 'Burundi', 'Africa', 'BI', ''),
('Cambodia', 30, 855, 2, 'kh', 0, 'Cambodian', 'Cambodia', 'Cambodia', 'Cambodia', 'Cambodia', 'Cambodia', 'Asia', 'KH', ''),
('Cameroon', 31, 237, 2, 'cm', 0, 'Cameroonian', 'Cameroon', 'Cameroon', 'Cameroon', 'Cameroon', 'Cameroon', 'Africa', 'CM', ''),
('Canada', 32, 1, 2, 'ca', 0, 'Canadian', 'Canada', 'Canada', 'Canada', 'Canada', 'Canada', 'North America', 'CA', ''),
('Cape Verde', 33, 238, 2, 'cv', 0, 'Cape Verdean', 'Cape Verde', 'Cape Verde', 'Cape Verde', 'Cape Verde', 'Cape Verde', 'Africa', 'CV', ''),
('Cayman Islands', 34, 344, 2, 'ky', 0, 'Caymanian', 'Cayman Islands', 'Cayman Islands', 'Cayman Islands', 'Cayman Islands', 'Cayman Islands', 'Asia', 'KY', ''),
('Central African Republic', 35, 236, 2, 'cf', 0, 'African', 'Central African Republic', 'Central African Republic', 'Central African Republic', 'Central African Republic', 'Central African Republic', 'Africa', 'CF', ''),
('Chad', 36, 235, 2, 'td', 0, 'Chadian', 'Chad', 'Chad', 'Chad', 'Chad', 'Chad', 'Africa', 'TD', ''),
('Chile', 37, 56, 2, 'cl', 0, 'Chilean', 'Chile', 'Chile', 'Chile', 'Chile', 'Chile', 'South America', 'CL', ''),
('China', 38, 86, 2, 'cn', 1, 'Chinese', 'China', 'China', 'China', 'China', 'China', 'Asia', 'CN', ''),
('Colombia', 39, 57, 2, 'co', 0, 'Colombian', 'Colombia', 'Colombia', 'Colombia', 'Colombia', 'Colombia', 'South America', 'CO', ''),
('Comoros', 40, 269, 2, 'km', 0, 'Comoran', 'Comoros', 'Comoros', 'Comoros', 'Comoros', 'Comoros', 'Asia', 'KM', ''),
('Congo', 41, 242, 2, 'cg', 0, 'Kongo', 'Congo', 'Congo', 'Congo', 'Congo', 'Congo', 'Africa', 'CG', ''),
('Congo (DRC)', 42, 243, 2, 'cd', 0, 'Congolese', 'Congo (DRC)', 'Congo (DRC)', 'Congo (DRC)', 'Congo (DRC)', 'Congo (DRC)', 'Asia', 'CD', ''),
('Cook Islands', 43, 682, 2, 'ck', 0, 'Cook Islander', 'Cook Islands', 'Cook Islands', 'Cook Islands', 'Cook Islands', 'Cook Islands', 'Australia and Oceania', 'CK', ''),
('Costa Rica', 44, 506, 2, 'cr', 0, 'Costa Rican', 'Costa Rica', 'Costa Rica', 'Costa Rica', 'Costa Rica', 'Costa Rica', 'North America', 'CR', ''),
('Cote d\'Ivoire', 45, 225, 2, 'ci', 0, 'Ivorian', 'Cote d\'Ivoire', 'Cote d\'Ivoire', 'Cote d\'Ivoire', 'Cote d\'Ivoire', 'Cote d\'Ivoire', 'Asia', 'CI', ''),
('Croatia', 46, 385, 2, 'hr', 0, 'Croatian', 'Croatia', 'Croatia', 'Croatia', 'Croatia', 'Croatia', 'Europe', 'HR', ''),
('Cuba', 47, 53, 2, 'cu', 0, 'Cuban', 'Cuba', 'Cuba', 'Cuba', 'Cuba', 'Cuba', 'North America', 'CU', ''),
('Cyprus', 48, 357, 2, 'cy', 0, 'Cypriot', 'Cyprus', 'Cyprus', 'Cyprus', 'Cyprus', 'Cyprus', 'Europe', 'CY', ''),
('Czech Republic', 49, 420, 2, 'cz', 0, 'Czech', 'Czech Republic', 'Czech Republic', 'Czech Republic', 'Czech Republic', 'Czech Republic', 'Europe', 'CZ', ''),
('Denmark', 50, 45, 2, 'dk', 0, 'Danish', 'Denmark', 'Denmark', 'Denmark', 'Denmark', 'Denmark', 'Europe', 'DK', ''),
('Djibouti', 51, 253, 2, 'dj', 0, 'Djibouti', 'Djibouti', 'Djibouti', 'Djibouti', 'Djibouti', 'Djibouti', 'Africa', 'DJ', ''),
('Dominica', 52, 766, 2, 'dm', 0, 'Dominican', 'Dominica', 'Dominica', 'Dominica', 'Dominica', 'Dominica', 'North America', 'DM', ''),
('Dominican Republic', 53, 809, 2, 'do', 0, 'Dominican', 'Dominican Republic', 'Dominican Republic', 'Dominican Republic', 'Dominican Republic', 'Dominican Republic', 'North America', 'DO', ''),
('East Timor', 54, 670, 2, 'tp', 0, 'East Timorese', 'East Timor', 'East Timor', 'East Timor', 'East Timor', 'East Timor', 'Asia', 'TL', ''),
('Ecuador', 55, 593, 2, 'ec', 0, 'Ecuadorean', 'Ecuador', 'Ecuador', 'Ecuador', 'Ecuador', 'Ecuador', 'South America', 'EC', ''),
('Egypt', 56, 20, 2, 'eg', 0, 'Egyptian', 'Egypt', 'Egypt', 'Egypt', 'Egypt', 'Egypt', 'Africa', 'EG', ''),
('El Salvador', 57, 503, 2, 'sv', 0, 'Salvadoran', 'El Salvador', 'El Salvador', 'El Salvador', 'El Salvador', 'El Salvador', 'North America', 'SV', ''),
('Equatorial Guinea', 58, 240, 2, 'gq', 0, 'Equatoguinean', 'Equatorial Guinea', 'Equatorial Guinea', 'Equatorial Guinea', 'Equatorial Guinea', 'Equatorial Guinea', 'Africa', 'GQ', ''),
('Eritrea', 59, 291, 2, 'er', 0, 'Eritrean', 'Eritrea', 'Eritrea', 'Eritrea', 'Eritrea', 'Eritrea', 'Africa', 'ER', ''),
('Estonia', 60, 372, 2, 'ee', 0, 'Estonian', 'Estonia', 'Estonia', 'Estonia', 'Estonia', 'Estonia', 'Europe', 'EE', ''),
('Ethiopia', 61, 251, 2, 'et', 0, 'Ethiopian', 'Ethiopia', 'Ethiopia', 'Ethiopia', 'Ethiopia', 'Ethiopia', 'Africa', 'ET', ''),
('Falkland Islands', 62, 500, 2, 'fk', 0, 'Falkland Islander', 'Falkland Islands', 'Falkland Islands', 'Falkland Islands', 'Falkland Islands', 'Falkland Islands', 'South America', 'FK', ''),
('Faroe Islands', 63, 298, 3, 'fo', 0, 'Faroese', 'Faroe Islands', 'Faroe Islands', 'Faroe Islands', 'Faroe Islands', 'Faroe Islands', 'Asia', 'FO', ''),
('Fiji', 64, 679, 3, 'fj', 0, 'Fijian', 'Fiji', 'Fiji', 'Fiji', 'Fiji', 'Fiji', 'Australia and Oceania', 'FJ', ''),
('Finland', 65, 358, 3, 'fi', 0, 'Finnish', 'Finland', 'Finland', 'Finland', 'Finland', 'Finland', 'Europe', 'FI', ''),
('France', 66, 33, 3, 'fr', 0, 'French', 'France', 'France', 'France', 'France', 'France', 'Europe', 'FR', ''),
('French Guiana', 67, 594, 3, 'gf', 0, 'French Guianese', 'French Guiana', 'French Guiana', 'French Guiana', 'French Guiana', 'French Guiana', 'Asia', 'GF', ''),
('French Polynesia', 68, 689, 3, 'pf', 0, 'French Polynesian', 'French Polynesia', 'French Polynesia', 'French Polynesia', 'French Polynesia', 'French Polynesia', 'Australia and Oceania', 'PF', ''),
('Gabon', 69, 241, 3, 'ga', 0, 'Gabonese', 'Gabon', 'Gabon', 'Gabon', 'Gabon', 'Gabon', 'Africa', 'GA', ''),
('Gambia', 70, 220, 3, 'gm', 0, 'Gambian', 'Gambia', 'Gambia', 'Gambia', 'Gambia', 'Gambia', 'Africa', 'GM', ''),
('Georgia', 71, 995, 3, 'ge', 0, 'Georgian', 'Georgia', 'Georgia', 'Georgia', 'Georgia', 'Georgia', 'Europe', 'GE', ''),
('Germany', 72, 49, 3, 'de', 1, 'German', 'Germany', 'Germany', 'Germany', 'Germany', 'Germany', 'Europe', 'DE', ''),
('Ghana', 73, 233, 3, 'gh', 0, 'Ghanaian', 'Ghana', 'Ghana', 'Ghana', 'Ghana', 'Ghana', 'Africa', 'GH', ''),
('Gibraltar', 74, 350, 3, 'gi', 0, 'Gibraltarian', 'Gibraltar', 'Gibraltar', 'Gibraltar', 'Gibraltar', 'Gibraltar', 'Asia', 'GI', ''),
('Greece', 75, 30, 3, 'gr', 0, 'Greek', 'Greece', 'Greece', 'Greece', 'Greece', 'Greece', 'Europe', 'GR', ''),
('Greenland', 76, 299, 3, 'gl', 0, 'Greenlandic', 'Greenland', 'Greenland', 'Greenland', 'Greenland', 'Greenland', 'Asia', 'GL', ''),
('Grenada', 77, 472, 3, 'gd', 0, 'Grenadian', 'Grenada', 'Grenada', 'Grenada', 'Grenada', 'Grenada', 'North America', 'GD', ''),
('Guadeloupe', 78, 590, 3, 'gp', 0, 'Guadeloupean', 'Guadeloupe', 'Guadeloupe', 'Guadeloupe', 'Guadeloupe', 'Guadeloupe', 'Asia', 'GP', ''),
('Guam', 79, 671, 3, 'gu', 0, 'Guamanian', 'Guam', 'Guam', 'Guam', 'Guam', 'Guam', 'Australia and Oceania', 'GU', ''),
('Guatemala', 80, 502, 3, 'gt', 0, 'Guatemalan', 'Guatemala', 'Guatemala', 'Guatemala', 'Guatemala', 'Guatemala', 'North America', 'GT', ''),
('Guinea', 81, 224, 3, 'gn', 0, 'Guinean', 'Guinea', 'Guinea', 'Guinea', 'Guinea', 'Guinea', 'Africa', 'GN', ''),
('Guinea-Bissau', 82, 245, 3, 'gw', 0, 'Bissauan', 'Guinea-Bissau', 'Guinea-Bissau', 'Guinea-Bissau', 'Guinea-Bissau', 'Guinea-Bissau', 'Asia', 'GW', ''),
('Guyana', 83, 592, 3, 'gy', 0, 'Guyanese', 'Guyana', 'Guyana', 'Guyana', 'Guyana', 'Guyana', 'South America', 'GY', ''),
('Haiti', 84, 509, 3, 'ht', 0, 'Haitian', 'Haiti', 'Haiti', 'Haiti', 'Haiti', 'Haiti', 'North America', 'HT', ''),
('Honduras', 85, 504, 3, 'hn', 0, 'Honduran', 'Honduras', 'Honduras', 'Honduras', 'Honduras', 'Honduras', 'North America', 'HN', ''),
('Hong Kong', 86, 852, 3, 'hk', 1, 'Hongkonger', 'Hong Kong SAR', 'Hong Kong SAR', 'Hong Kong SAR', 'Hong Kong SAR', 'Hong Kong', 'Asia', 'HK', ''),
('Hungary', 87, 36, 3, 'hu', 0, 'Hungarian', 'Hungary', 'Hungary', 'Hungary', 'Hungary', 'Hungary', 'Europe', 'HU', ''),
('Iceland', 88, 354, 3, 'is', 0, 'Icelander', 'Iceland', 'Iceland', 'Iceland', 'Iceland', 'Iceland', 'Europe', 'IS', ''),
('India', 89, 91, 3, 'in', 1, 'Indian', 'India', 'India', 'India', 'India', 'India', 'Asia', 'IN', ''),
('Indonesia', 90, 62, 3, 'id', 1, 'Indonesian', 'Indonesia', 'Indonesia', 'Indonesia', 'Indonesia', 'Indonesia', 'Asia', 'ID', ''),
('Iran', 91, 98, 3, 'ir', 0, 'Iranian', 'Iran', 'Iran', 'Iran', 'Iran', 'Iran', 'Asia', 'IR', ''),
('Iraq', 92, 964, 3, 'iq', 0, 'Iraqi', 'Iraq', 'Iraq', 'Iraq', 'Iraq', 'Iraq', 'Asia', 'IQ', ''),
('Ireland', 93, 353, 3, 'ie', 0, 'Irish', 'Ireland', 'Ireland', 'Ireland', 'Ireland', 'Ireland', 'Europe', 'IE', ''),
('Israel', 94, 972, 3, 'il', 0, 'Israeli', 'Israel', 'Israel', 'Israel', 'Israel', 'Israel', 'Asia', 'IL', ''),
('Italy', 95, 39, 3, 'it', 1, 'Italian', 'Italy', 'Italy', 'Italy', 'Italy', 'Italy', 'Europe', 'IT', ''),
('Jamaica', 96, 875, 3, 'jm', 0, 'Jamaican', 'Jamaica', 'Jamaica', 'Jamaica', 'Jamaica', 'Jamaica', 'North America', 'JM', ''),
('Japan', 97, 81, 3, 'jp', 0, 'Japanese', 'Japan', 'Japan', 'Japan', 'Japan', 'Japan', 'Asia', 'JP', ''),
('Jordan', 98, 962, 3, 'jo', 0, 'Jordanian', 'Jordan', 'Jordan', 'Jordan', 'Jordan', 'Jordan', 'Asia', 'JO', ''),
('Kazakhstan', 99, 7, 3, 'kz', 0, 'Kazakhstani', 'Kazakhstan', 'Kazakhstan', 'Kazakhstan', 'Kazakhstan', 'Kazakhstan', 'Asia', 'KZ', ''),
('Kenya', 100, 254, 3, 'ke', 0, 'Kenyan', 'Kenya', 'Kenya', 'Kenya', 'Kenya', 'Kenya', 'Africa', 'KE', ''),
('Kiribati', 101, 686, 3, 'ki', 0, 'Kiribatian', 'Kiribati', 'Kiribati', 'Kiribati', 'Kiribati', 'Kiribati', 'Australia and Oceania', 'KI', ''),
('South Korea', 102, 82, 3, 'kr', 1, 'Korean', 'Korea', 'Korea', 'Korea', 'Korea', 'South Korea', 'Asia', 'KR', ''),
('Kuwait', 103, 965, 3, 'kw', 0, 'Kuwait', 'Kuwait', 'Kuwait', 'Kuwait', 'Kuwait', 'Kuwait', 'Asia', 'KW', ''),
('Kyrgyzstan', 104, 996, 3, 'kg', 0, 'Kyrgyz', 'Kyrgyzstan', 'Kyrgyzstan', 'Kyrgyzstan', 'Kyrgyzstan', 'Kyrgyzstan', 'Asia', 'KG', ''),
('Laos', 105, 856, 3, 'la', 0, 'Laotian', 'Laos', 'Laos', 'Laos', 'Laos', 'Laos', 'Asia', 'LA', ''),
('Latvia', 106, 371, 3, 'lv', 0, 'Latvian', 'Latvia', 'Latvia', 'Latvia', 'Latvia', 'Latvia', 'Europe', 'LV', ''),
('Lebanon', 107, 961, 3, 'lb', 0, 'Lebanese', 'Lebanon', 'Lebanon', 'Lebanon', 'Lebanon', 'Lebanon', 'Asia', 'LB', ''),
('Lesotho', 108, 266, 3, 'ls', 0, 'Basotho', 'Lesotho', 'Lesotho', 'Lesotho', 'Lesotho', 'Lesotho', 'Africa', 'LS', ''),
('Liberia', 109, 231, 3, 'lr', 0, 'Liberian', 'Liberia', 'Liberia', 'Liberia', 'Liberia', 'Liberia', 'Africa', 'LR', ''),
('Libya', 110, 218, 3, 'ly', 0, 'Libyan', 'Libya', 'Libya', 'Libya', 'Libya', 'Libya', 'Africa', 'LY', ''),
('Liechtenstein', 111, 423, 3, 'li', 0, 'Liechtensteiner', 'Liechtenstein', 'Liechtenstein', 'Liechtenstein', 'Liechtenstein', 'Liechtenstein', 'Europe', 'LI', ''),
('Lithuania', 112, 370, 3, 'lt', 0, 'Lithuanian', 'Lithuania', 'Lithuania', 'Lithuania', 'Lithuania', 'Lithuania', 'Europe', 'LT', ''),
('Luxembourg', 113, 352, 4, 'lu', 0, 'Luxembourger', 'Luxembourg', 'Luxembourg', 'Luxembourg', 'Luxembourg', 'Luxembourg', 'Europe', 'LU', ''),
('Macao SAR', 114, 853, 4, 'mo', 0, 'Macanese', 'Macao SAR', 'Macao SAR', 'Macao SAR', 'Macao SAR', 'Macao SAR', 'Asia', 'MO', ''),
('Macedonia', 115, 389, 4, 'mk', 0, 'Macedonian', 'Macedonia', 'Macedonia', 'Macedonia', 'Macedonia', 'Macedonia', 'Europe', 'MK', ''),
('Madagascar', 116, 261, 4, 'mg', 0, 'Malagasy', 'Madagascar', 'Madagascar', 'Madagascar', 'Madagascar', 'Madagascar', 'Africa', 'MG', ''),
('Malawi', 117, 265, 4, 'mw', 0, 'Malawian', 'Malawi', 'Malawi', 'Malawi', 'Malawi', 'Malawi', 'Africa', 'MW', ''),
('Malaysia', 118, 60, 4, 'my', 1, 'Malaysian', 'Malaysia', 'Malaysia', 'Malaysia', 'Malaysia', 'Malaysia', 'Asia', 'MY', ''),
('Maldives', 119, 960, 4, 'mv', 0, 'Maldivian', 'Maldives', 'Maldives', 'Maldives', 'Maldives', 'Maldives', 'Asia', 'MV', ''),
('Mali', 120, 223, 4, 'ml', 0, 'Malian', 'Mali', 'Mali', 'Mali', 'Mali', 'Mali', 'Africa', 'ML', ''),
('Malta', 121, 356, 4, 'mt', 0, 'Maltese', 'Malta', 'Malta', 'Malta', 'Malta', 'Malta', 'Europe', 'MT', ''),
('Martinique', 122, 596, 4, 'mq', 0, 'French', 'Martinique', 'Martinique', 'Martinique', 'Martinique', 'Martinique', 'Asia', 'MQ', ''),
('Mauritania', 123, 222, 4, 'mr', 0, 'Mauritanian', 'Mauritania', 'Mauritania', 'Mauritania', 'Mauritania', 'Mauritania', 'Africa', 'MR', ''),
('Mauritius', 124, 230, 4, 'mu', 0, 'Mauritian', 'Mauritius', 'Mauritius', 'Mauritius', 'Mauritius', 'Mauritius', 'Africa', 'MU', ''),
('Mayotte', 125, 262, 4, 'yt', 0, 'Mahoran', 'Mayotte', 'Mayotte', 'Mayotte', 'Mayotte', 'Mayotte', 'Asia', 'YT', ''),
('Mexico', 126, 52, 4, 'mx', 0, 'Mexican', 'Mexico', 'Mexico', 'Mexico', 'Mexico', 'Mexico', 'North America', 'MX', ''),
('Micronesia', 127, 691, 4, '', 0, 'Micronesian', 'Micronesia', 'Micronesia', 'Micronesia', 'Micronesia', 'Micronesia', 'Australia and Oceania', 'FM', ''),
('Moldova', 128, 373, 4, 'md', 0, 'Moldovan', 'Moldova', 'Moldova', 'Moldova', 'Moldova', 'Moldova', 'Europe', 'MD', ''),
('Monaco', 129, 377, 4, 'mc', 0, 'Monacan', 'Monaco', 'Monaco', 'Monaco', 'Monaco', 'Monaco', 'Europe', 'MC', ''),
('Mongolia', 130, 976, 4, 'mn', 0, 'Mongolian', 'Mongolia', 'Mongolia', 'Mongolia', 'Mongolia', 'Mongolia', 'Asia', 'MN', ''),
('Montserrat', 131, 663, 4, 'ms', 0, 'Montserratian', 'Montserrat', 'Montserrat', 'Montserrat', 'Montserrat', 'Montserrat', 'Asia', 'MS', ''),
('Morocco', 132, 212, 4, 'ma', 0, 'Moroccan', 'Morocco', 'Morocco', 'Morocco', 'Morocco', 'Morocco', 'Africa', 'MA', ''),
('Mozambique', 133, 258, 4, 'mz', 0, 'Mozambican', 'Mozambique', 'Mozambique', 'Mozambique', 'Mozambique', 'Mozambique', 'Africa', 'MZ', ''),
('Myanmar', 134, 95, 4, 'mm', 0, 'Burmese', 'Myanmar', 'Myanmar', 'Myanmar', 'Myanmar', 'Myanmar', 'Asia', 'MM', ''),
('Namibia', 135, 264, 4, 'na', 0, 'Namibian', 'Namibia', 'Namibia', 'Namibia', 'Namibia', 'Namibia', 'Africa', 'NA', ''),
('Nauru', 136, 674, 4, 'nr', 0, 'Nauruan', 'Nauru', 'Nauru', 'Nauru', 'Nauru', 'Nauru', 'Australia and Oceania', 'NR', ''),
('Nepal', 137, 977, 4, 'np', 0, 'Nepali', 'Nepal', 'Nepal', 'Nepal', 'Nepal', 'Nepal', 'Asia', 'NP', ''),
('Netherlands', 138, 31, 4, 'nl', 0, 'Dutch', 'Netherlands', 'Netherlands', 'Netherlands', 'Netherlands', 'Netherlands', 'Europe', 'NL', ''),
('Netherlands Antilles', 139, 599, 4, 'an', 0, 'Dutch Antillean', 'Netherlands Antilles', 'Netherlands Antilles', 'Netherlands Antilles', 'Netherlands Antilles', 'Netherlands Antilles', 'Asia', 'AN', ''),
('New Caledonia', 140, 687, 4, 'nc', 0, 'New Caledonian', 'New Caledonia', 'New Caledonia', 'New Caledonia', 'New Caledonia', 'New Caledonia', 'Australia and Oceania', 'NC', ''),
('New Zealand', 141, 64, 4, 'nz', 0, 'Kiwi', 'New Zealand', 'New Zealand', 'New Zealand', 'New Zealand', 'New Zealand', 'Australia and Oceania', 'NZ', ''),
('Nicaragua', 142, 505, 4, 'ni', 0, 'Nicaraguan', 'Nicaragua', 'Nicaragua', 'Nicaragua', 'Nicaragua', 'Nicaragua', 'North America', 'NI', ''),
('Niger', 143, 227, 4, 'ne', 0, 'Nigerien', 'Niger', 'Niger', 'Niger', 'Niger', 'Niger', 'Africa', 'NE', ''),
('Nigeria', 144, 234, 4, 'ng', 0, 'Nigerian', 'Nigeria', 'Nigeria', 'Nigeria', 'Nigeria', 'Nigeria', 'Africa', 'NG', ''),
('Niue', 145, 683, 4, 'nu', 0, 'Niuean', 'Niue', 'Niue', 'Niue', 'Niue', 'Niue', 'Australia and Oceania', 'NU', ''),
('Norfolk Island', 146, 672, 4, 'nf', 0, 'Norfolk Islander', 'Norfolk Island', 'Norfolk Island', 'Norfolk Island', 'Norfolk Island', 'Norfolk Island', 'Australia and Oceania', 'NF', ''),
('North Korea', 147, 850, 4, 'kp', 0, 'North Korean', 'North Korea', 'North Korea', 'North Korea', 'North Korea', 'North Korea', 'Asia', 'KP', ''),
('Norway', 148, 47, 4, 'no', 0, 'Norwegian', 'Norway', 'Norway', 'Norway', 'Norway', 'Norway', 'Europe', 'NO', ''),
('Oman', 149, 968, 4, 'om', 0, 'Omani', 'Oman', 'Oman', 'Oman', 'Oman', 'Oman', 'Asia', 'OM', ''),
('Pakistan', 150, 92, 4, 'pk', 1, 'Pakistani', 'Pakistan', 'Pakistan', 'Pakistan', 'Pakistan', 'Pakistan', 'Asia', 'PK', ''),
('Panama', 151, 507, 4, 'pa', 0, 'Panamanian', 'Panama', 'Panama', 'Panama', 'Panama', 'Panama', 'North America', 'PA', ''),
('Papua New Guinea', 152, 675, 4, 'pg', 0, 'Papua New Guinean', 'Papua New Guinea', 'Papua New Guinea', 'Papua New Guinea', 'Papua New Guinea', 'Papua New Guinea', 'Australia and Oceania', 'PG', ''),
('Paraguay', 153, 595, 4, 'py', 0, 'Paraguayan', 'Paraguay', 'Paraguay', 'Paraguay', 'Paraguay', 'Paraguay', 'South America', 'PY', ''),
('Peru', 154, 51, 4, 'pe', 0, 'Peruvian', 'Peru', 'Peru', 'Peru', 'Peru', 'Peru', 'South America', 'PE', ''),
('Philippines', 155, 63, 4, 'ph', 0, 'Filipino', 'Philippines', 'Philippines', 'Philippines', 'Philippines', 'Philippines', 'Asia', 'PH', ''),
('Pitcairn Islands', 156, 872, 4, '', 0, 'Pitcairn Islanders', 'Pitcairn Islands', 'Pitcairn Islands', 'Pitcairn Islands', 'Pitcairn Islands', 'Pitcairn Islands', 'Asia', 'PN', ''),
('Poland', 157, 48, 4, 'pl', 0, 'Polish', 'Poland', 'Poland', 'Poland', 'Poland', 'Poland', 'Europe', 'PL', ''),
('Portugal', 158, 351, 4, 'pt', 0, 'Portuguese', 'Portugal', 'Portugal', 'Portugal', 'Portugal', 'Portugal', 'Europe', 'PT', ''),
('Puerto Rico', 159, 787, 4, 'pr', 0, 'Puerto Ricans', 'Puerto Rico', 'Puerto Rico', 'Puerto Rico', 'Puerto Rico', 'Puerto Rico', 'Asia', 'PR', ''),
('Qatar', 160, 974, 4, 'qa', 0, 'Qatari', 'Qatar', 'Qatar', 'Qatar', 'Qatar', 'Qatar', 'Asia', 'QA', ''),
('Reunion', 161, 262, 4, 're', 0, 'Reunionese', 'Reunion', 'Reunion', 'Reunion', 'Reunion', 'Reunion', 'Africa', 'RE', ''),
('Romania', 162, 40, 4, 'ro', 0, 'Romanian', 'Romania', 'Romania', 'Romania', 'Romania', 'Romania', 'Europe', 'RO', ''),
('Russia', 163, 7, 5, 'ru', 0, 'Russian', 'Russia', 'Russia', 'Russia', 'Russia', 'Russia', 'Asia', 'RU', ''),
('Rwanda', 164, 250, 5, 'rw', 0, 'Rwandan', 'Rwanda', 'Rwanda', 'Rwanda', 'Rwanda', 'Rwanda', 'Africa', 'RW', ''),
('Samoa', 165, 685, 5, 'ws', 0, 'Samoan', 'Samoa', 'Samoa', 'Samoa', 'Samoa', 'Samoa', 'Australia and Oceania', 'WS', ''),
('San Marino', 166, 378, 5, 'sm', 0, 'Sammarinese', 'San Marino', 'San Marino', 'San Marino', 'San Marino', 'San Marino', 'Europe', 'SM', ''),
('Sao Tome and Principe', 167, 239, 5, 'st', 0, 'Sao Tomean', 'Sao Tome and Principe', 'Sao Tome and Principe', 'Sao Tome and Principe', 'Sao Tome and Principe', 'Sao Tome and Principe', 'Asia', 'ST', ''),
('Saudi Arabia', 168, 966, 5, 'sa', 1, 'Saudi Arabian', 'Saudi Arabia', 'Saudi Arabia', 'Saudi Arabia', 'Saudi Arabia', 'Saudi Arabia', 'Asia', 'SA', ''),
('Senegal', 169, 221, 5, 'sn', 0, 'Senegal', 'Senegal', 'Senegal', 'Senegal', 'Senegal', 'Senegal', 'Africa', 'SN', ''),
('Serbia', 170, 381, 5, 'cs', 0, 'Serbian', 'Serbia', 'Serbia', 'Serbia', 'Serbia', 'Serbia', 'Europe', 'CS', ''),
('Seychelles', 171, 248, 5, 'sc', 0, 'Seychellois', 'Seychelles', 'Seychelles', 'Seychelles', 'Seychelles', 'Seychelles', 'Africa', 'SC', ''),
('Sierra Leone', 172, 232, 5, 'sl', 0, 'Sierra Leonean', 'Sierra Leone', 'Sierra Leone', 'Sierra Leone', 'Sierra Leone', 'Sierra Leone', 'Africa', 'SL', ''),
('Singapore', 173, 65, 5, 'sg', 1, 'Singapore', 'Singapore', 'Singapore', 'Singapore', 'Singapore', 'Singapore', 'Asia', 'SG', ''),
('Slovakia', 174, 421, 5, 'sk', 0, 'Slovakian', 'Slovakia', 'Slovakia', 'Slovakia', 'Slovakia', 'Slovakia', 'Europe', 'SK', ''),
('Slovenia', 175, 386, 5, 'si', 0, 'Slovenian', 'Slovenia', 'Slovenia', 'Slovenia', 'Slovenia', 'Slovenia', 'Europe', 'SI', ''),
('Solomon Islands', 176, 677, 5, 'sb', 0, 'Solomon Islander', 'Solomon Islands', 'Solomon Islands', 'Solomon Islands', 'Solomon Islands', 'Solomon Islands', 'Australia and Oceania', 'SB', ''),
('Somalia', 177, 252, 5, 'so', 0, 'Somali', 'Somalia', 'Somalia', 'Somalia', 'Somalia', 'Somalia', 'Africa', 'SO', ''),
('South Africa', 178, 27, 6, 'za', 0, 'South African', 'South Africa', 'South Africa', 'South Africa', 'South Africa', 'South Africa', 'Africa', 'ZA', ''),
('Spain', 179, 34, 6, 'es', 0, 'Spanish', 'Spain', 'Spain', 'Spain', 'Spain', 'Spain', 'Europe', 'ES', ''),
('Sri Lanka', 180, 94, 6, 'lk', 0, 'Sri Lankan', 'Sri Lanka', 'Sri Lanka', 'Sri Lanka', 'Sri Lanka', 'Sri Lanka', 'Asia', 'LK', ''),
('St. Helena', 181, 290, 6, '', 0, 'St. Helenians', 'St. Helena', 'St. Helena', 'St. Helena', 'St. Helena', 'St. Helena', 'Asia', 'SH', ''),
('St. Kitts and Nevis', 182, 868, 6, 'kn', 0, 'Kittian and Nevisian', 'St. Kitts and Nevis', 'St. Kitts and Nevis', 'St. Kitts and Nevis', 'St. Kitts and Nevis', 'St. Kitts and Nevis', 'North America', 'KN', ''),
('St. Lucia', 183, 757, 6, 'lc', 0, 'Saint Lucian', 'St. Lucia', 'St. Lucia', 'St. Lucia', 'St. Lucia', 'St. Lucia', 'North America', 'LC', ''),
('St. Pierre and Miquelon', 184, 508, 6, '', 0, '', 'St. Pierre and Miquelon', 'St. Pierre and Miquelon', 'St. Pierre and Miquelon', 'St. Pierre and Miquelon', 'St. Pierre and Miquelon', 'Asia', 'PM', ''),
('St. Vincent', 185, 783, 6, 'vc', 0, 'Vincentian', 'St. Vincent', 'St. Vincent', 'St. Vincent', 'St. Vincent', 'St. Vincent', 'Asia', 'VC', ''),
('Sudan', 186, 249, 6, 'sd', 0, 'Sudanese', 'Sudan', 'Sudan', 'Sudan', 'Sudan', 'Sudan', 'Africa', 'SD', ''),
('Suriname', 187, 597, 6, 'sr', 0, 'Surinamer', 'Suriname', 'Suriname', 'Suriname', 'Suriname', 'Suriname', 'South America', 'SR', ''),
('Swaziland', 188, 268, 6, 'sz', 0, 'Swazi', 'Swaziland', 'Swaziland', 'Swaziland', 'Swaziland', 'Swaziland', 'Africa', 'SZ', ''),
('Sweden', 189, 46, 6, 'se', 0, 'Swedish', 'Sweden', 'Sweden', 'Sweden', 'Sweden', 'Sweden', 'Europe', 'SE', ''),
('Switzerland', 190, 41, 6, 'ch', 0, 'Swiss', 'Switzerland', 'Switzerland', 'Switzerland', 'Switzerland', 'Switzerland', 'Europe', 'CH', ''),
('Syria', 191, 963, 6, 'sy', 0, 'Syrian', 'Syria', 'Syria', 'Syria', 'Syria', 'Syria', 'Asia', 'SY', ''),
('Taiwan', 192, 886, 6, 'tw', 1, 'Taiwanese', 'Taiwan', 'Taiwan', 'Taiwan', 'Taiwan', 'Taiwan', 'Asia', 'TW', ''),
('Tajikistan', 193, 992, 6, 'tj', 0, 'Tajik', 'Tajikistan', 'Tajikistan', 'Tajikistan', 'Tajikistan', 'Tajikistan', 'Asia', 'TJ', ''),
('Tanzania', 194, 255, 6, 'tz', 0, 'Tanzanian', 'Tanzania', 'Tanzania', 'Tanzania', 'Tanzania', 'Tanzania', 'Africa', 'TZ', ''),
('Thailand', 195, 66, 6, 'th', 1, 'Thai', 'Thailand', 'Thailand', 'Thailand', 'Thailand', 'Thailand', 'Asia', 'TH', ''),
('Togo', 196, 228, 6, 'tg', 0, 'Togolese', 'Togo', 'Togo', 'Togo', 'Togo', 'Togo', 'Africa', 'TG', ''),
('Tokelau', 197, 690, 6, 'tk', 0, 'Tokelauan', 'Tokelau', 'Tokelau', 'Tokelau', 'Tokelau', 'Tokelau', 'Australia and Oceania', 'TK', ''),
('Tonga', 198, 676, 6, 'to', 0, 'Tongan', 'Tonga', 'Tonga', 'Tonga', 'Tonga', 'Tonga', 'Australia and Oceania', 'TO', ''),
('Trinidad and Tobago', 199, 867, 6, 'tt', 0, 'Trinidadian, Tobagonian', 'Trinidad and Tobago', 'Trinidad and Tobago', 'Trinidad and Tobago', 'Trinidad and Tobago', 'Trinidad and Tobago', 'North America', 'TT', ''),
('Tunisia', 200, 216, 6, 'tn', 0, 'Tunisian', 'Tunisia', 'Tunisia', 'Tunisia', 'Tunisia', 'Tunisia', 'Africa', 'TN', ''),
('Turkey', 201, 90, 6, 'tr', 1, 'Turkish', 'Turkey', 'Turkey', 'Turkey', 'Turkey', 'Turkey', 'Europe', 'TR', ''),
('Turkmenistan', 202, 993, 6, 'tm', 0, 'Turkmen', 'Turkmenistan', 'Turkmenistan', 'Turkmenistan', 'Turkmenistan', 'Turkmenistan', 'Asia', 'TM', ''),
('Turks and Caicos Islands', 203, 648, 6, 'tc', 0, '', 'Turks and Caicos Islands', 'Turks and Caicos Islands', 'Turks and Caicos Islands', 'Turks and Caicos Islands', 'Turks and Caicos Islands', 'Asia', 'TC', ''),
('Tuvalu', 204, 688, 6, 'tv', 0, 'Tuvaluan', 'Tuvalu', 'Tuvalu', 'Tuvalu', 'Tuvalu', 'Tuvalu', 'Australia and Oceania', 'TV', ''),
('Uganda', 205, 256, 6, 'ug', 0, 'Ugandan', 'Uganda', 'Uganda', 'Uganda', 'Uganda', 'Uganda', 'Africa', 'UG', ''),
('Ukraine', 206, 380, 6, 'ua', 0, 'Ukrainian', 'Ukraine', 'Ukraine', 'Ukraine', 'Ukraine', 'Ukraine', 'Europe', 'UA', ''),
('UAE', 207, 971, 6, 'ae', 0, 'United Arab Emirates', 'UAE', 'UAE', 'UAE', 'UAE', 'UAE', 'Asia', 'AE', ''),
('UK', 208, 44, 6, 'uk', 1, 'United Kingdom', 'UK', 'UK', 'UK', 'UK', 'UK', 'Europe', 'GB', ''),
('Uruguay', 209, 598, 6, 'uy', 0, 'Uruguayan', 'Uruguay', 'Uruguay', 'Uruguay', 'Uruguay', 'Uruguay', 'South America', 'UY', ''),
('Uzbekistan', 211, 998, 6, 'uz', 0, 'Uzbekistani', 'Uzbekistan', 'Uzbekistan', 'Uzbekistan', 'Uzbekistan', 'Uzbekistan', 'Asia', 'UZ', ''),
('Vanuatu', 212, 678, 6, 'vu', 0, 'Vanuatu', 'Vanuatu', 'Vanuatu', 'Vanuatu', 'Vanuatu', 'Vanuatu', 'Asia', 'VU', ''),
('Venezuela', 213, 58, 6, 've', 0, 'Venezuelan', 'Venezuela', 'Venezuela', 'Venezuela', 'Venezuela', 'Venezuela', 'South America', 'VE', ''),
('Vietnam', 214, 84, 6, 'vn', 0, 'Vietnamese', 'Vietnam', 'Vietnam', 'Vietnam', 'Vietnam', 'Vietnam', 'Asia', 'VN', ''),
('US Virgin Islands', 215, 339, 6, 'vi', 0, 'Virgin Islanders', 'Virgin Islands', 'Virgin Islands', 'Virgin Islands', 'Virgin Islands', 'US Virgin Islands', 'Asia', 'VI', ''),
('British Virgin Islands', 216, 283, 6, 'vg', 0, 'Virgin Islanders', 'Virgin Islands (British)', 'Virgin Islands (British)', 'Virgin Islands (British)', 'Virgin Islands (British)', 'British Virgin Islands', 'Asia', 'VG', ''),
('Wallis and Futuna', 217, 681, 6, 'wf', 0, 'Wallisian, Futunan', 'Wallis and Futuna', 'Wallis and Futuna', 'Wallis and Futuna', 'Wallis and Futuna', 'Wallis and Futuna', 'Australia and Oceania', 'WF', ''),
('Yemen', 218, 967, 6, 'ye', 0, 'Yemeni', 'Yemen', 'Yemen', 'Yemen', 'Yemen', 'Yemen', 'Asia', 'YE', ''),
('Yugoslavia', 219, 381, 6, 'yu', 0, 'Yugoslavs', 'Yugoslavia', 'Yugoslavia', 'Yugoslavia', 'Yugoslavia', 'Yugoslavia', 'Asia', 'YU', ''),
('Zambia', 220, 260, 6, 'zm', 0, 'Zambian', 'Zambia', 'Zambia', 'Zambia', 'Zambia', 'Zambia', 'Africa', 'ZM', ''),
('Zimbabwe', 221, 263, 6, 'zw', 0, 'Zimbabwean', 'Zimbabwe', 'Zimbabwe', 'Zimbabwe', 'Zimbabwe', 'Zimbabwe', 'Africa', 'ZW', ''),
('Australia', 222, 61, 6, 'au', 0, 'Australian', 'Australia', 'Australia', 'Australia', 'Australia', 'Australia', 'Australia and Oceania', 'AU', ''),
('USA', 223, 1, 6, 'us', 1, 'USA', 'USA', 'USA', 'USA', 'USA', 'USA', 'North America', 'US', ''),
('Palestine', 225, 970, 6, 'ps', 0, 'Palestinians', 'palestine', 'palestine', 'palestine', 'palestine', 'Palestine', 'Asia', 'PS', ''),
('Benin', 226, 229, 6, 'bj', 0, 'Beninese', 'Benin', 'Benin', 'Benin', 'Benin', 'Benin', 'Africa', 'BJ', ''),
('Saint Barthelemy', 227, 0, 6, 'bi', 0, 'Saint Barthelemy', 'Saint Barthelemy', 'Saint Barthelemy', 'Saint Barthelemy', 'Saint Barthelemy', 'Saint Barthelemy', 'North America', 'BL', ''),
('Aland Islands', 228, 0, 6, 'ax', 0, 'Aland Islands', 'Aland Islands', 'Aland Islands', 'Aland Islands', 'Aland Islands', 'Aland Islands', 'Europe', 'AX', ''),
('American Samoa', 229, 0, 6, 'as', 0, 'American Samoa', 'American Samoa', 'American Samoa', 'American Samoa', 'American Samoa', 'American Samoa', 'Australia and Oceania', 'AS', ''),
('Aruba', 230, 0, 6, 'aw', 0, 'Aruba', 'Aruba', 'Aruba', 'Aruba', 'Aruba', 'Aruba', 'North America', 'AW', ''),
('Guernsey', 231, 0, 6, 'gg', 0, 'Guernsey', 'Guernsey', 'Guernsey', 'Guernsey', 'Guernsey', 'Guernsey', 'Europe', 'GG', ''),
('Isle of Man', 232, 0, 6, 'im', 0, 'Isle of Man', 'Isle of Man', 'Isle of Man', 'Isle of Man', 'Isle of Man', 'Isle of Man', 'Europe', 'IM', ''),
('Jersey', 233, 0, 6, 'je', 0, 'Jersey', 'Jersey', 'Jersey', 'Jersey', 'Jersey', 'Jersey', 'Europe', 'JE', ''),
('Marshall Islands', 234, 0, 6, 'mh', 0, 'Marshall Islands', 'Marshall Islands', 'Marshall Islands', 'Marshall Islands', 'Marshall Islands', 'Marshall Islands', 'Australia and Oceania', 'MH', ''),
('Montenegro', 235, 0, 6, 'me', 0, 'Montenegro', 'Montenegro', 'Montenegro', 'Montenegro', 'Montenegro', 'Montenegro', 'Europe', 'ME', ''),
('Northern Mariana Islands', 236, 0, 6, 'mp', 0, 'Northern Mariana Islands', 'Northern Mariana Islands', 'Northern Mariana Islands', 'Northern Mariana Islands', 'Northern Mariana Islands', 'Northern Mariana Islands', 'Australia and Oceania', 'MP', ''),
('Palau', 237, 0, 6, 'pw', 0, 'Palau', 'Palau', 'Palau', 'Palau', 'Palau', 'Palau', 'Australia and Oceania', 'PW', ''),
('Western Sahara', 238, 0, 6, 'eh', 0, 'Western Sahara', 'Western Sahara', 'Western Sahara', 'Western Sahara', 'Western Sahara', 'Western Sahara', 'Africa', 'EH', ''),
('Saint Martin', 239, 0, 6, 'mf', 0, 'Saint Martin', 'Saint Martin', 'Saint Martin', 'Saint Martin', 'Saint Martin', 'Saint Martin', 'North America', 'MF', '');

-- --------------------------------------------------------

--
-- Table structure for table `fb_events`
--

CREATE TABLE `fb_events` (
  `events_id` int(10) UNSIGNED NOT NULL,
  `events_name` varchar(255) DEFAULT NULL,
  `events_detail` text,
  `events_overview` text,
  `events_organizer` varchar(255) DEFAULT NULL,
  `events_address` varchar(255) DEFAULT NULL,
  `events_start_date` varchar(255) DEFAULT NULL,
  `events_end_date` varchar(255) DEFAULT NULL,
  `events_image` varchar(100) DEFAULT NULL,
  `events_image_thumb` varchar(100) DEFAULT NULL,
  `events_image_path` varchar(150) DEFAULT NULL,
  `events_status` tinyint(1) DEFAULT '1',
  `events_slug` varchar(255) DEFAULT NULL,
  `events_is_featured` tinyint(4) DEFAULT NULL,
  `events_createdon` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Dumping data for table `fb_events`
--

INSERT INTO `fb_events` (`events_id`, `events_name`, `events_detail`, `events_overview`, `events_organizer`, `events_address`, `events_start_date`, `events_end_date`, `events_image`, `events_image_thumb`, `events_image_path`, `events_status`, `events_slug`, `events_is_featured`, `events_createdon`) VALUES
(1, 'Lael Duke', '<p>mco laboris nisi ut aliquip ex ea commodo consequat. Duis aute irure dolor in reprehenderit in voluptate velit esse cillum dolore eu fugiat nulla pariatur. Excepteur sint occaecat cupidatat non proident, sunt in culpa qui officia deserunt mollit anim id est laborum. Sed ut perspiciatis unde omnis iste natus error sit voluptatem accusantium doloremque laudantium, totam rem aperiam, eaque ipsa quae ab illo inventore veritatis et quasi architecto beatae vitae dicta sunt explicabo. Nemo enim ipsam voluptatem quia&nbsp;</p>\r\n', NULL, NULL, 'In qui et pariatur ', '2023-09-27T19:55', '2023-09-29T05:31', NULL, NULL, NULL, 1, 'lael-duke', NULL, '2023-09-13 18:15:16'),
(2, 'Isaac Kennedy', '<p>mco laboris nisi ut aliquip ex ea commodo consequat. Duis aute irure dolor in reprehenderit in voluptate velit esse cillum dolore eu fugiat nulla pariatur. Excepteur sint occaecat cupidatat non proident, sunt in culpa qui officia deserunt mollit anim id est laborum. Sed ut perspiciatis unde omnis iste natus error sit voluptatem accusantium doloremque laudantium, totam rem aperiam, eaque ipsa quae ab illo inventore veritatis et quasi architecto beatae vitae dicta sunt explicabo. Nemo enim ipsam voluptatem quia&nbsp;</p>\r\n', NULL, NULL, 'Sit et unde iusto qu', '2009-01-16T07:45', '1998-05-23T07:02', NULL, NULL, NULL, 1, 'isaac-kennedy', NULL, '2023-09-13 18:16:31'),
(3, 'Fitzgerald Mack', '<p>mco laboris nisi ut aliquip ex ea commodo consequat. Duis aute irure dolor in reprehenderit in voluptate velit esse cillum dolore eu fugiat nulla pariatur. Excepteur sint occaecat cupidatat non proident, sunt in culpa qui officia deserunt mollit anim id est laborum. Sed ut perspiciatis unde omnis iste natus error sit voluptatem accusantium doloremque laudantium, totam rem aperiam, eaque ipsa quae ab illo inventore veritatis et quasi architecto beatae vitae dicta sunt explicabo. Nemo enim ipsam voluptatem quia&nbsp;</p>\r\n', NULL, NULL, 'Rerum enim occaecat ', '2003-07-02T14:12', '1985-08-15T00:08', NULL, NULL, NULL, 1, 'fitzgerald-mack', NULL, '2023-09-13 18:16:42');

-- --------------------------------------------------------

--
-- Table structure for table `fb_faq`
--

CREATE TABLE `fb_faq` (
  `faq_id` int(11) NOT NULL,
  `faq_type` varchar(255) NOT NULL,
  `faq_title` varchar(255) NOT NULL,
  `faq_content` text NOT NULL,
  `faq_is_featured` int(1) NOT NULL,
  `faq_status` int(1) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `fb_faq`
--

INSERT INTO `fb_faq` (`faq_id`, `faq_type`, `faq_title`, `faq_content`, `faq_is_featured`, `faq_status`) VALUES
(1, '', 'What is Could U Tell is all about', '&lt;p&gt;Copyrighted material must not be published via the Website and Services without the explicit permission of the copyright owner or a person explicitly authorized to give such permission by the copyright owner. Upon receipt of a claim for copyright infringement, or a notice of such violation, we will immediately run full investigation. However, we generally require a court order from a court of competent jurisdiction, as determined by us in our sole discretion, to take down alleged infringing material from the Website and Services. We may terminate the Service of Users with repeated copyright infringements. Further procedures may be carried out if necessary. We will assume no liability to any User of the Website and Services for the removal of any such material. If you believe your copyright is being infringed by a person or persons using the Website and Services, please get in touch with us to report copyright infringement.&lt;/p&gt;', 0, 1),
(2, '', 'Faq ?', '&lt;p&gt;are entering into this Policy on behalf of a business or other legal entity, you represent that you have the authority to bind such entity to this Policy, in which case the terms &amp;ldquo;User&amp;rdquo;, &amp;ldquo;you&amp;rdquo; or &amp;ldquo;your&amp;rdquo; shall refer to such entity. If you do not have such authority, or if you do not agree with the terms of this Policy, you must not accept this Policy and may not access and use the Website and Services. By accessing and using the Web&lt;/p&gt;', 0, 1);

-- --------------------------------------------------------

--
-- Table structure for table `fb_inquiry`
--

CREATE TABLE `fb_inquiry` (
  `inquiry_id` int(11) NOT NULL,
  `inquiry_firstname` varchar(255) NOT NULL,
  `inquiry_lastname` varchar(255) NOT NULL,
  `inquiry_fullname` varchar(255) DEFAULT NULL,
  `inquiry_email` varchar(255) NOT NULL,
  `inquiry_phone` varchar(255) NOT NULL,
  `inquiry_address` mediumtext NOT NULL,
  `inquiry_company` varchar(255) NOT NULL,
  `inquiry_city` varchar(50) NOT NULL,
  `inquiry_state` varchar(30) NOT NULL,
  `inquiry_zip` varchar(20) NOT NULL,
  `inquiry_service` varchar(255) NOT NULL,
  `inquiry_about` varchar(255) NOT NULL,
  `inquiry_comments` longtext NOT NULL,
  `inquiry_community` varchar(40) NOT NULL COMMENT '1: Point Square, 2:Lockheed Square',
  `inquiry_inche` varchar(30) DEFAULT NULL,
  `inquiry_status` int(10) NOT NULL DEFAULT '1',
  `inquiry_createdon` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `fb_inquiry`
--

INSERT INTO `fb_inquiry` (`inquiry_id`, `inquiry_firstname`, `inquiry_lastname`, `inquiry_fullname`, `inquiry_email`, `inquiry_phone`, `inquiry_address`, `inquiry_company`, `inquiry_city`, `inquiry_state`, `inquiry_zip`, `inquiry_service`, `inquiry_about`, `inquiry_comments`, `inquiry_community`, `inquiry_inche`, `inquiry_status`, `inquiry_createdon`) VALUES
(3, '', '', 'Mallory Brown', 'gyqora@mailinator.com', '', '', '', '', '', '', 'Qui illo quis et ut ', 'Ex beatae ut occaeca', '', '', NULL, 0, '2023-09-09 00:40:00'),
(4, '', '', 'Julian Gamble', 'sudavigyze@mailinator.com', '', '', '', '', '', '', '', 'asdasdasdasd', '', '', NULL, 0, '2023-09-09 05:15:54');

-- --------------------------------------------------------

--
-- Table structure for table `fb_location`
--

CREATE TABLE `fb_location` (
  `location_id` int(10) NOT NULL,
  `location_title` varchar(50) COLLATE utf8_bin NOT NULL DEFAULT '0',
  `location_address` varchar(255) COLLATE utf8_bin NOT NULL,
  `location_image` varchar(255) COLLATE utf8_bin NOT NULL,
  `location_image_thumb` varchar(255) COLLATE utf8_bin DEFAULT NULL,
  `location_image_path` varchar(255) COLLATE utf8_bin NOT NULL,
  `location_status` tinyint(4) NOT NULL DEFAULT '1',
  `ondate` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin;

--
-- Dumping data for table `fb_location`
--

INSERT INTO `fb_location` (`location_id`, `location_title`, `location_address`, `location_image`, `location_image_thumb`, `location_image_path`, `location_status`, `ondate`) VALUES
(1, 'Location 1', 'Abc Street, 456, Location 1', '', NULL, '', 1, '2023-02-13 20:38:32'),
(2, 'Location 2', 'Xyz Street, 564, Location 2', '', NULL, '', 1, '2023-02-13 20:39:04'),
(3, 'Location 3', 'Mno Street, 564, Location 3', '', NULL, '', 1, '2023-02-13 20:39:32');

-- --------------------------------------------------------

--
-- Table structure for table `fb_logo`
--

CREATE TABLE `fb_logo` (
  `logo_id` int(10) NOT NULL,
  `logo_name` varchar(50) COLLATE utf8_bin NOT NULL DEFAULT '0',
  `logo_image` varchar(255) COLLATE utf8_bin NOT NULL,
  `logo_footer_image` varchar(255) COLLATE utf8_bin DEFAULT NULL,
  `logo_footer_image_2` varchar(255) COLLATE utf8_bin DEFAULT NULL,
  `logo_footer_image_3` varchar(255) COLLATE utf8_bin DEFAULT NULL,
  `logo_image_thumb` varchar(255) COLLATE utf8_bin DEFAULT NULL,
  `logo_image_path` varchar(255) COLLATE utf8_bin NOT NULL,
  `logo_favicon` varchar(150) COLLATE utf8_bin DEFAULT NULL,
  `logo_status` tinyint(4) NOT NULL DEFAULT '1',
  `ondate` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin;

--
-- Dumping data for table `fb_logo`
--

INSERT INTO `fb_logo` (`logo_id`, `logo_name`, `logo_image`, `logo_footer_image`, `logo_footer_image_2`, `logo_footer_image_3`, `logo_image_thumb`, `logo_image_path`, `logo_favicon`, `logo_status`, `ondate`) VALUES
(1, 'Logo', 'logo169419350255.png', 'footer-logo1168304577969.png', 'footer-logo2168304577993.png', 'footer-logo3-new168304577966.png', 'logo169419350255.png', 'assets/uploads/logo/', 'favicon169419569370.png', 1, '2023-09-08 17:54:53');

-- --------------------------------------------------------

--
-- Table structure for table `fb_newsletter`
--

CREATE TABLE `fb_newsletter` (
  `newsletter_id` int(11) NOT NULL,
  `newsletter_name` varchar(100) NOT NULL,
  `newsletter_email` varchar(100) NOT NULL,
  `newsletter_condolences` varchar(100) NOT NULL,
  `newsletter_status` tinyint(4) NOT NULL DEFAULT '1' COMMENT '0 = Inactive, 1 = Active',
  `newsletter_createdon` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=MyISAM DEFAULT CHARSET=utf8 COMMENT='Newsletter';

--
-- Dumping data for table `fb_newsletter`
--

INSERT INTO `fb_newsletter` (`newsletter_id`, `newsletter_name`, `newsletter_email`, `newsletter_condolences`, `newsletter_status`, `newsletter_createdon`) VALUES
(1, '', 'mark.developer50@gmail.com', '', 0, '2023-02-28 18:53:51'),
(2, '', 'mark.developer50@gmail.comaaaa', '', 1, '2023-05-05 20:51:52'),
(3, '', 'hurameni@mailinator.com', '', 1, '2023-09-08 22:50:43'),
(4, '', 'rokase8257@horsgit.com', '', 1, '2023-09-08 22:58:41'),
(5, '', 'rokase8257@horsgit.coma', '', 1, '2023-09-08 22:59:43'),
(6, '', 'cawiby@mailinator.com', '', 1, '2023-09-08 23:01:27');

-- --------------------------------------------------------

--
-- Table structure for table `fb_order`
--

CREATE TABLE `fb_order` (
  `order_id` int(10) NOT NULL,
  `order_number` varchar(100) NOT NULL,
  `order_name` varchar(10) NOT NULL,
  `order_user_id` int(10) NOT NULL DEFAULT '0',
  `order_billing_clan_id` varchar(100) DEFAULT NULL,
  `order_charge_id` varchar(255) NOT NULL,
  `admin_order_id` int(10) NOT NULL,
  `order_firstname` varchar(50) DEFAULT NULL,
  `order_lastname` varchar(50) DEFAULT NULL,
  `order_email` varchar(50) DEFAULT NULL,
  `order_company` varchar(100) DEFAULT NULL,
  `order_city` varchar(50) DEFAULT NULL,
  `order_state` varchar(100) DEFAULT NULL,
  `order_zip` int(10) DEFAULT NULL,
  `order_note` mediumtext,
  `order_country` varchar(20) DEFAULT NULL,
  `order_address1` varchar(100) DEFAULT NULL,
  `order_address2` varchar(100) DEFAULT NULL,
  `order_phone` varchar(50) DEFAULT NULL,
  `order_mobile` varchar(50) DEFAULT NULL,
  `order_billing_firstname` varchar(50) DEFAULT NULL,
  `order_billing_lastname` varchar(50) DEFAULT NULL,
  `order_billing_email` varchar(50) DEFAULT NULL,
  `order_billing_company` varchar(50) DEFAULT NULL,
  `order_billing_address` varchar(255) DEFAULT NULL,
  `order_billing_country` varchar(50) DEFAULT NULL,
  `order_billing_state` varchar(50) DEFAULT NULL,
  `order_billing_city` varchar(50) DEFAULT NULL,
  `order_billing_zip` varchar(50) NOT NULL,
  `order_billing_phone` varchar(50) DEFAULT NULL,
  `order_shipping_firstname` varchar(50) DEFAULT NULL,
  `order_shipping_lastname` varchar(50) DEFAULT NULL,
  `order_shipping_email` varchar(50) DEFAULT NULL,
  `order_shipping_phone` varchar(50) DEFAULT NULL,
  `order_shipping_address1` varchar(255) DEFAULT NULL,
  `order_shipping_company` varchar(100) DEFAULT NULL,
  `order_shipping_city` varchar(50) DEFAULT NULL,
  `order_shipping_country` varchar(50) DEFAULT NULL,
  `order_shipping_state` varchar(50) DEFAULT NULL,
  `order_shipping_zip` varchar(50) DEFAULT NULL,
  `order_shipping_ounces` varchar(255) DEFAULT NULL,
  `order_shipping_pound` varchar(255) DEFAULT NULL,
  `order_quantity` varchar(50) DEFAULT '0',
  `order_amount` varchar(50) DEFAULT NULL COMMENT 'Order amount (include product + tax + shipping)',
  `order_profit` varchar(20) DEFAULT NULL,
  `order_amount_old` varchar(50) DEFAULT NULL,
  `order_refund_amount` varchar(100) DEFAULT NULL,
  `order_shipping` varchar(100) DEFAULT NULL,
  `order_coupon_discount` varchar(50) DEFAULT NULL,
  `order_coupon_id` int(11) DEFAULT NULL,
  `order_total` varchar(50) DEFAULT NULL COMMENT 'Total amount (exluding amount + shipment)',
  `order_payment_status` varchar(50) NOT NULL DEFAULT '0',
  `order_status_message` varchar(50) NOT NULL DEFAULT '0',
  `order_merchant` varchar(50) DEFAULT NULL,
  `order_custom_field` varchar(50) DEFAULT NULL,
  `order_merchantfee` varchar(10) DEFAULT NULL,
  `order_shipment_price` float DEFAULT NULL,
  `order_package` varchar(50) DEFAULT NULL,
  `order_add_spot_id` varchar(50) DEFAULT NULL,
  `order_adshare_id` int(22) NOT NULL DEFAULT '0',
  `order_response` text,
  `order_response_after_capture` text NOT NULL,
  `order_response_after_refund` text NOT NULL,
  `order_payment_comments` mediumtext,
  `order_is_shipment_address` tinyint(4) DEFAULT NULL,
  `order_shipment_address` mediumtext,
  `order_type` int(11) NOT NULL DEFAULT '0' COMMENT '1=fund,2=mini',
  `order_slug` varchar(50) NOT NULL DEFAULT '0',
  `order_authorize_before_capture` text NOT NULL,
  `order_authorize_after_capture` text NOT NULL,
  `order_authorize_after_refund` text NOT NULL,
  `order_special_request` varchar(50) DEFAULT NULL,
  `order_payment_post` text,
  `order_is_member` int(11) DEFAULT '0',
  `order_fax` varchar(20) DEFAULT NULL,
  `order_shipment_package` varchar(50) DEFAULT NULL,
  `order_tax` varchar(50) DEFAULT NULL,
  `order_access_code` varchar(50) DEFAULT NULL,
  `order_password` varchar(100) DEFAULT NULL,
  `order_message` text NOT NULL,
  `order_newsletter_subscribed` tinyint(4) DEFAULT NULL,
  `order_status` int(10) NOT NULL DEFAULT '0' COMMENT '0=default,1=approve,2=declined,3=error',
  `order_createdon` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `order_tracking_number` varchar(100) DEFAULT NULL,
  `order_tracking_number1` varchar(100) DEFAULT NULL,
  `order_dispatch_status` int(10) NOT NULL DEFAULT '0',
  `order_billing_quantity` int(10) DEFAULT NULL
) ENGINE=MyISAM DEFAULT CHARSET=latin1;

--
-- Dumping data for table `fb_order`
--

INSERT INTO `fb_order` (`order_id`, `order_number`, `order_name`, `order_user_id`, `order_billing_clan_id`, `order_charge_id`, `admin_order_id`, `order_firstname`, `order_lastname`, `order_email`, `order_company`, `order_city`, `order_state`, `order_zip`, `order_note`, `order_country`, `order_address1`, `order_address2`, `order_phone`, `order_mobile`, `order_billing_firstname`, `order_billing_lastname`, `order_billing_email`, `order_billing_company`, `order_billing_address`, `order_billing_country`, `order_billing_state`, `order_billing_city`, `order_billing_zip`, `order_billing_phone`, `order_shipping_firstname`, `order_shipping_lastname`, `order_shipping_email`, `order_shipping_phone`, `order_shipping_address1`, `order_shipping_company`, `order_shipping_city`, `order_shipping_country`, `order_shipping_state`, `order_shipping_zip`, `order_shipping_ounces`, `order_shipping_pound`, `order_quantity`, `order_amount`, `order_profit`, `order_amount_old`, `order_refund_amount`, `order_shipping`, `order_coupon_discount`, `order_coupon_id`, `order_total`, `order_payment_status`, `order_status_message`, `order_merchant`, `order_custom_field`, `order_merchantfee`, `order_shipment_price`, `order_package`, `order_add_spot_id`, `order_adshare_id`, `order_response`, `order_response_after_capture`, `order_response_after_refund`, `order_payment_comments`, `order_is_shipment_address`, `order_shipment_address`, `order_type`, `order_slug`, `order_authorize_before_capture`, `order_authorize_after_capture`, `order_authorize_after_refund`, `order_special_request`, `order_payment_post`, `order_is_member`, `order_fax`, `order_shipment_package`, `order_tax`, `order_access_code`, `order_password`, `order_message`, `order_newsletter_subscribed`, `order_status`, `order_createdon`, `order_tracking_number`, `order_tracking_number1`, `order_dispatch_status`, `order_billing_quantity`) VALUES
(9, 'CoulduTell-Add-Spot-9', '', 12, NULL, '', 0, 'Hanae', 'Walter', 'clark@admin.com', NULL, NULL, NULL, NULL, NULL, NULL, '22 New Boulevard', NULL, '+1 (745) 591-3466', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '', NULL, 'Hanae', 'Walter', NULL, '+1 (745) 591-3466', '22 New Boulevard', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '0', '29.99', NULL, NULL, NULL, NULL, NULL, NULL, '29.99', '1', '0', 'Stripe', NULL, NULL, NULL, NULL, '5', 0, 'a:46:{s:2:\"id\";s:27:\"ch_3Nq4WmLZBgZHlWEX1vxB2igL\";s:6:\"object\";s:6:\"charge\";s:6:\"amount\";i:2999;s:15:\"amount_captured\";i:2999;s:15:\"amount_refunded\";i:0;s:11:\"application\";N;s:15:\"application_fee\";N;s:22:\"application_fee_amount\";N;s:19:\"balance_transaction\";s:28:\"txn_3Nq4WmLZBgZHlWEX1PLQiDfS\";s:15:\"billing_details\";a:4:{s:7:\"address\";a:6:{s:4:\"city\";N;s:7:\"country\";N;s:5:\"line1\";N;s:5:\"line2\";N;s:11:\"postal_code\";s:5:\"42424\";s:5:\"state\";N;}s:5:\"email\";N;s:4:\"name\";N;s:5:\"phone\";N;}s:31:\"calculated_statement_descriptor\";s:22:\"STRIPE* COULD U TELL| \";s:8:\"captured\";b:1;s:7:\"created\";i:1694655572;s:8:\"currency\";s:3:\"usd\";s:8:\"customer\";s:18:\"cus_OdLDCfOCe0yIRP\";s:11:\"description\";s:4:\"SC-9\";s:11:\"destination\";N;s:7:\"dispute\";N;s:8:\"disputed\";b:0;s:27:\"failure_balance_transaction\";N;s:12:\"failure_code\";N;s:15:\"failure_message\";N;s:13:\"fraud_details\";a:0:{}s:7:\"invoice\";N;s:8:\"livemode\";b:0;s:8:\"metadata\";a:0:{}s:12:\"on_behalf_of\";N;s:5:\"order\";N;s:7:\"outcome\";a:6:{s:14:\"network_status\";s:19:\"approved_by_network\";s:6:\"reason\";N;s:10:\"risk_level\";s:6:\"normal\";s:10:\"risk_score\";i:31;s:14:\"seller_message\";s:17:\"Payment complete.\";s:4:\"type\";s:10:\"authorized\";}s:4:\"paid\";b:1;s:14:\"payment_intent\";N;s:14:\"payment_method\";s:29:\"card_1Nq4WjLZBgZHlWEXa4YVSIq0\";s:22:\"payment_method_details\";a:2:{s:4:\"card\";a:16:{s:5:\"brand\";s:4:\"visa\";s:6:\"checks\";a:3:{s:19:\"address_line1_check\";N;s:25:\"address_postal_code_check\";s:4:\"pass\";s:9:\"cvc_check\";s:4:\"pass\";}s:7:\"country\";s:2:\"US\";s:9:\"exp_month\";i:11;s:8:\"exp_year\";i:2024;s:11:\"fingerprint\";s:16:\"UH7TAgSqLhqOqu89\";s:7:\"funding\";s:6:\"credit\";s:25:\"incremental_authorization\";a:1:{s:6:\"status\";s:11:\"unavailable\";}s:35:\"incremental_authorization_supported\";b:0;s:12:\"installments\";N;s:5:\"last4\";s:4:\"1111\";s:7:\"mandate\";N;s:7:\"network\";s:4:\"visa\";s:13:\"network_token\";a:1:{s:4:\"used\";b:0;}s:14:\"three_d_secure\";N;s:6:\"wallet\";N;}s:4:\"type\";s:4:\"card\";}s:13:\"receipt_email\";N;s:14:\"receipt_number\";N;s:11:\"receipt_url\";s:156:\"https://pay.stripe.com/receipts/payment/CAcaFwoVYWNjdF8xTnB6OHBMWkJnWkhsV0VYKNXIiagGMgZh8CftHs86LBbdkDc4iCcBtRo523vB6wpoTijMp3_VKG-F_bSdtWQM6E9hfp5yAMJpV4RE\";s:8:\"refunded\";b:0;s:6:\"review\";N;s:8:\"shipping\";N;s:6:\"source\";a:24:{s:2:\"id\";s:29:\"card_1Nq4WjLZBgZHlWEXa4YVSIq0\";s:6:\"object\";s:4:\"card\";s:12:\"address_city\";N;s:15:\"address_country\";N;s:13:\"address_line1\";N;s:19:\"address_line1_check\";N;s:13:\"address_line2\";N;s:13:\"address_state\";N;s:11:\"address_zip\";s:5:\"42424\";s:17:\"address_zip_check\";s:4:\"pass\";s:5:\"brand\";s:4:\"Visa\";s:7:\"country\";s:2:\"US\";s:8:\"customer\";s:18:\"cus_OdLDCfOCe0yIRP\";s:9:\"cvc_check\";s:4:\"pass\";s:13:\"dynamic_last4\";N;s:9:\"exp_month\";i:11;s:8:\"exp_year\";i:2024;s:11:\"fingerprint\";s:16:\"UH7TAgSqLhqOqu89\";s:7:\"funding\";s:6:\"credit\";s:5:\"last4\";s:4:\"1111\";s:8:\"metadata\";a:0:{}s:4:\"name\";N;s:19:\"tokenization_method\";N;s:6:\"wallet\";N;}s:15:\"source_transfer\";N;s:20:\"statement_descriptor\";s:22:\"Could u tell| Add-Spot\";s:27:\"statement_descriptor_suffix\";s:22:\"Could u tell| Add-Spot\";s:6:\"status\";s:9:\"succeeded\";s:13:\"transfer_data\";N;s:14:\"transfer_group\";N;}', '', '', 'Completed', NULL, NULL, 0, '0', '', '', '', NULL, NULL, 0, NULL, NULL, NULL, NULL, NULL, '', NULL, 1, '2023-09-14 01:38:58', NULL, NULL, 0, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `fb_signup`
--

CREATE TABLE `fb_signup` (
  `signup_id` int(11) NOT NULL,
  `signup_customer_id` varchar(255) DEFAULT NULL,
  `signup_type` int(11) DEFAULT NULL COMMENT '1:volunteer, 2: sponsor, 3: student',
  `signup_review` varchar(5) DEFAULT NULL,
  `signup_fullname` varchar(255) DEFAULT NULL,
  `signup_firstname` varchar(255) DEFAULT NULL,
  `signup_lastname` varchar(255) DEFAULT NULL,
  `signup_description` text,
  `signup_email` varchar(255) DEFAULT NULL,
  `signup_add_spot_status` int(10) DEFAULT NULL,
  `signup_add_spot_day_limit` int(50) DEFAULT NULL,
  `signup_add_spot_adds_limit` int(50) DEFAULT NULL,
  `signup_add_spot_package_id` int(50) DEFAULT NULL,
  `signup_phone` varchar(255) DEFAULT NULL,
  `signup_address` varchar(255) DEFAULT NULL,
  `signup_birthday` varchar(255) DEFAULT NULL,
  `signup_address2` varchar(225) DEFAULT NULL,
  `signup_education` varchar(225) DEFAULT NULL,
  `signup_tax_document` varchar(255) NOT NULL,
  `signup_tax_document_upload_path` varchar(100) NOT NULL,
  `signup_tax_exempted_states` varchar(255) NOT NULL,
  `signup_tax_states` varchar(100) NOT NULL,
  `signup_file` mediumtext,
  `signup_file_path` mediumtext,
  `signup_password` varchar(255) DEFAULT NULL,
  `signup_zip` int(11) DEFAULT NULL,
  `signup_country` varchar(30) DEFAULT NULL,
  `signup_day` varchar(30) DEFAULT NULL,
  `signup_month` varchar(30) DEFAULT NULL,
  `signup_year` varchar(30) DEFAULT NULL,
  `signup_city` varchar(255) NOT NULL,
  `signup_state` varchar(255) NOT NULL,
  `signup_company` varchar(225) DEFAULT NULL,
  `signup_business_name` varchar(225) DEFAULT NULL,
  `signup_contact` varchar(225) DEFAULT NULL,
  `signup_logo_image` tinytext,
  `signup_logo_image_path` varchar(255) DEFAULT NULL,
  `signup_logo_image_thumb` varchar(255) DEFAULT NULL,
  `signup_industry` text,
  `signup_last_location` varchar(255) DEFAULT NULL,
  `signup_localisation` varchar(255) DEFAULT NULL,
  `signup_token` varchar(255) DEFAULT NULL,
  `signup_profile_image` varchar(255) NOT NULL,
  `signup_social_id` varchar(255) NOT NULL,
  `signup_status` int(10) NOT NULL DEFAULT '1',
  `signup_createdon` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `signup_user` varchar(30) DEFAULT 'General User',
  `signup_shipping_details` varchar(50) NOT NULL,
  `signup_shipping_firstname` varchar(50) DEFAULT NULL,
  `signup_shipping_lastname` varchar(50) DEFAULT NULL,
  `signup_shipping_email` varchar(50) DEFAULT NULL,
  `signup_shipping_phone` varchar(50) DEFAULT NULL,
  `signup_shipping_address1` varchar(255) DEFAULT NULL,
  `signup_shipping_company` varchar(100) NOT NULL,
  `signup_shipping_city` varchar(50) DEFAULT NULL,
  `signup_shipping_country` varchar(50) DEFAULT NULL,
  `signup_shipping_state` varchar(50) DEFAULT NULL,
  `signup_shipping_zip` varchar(50) DEFAULT NULL,
  `signup_billing_details` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `fb_signup`
--

INSERT INTO `fb_signup` (`signup_id`, `signup_customer_id`, `signup_type`, `signup_review`, `signup_fullname`, `signup_firstname`, `signup_lastname`, `signup_description`, `signup_email`, `signup_add_spot_status`, `signup_add_spot_day_limit`, `signup_add_spot_adds_limit`, `signup_add_spot_package_id`, `signup_phone`, `signup_address`, `signup_birthday`, `signup_address2`, `signup_education`, `signup_tax_document`, `signup_tax_document_upload_path`, `signup_tax_exempted_states`, `signup_tax_states`, `signup_file`, `signup_file_path`, `signup_password`, `signup_zip`, `signup_country`, `signup_day`, `signup_month`, `signup_year`, `signup_city`, `signup_state`, `signup_company`, `signup_business_name`, `signup_contact`, `signup_logo_image`, `signup_logo_image_path`, `signup_logo_image_thumb`, `signup_industry`, `signup_last_location`, `signup_localisation`, `signup_token`, `signup_profile_image`, `signup_social_id`, `signup_status`, `signup_createdon`, `signup_user`, `signup_shipping_details`, `signup_shipping_firstname`, `signup_shipping_lastname`, `signup_shipping_email`, `signup_shipping_phone`, `signup_shipping_address1`, `signup_shipping_company`, `signup_shipping_city`, `signup_shipping_country`, `signup_shipping_state`, `signup_shipping_zip`, `signup_billing_details`) VALUES
(1, NULL, 1, NULL, NULL, 'mark', 'developer1', 'asd asd1 asd asd1 asd asd1 asd asd1 asd asd1 asd asd1 asd asd1 asd asd1 asd asd1 asd asd1 asd asd1 asd asd1 asd asd1 asd asd1 asd asd1 asd asd1 asd asd1 asd asd1 ', 'mark.developer50@gmail.com', NULL, NULL, NULL, NULL, NULL, '123 asd', NULL, NULL, NULL, '', '', '', '', NULL, NULL, 'a3dcb4d229de6fde0db5686dee47145d', 123, NULL, NULL, NULL, NULL, 'asd', '', NULL, NULL, NULL, '103906613fav.png', 'assets/uploads/signup/', NULL, NULL, NULL, NULL, '', '', '', 1, '2023-07-26 05:49:29', 'General User', '', 'asdasd', 'asd', NULL, NULL, 'asd', '', '', NULL, NULL, '123', NULL),
(2, NULL, 1, NULL, NULL, 'teacher', 'test', NULL, 'teacher@email.com', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '', '', '', '', NULL, NULL, 'a3dcb4d229de6fde0db5686dee47145d', NULL, NULL, NULL, NULL, NULL, '', '', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '', '', '', 2, '2023-07-28 04:54:38', 'General User', '', NULL, NULL, NULL, NULL, NULL, '', NULL, NULL, NULL, NULL, NULL),
(3, NULL, 3, NULL, NULL, 'student', 'test', NULL, 'student@email.com', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '', '', '', '', NULL, NULL, 'a3dcb4d229de6fde0db5686dee47145d', NULL, NULL, NULL, NULL, NULL, '', '', NULL, NULL, NULL, '1139042832Flight Instructor.png', 'assets/uploads/signup/', NULL, NULL, NULL, NULL, '', '', '', 2, '2023-07-28 04:55:01', 'General User', '', NULL, NULL, NULL, NULL, NULL, '', NULL, NULL, NULL, NULL, NULL),
(4, NULL, 2, NULL, NULL, 'sponsor', 'test', NULL, 'sponsor@test.com', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '', '', '', '', NULL, NULL, 'a3dcb4d229de6fde0db5686dee47145d', NULL, NULL, NULL, NULL, NULL, '', '', NULL, NULL, NULL, '1462507902Florist Services.png', 'assets/uploads/signup/', NULL, NULL, NULL, NULL, '', '', '', 2, '2023-07-28 04:55:29', 'General User', '', NULL, NULL, NULL, NULL, NULL, '', NULL, NULL, NULL, NULL, NULL),
(5, NULL, 2, NULL, NULL, 'emma', 'dackson', NULL, 'emadacksoncoa@gmail.com', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '', '', '', '', NULL, NULL, 'c4aa0457d8ac30e892c338170e06885c', NULL, NULL, NULL, NULL, NULL, '', '', NULL, NULL, NULL, '882994765PHOTO-2023-06-20-16-43-06.jpg', 'assets/uploads/signup/', NULL, NULL, NULL, NULL, '', '', '', 2, '2023-07-29 06:50:39', 'General User', '', NULL, NULL, NULL, NULL, NULL, '', NULL, NULL, NULL, NULL, NULL),
(6, NULL, 3, NULL, NULL, 'emma', 'dackson', NULL, 'test@gmail.com', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '', '', '', '', NULL, NULL, 'e64b78fc3bc91bcbc7dc232ba8ec59e0', NULL, NULL, NULL, NULL, NULL, '', '', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '', '', '', 2, '2023-07-29 06:52:50', 'General User', '', NULL, NULL, NULL, NULL, NULL, '', NULL, NULL, NULL, NULL, NULL),
(7, NULL, 2, NULL, NULL, 'junior', 'waite', NULL, 'waite_junior@yahoo.com', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '', '', '', '', NULL, NULL, 'a44429d31e28a6f488abd9d1f94ef2eb', NULL, NULL, NULL, NULL, NULL, '', '', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '', '', '', 2, '2023-07-31 04:44:27', 'General User', '', NULL, NULL, NULL, NULL, NULL, '', NULL, NULL, NULL, NULL, NULL),
(8, NULL, 1, NULL, NULL, 'Alexander', 'Robert', NULL, 'alexander.robert@gmail.com', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '', '', '', '', NULL, NULL, '25d55ad283aa400af464c76d713c07ad', NULL, NULL, NULL, NULL, NULL, '', '', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '', '', '', 2, '2023-08-01 19:26:36', 'General User', '', NULL, NULL, NULL, NULL, NULL, '', NULL, NULL, NULL, NULL, NULL),
(9, NULL, 2, NULL, NULL, 'james', 'jack', NULL, 'james.jack@gmail.com', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '', '', '', '', NULL, NULL, '25d55ad283aa400af464c76d713c07ad', NULL, NULL, NULL, NULL, NULL, '', '', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '', '', '', 2, '2023-08-01 19:28:14', 'General User', '', NULL, NULL, NULL, NULL, NULL, '', NULL, NULL, NULL, NULL, NULL),
(10, NULL, 3, NULL, NULL, 'john', 'David', NULL, 'john.david@gmail.com', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '', '', '', '', NULL, NULL, '25d55ad283aa400af464c76d713c07ad', NULL, NULL, NULL, NULL, NULL, '', '', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '', '', '', 2, '2023-08-01 19:28:51', 'General User', '', NULL, NULL, NULL, NULL, NULL, '', NULL, NULL, NULL, NULL, NULL),
(11, NULL, 2, NULL, NULL, 'emma', 'dackson', NULL, 'Test91@gmail.com', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '', '', '', '', NULL, NULL, '0e7517141fb53f21ee439b355b5a1d0a', NULL, NULL, NULL, NULL, NULL, '', '', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '', '', '', 2, '2023-08-05 06:25:16', 'General User', '', NULL, NULL, NULL, NULL, NULL, '', NULL, NULL, NULL, NULL, NULL),
(12, NULL, 2, NULL, NULL, 'clark', 'kent', NULL, 'clark@admin.com', 1, 3, 2, 5, NULL, NULL, NULL, NULL, NULL, '', '', '', '', NULL, NULL, '202cb962ac59075b964b07152d234b70', NULL, NULL, NULL, NULL, NULL, '', '', NULL, NULL, NULL, '1099936456dam_4.jpg', 'assets/uploads/signup/', NULL, NULL, NULL, NULL, '', '', '', 1, '2023-08-15 01:47:59', 'General User', '', NULL, NULL, NULL, NULL, NULL, '', NULL, NULL, NULL, NULL, NULL),
(13, NULL, 3, NULL, NULL, 'doe', 'john', NULL, 'doe@admin.com', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '', '', '', '', NULL, NULL, '202cb962ac59075b964b07152d234b70', NULL, NULL, NULL, NULL, NULL, '', '', NULL, NULL, NULL, '851731369tev1.jpg', NULL, NULL, NULL, NULL, NULL, '', '', '', 1, '2023-08-15 22:51:26', 'General User', '', NULL, NULL, NULL, NULL, NULL, '', NULL, NULL, NULL, NULL, NULL),
(14, NULL, 1, NULL, NULL, 'Tatiyana', 'Silver', NULL, 'tatiyana@admin.com', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '', '', '', '', NULL, NULL, '202cb962ac59075b964b07152d234b70', NULL, NULL, NULL, NULL, NULL, '', '', NULL, NULL, NULL, '1595131155v2.jpg', 'assets/uploads/signup/', NULL, NULL, NULL, NULL, '', '', '', 1, '2023-08-16 06:01:06', 'General User', '', NULL, NULL, NULL, NULL, NULL, '', NULL, NULL, NULL, NULL, NULL),
(15, NULL, 3, NULL, NULL, 'lance', 'john', NULL, 'Lance@admin.com', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '', '', '', '', NULL, NULL, '202cb962ac59075b964b07152d234b70', NULL, NULL, NULL, NULL, NULL, '', '', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '', '', '', 1, '2023-08-29 04:02:27', 'General User', '', NULL, NULL, NULL, NULL, NULL, '', NULL, NULL, NULL, NULL, NULL),
(16, NULL, 3, NULL, NULL, 'falcon', 'hess', NULL, 'falcon@admin.com', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '', '', '', '', NULL, NULL, '202cb962ac59075b964b07152d234b70', NULL, NULL, NULL, NULL, NULL, '', '', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '', '', '', 1, '2023-08-29 04:03:28', 'General User', '', NULL, NULL, NULL, NULL, NULL, '', NULL, NULL, NULL, NULL, NULL),
(17, NULL, NULL, NULL, '', NULL, NULL, NULL, 'admin@couldutell.com', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '', '', '', '', NULL, NULL, '202cb962ac59075b964b07152d234b70', NULL, NULL, NULL, NULL, NULL, '', '', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '', '', '', 2, '2023-09-09 01:22:39', 'General User', '', NULL, NULL, NULL, NULL, NULL, '', NULL, NULL, NULL, NULL, NULL),
(18, NULL, NULL, NULL, '', NULL, NULL, NULL, '', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '', '', '', '', NULL, NULL, '202cb962ac59075b964b07152d234b70', NULL, NULL, NULL, NULL, NULL, '', '', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '', '', '', 2, '2023-09-09 01:26:03', 'General User', '', NULL, NULL, NULL, NULL, NULL, '', NULL, NULL, NULL, NULL, NULL),
(19, NULL, NULL, NULL, 'adasd', NULL, NULL, NULL, 'asd@admin.com', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '', '', '', '', NULL, NULL, '202cb962ac59075b964b07152d234b70', NULL, NULL, NULL, NULL, NULL, '', '', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '', '', '', 2, '2023-09-09 01:51:46', 'General User', '', NULL, NULL, NULL, NULL, NULL, '', NULL, NULL, NULL, NULL, NULL),
(20, NULL, NULL, NULL, 'Stone Livingston', NULL, NULL, NULL, 'gymuzosogi@mailinator.com', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '', '', '', '', NULL, NULL, '202cb962ac59075b964b07152d234b70', NULL, NULL, NULL, NULL, NULL, '', '', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '', '', '', 1, '2023-09-13 22:30:00', 'General User', '', NULL, NULL, NULL, NULL, NULL, '', NULL, NULL, NULL, NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `fb_token`
--

CREATE TABLE `fb_token` (
  `token_id` int(11) NOT NULL,
  `token_user` varchar(255) NOT NULL,
  `token_user_id` int(22) NOT NULL,
  `token_status` tinyint(2) NOT NULL DEFAULT '1',
  `token_createdon` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `fb_token`
--

INSERT INTO `fb_token` (`token_id`, `token_user`, `token_user_id`, `token_status`, `token_createdon`) VALUES
(1, 'f6579ac108863930b9757a2667441aa4', 1, 0, '0000-00-00 00:00:00'),
(2, '36b5fa1fb083dad6b4a51022276a3d21', 4, 0, '0000-00-00 00:00:00'),
(3, '880e6141f4df85f928f070e9c0f70f40', 1, 0, '0000-00-00 00:00:00'),
(4, 'a88f3a28f2854b53aa49a227bc23e71b', 1, 0, '0000-00-00 00:00:00'),
(5, 'c493aec4291f563b815f45d70928c164', 4, 0, '0000-00-00 00:00:00'),
(6, '09526efca35729e17b043d42f0fe16ff', 1, 0, '0000-00-00 00:00:00'),
(7, 'fb2693bc785d1691709bb9a0e95567e7', 1, 0, '0000-00-00 00:00:00'),
(8, '7342c8ffa3480e1102d762579158e3ab', 1, 0, '0000-00-00 00:00:00'),
(9, '4f7e8941a10ac627ec0d494c1a51cc8e', 1, 0, '0000-00-00 00:00:00'),
(10, '28d74b0ae885309c79d1fb0fd7a3c416', 1, 0, '0000-00-00 00:00:00'),
(11, '6f55803d1eed43ff0fab4ba94c2fb856', 3, 0, '0000-00-00 00:00:00'),
(12, 'd320d37b9c82ac0d0b7b8395a7dbcba4', 3, 0, '0000-00-00 00:00:00'),
(13, 'c79d848504059d71311c8b8465167572', 1, 0, '0000-00-00 00:00:00'),
(14, '694bc249dc7714d46d1ca624ce37ac29', 3, 0, '0000-00-00 00:00:00'),
(15, '11152823cab0f109264f67369e5be7cf', 3, 0, '0000-00-00 00:00:00');

-- --------------------------------------------------------

--
-- Table structure for table `fb_user`
--

CREATE TABLE `fb_user` (
  `user_id` int(10) UNSIGNED NOT NULL,
  `user_createdon` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `user_status` tinyint(3) UNSIGNED DEFAULT '1',
  `user_email` varchar(256) DEFAULT NULL,
  `user_username` varchar(256) DEFAULT NULL,
  `user_password` varchar(64) DEFAULT NULL,
  `user_profile_image_path` varchar(256) DEFAULT NULL,
  `user_profile_image` varchar(128) DEFAULT NULL,
  `user_title` varchar(128) DEFAULT 'Connoisseur',
  `blog_category_name` varchar(128) DEFAULT 'Connoisseur',
  `user_dob` date DEFAULT NULL,
  `user_nameprefix` varchar(4) DEFAULT NULL,
  `user_gender` enum('M','F') DEFAULT NULL,
  `user_newsletter_subscribed` enum('M','F','A') DEFAULT NULL,
  `user_firstname` varchar(256) DEFAULT NULL,
  `user_lastname` varchar(256) DEFAULT NULL,
  `user_message` varchar(256) DEFAULT NULL,
  `user_bussiness_name` varchar(256) DEFAULT NULL,
  `user_bussiness_type` varchar(256) DEFAULT NULL,
  `user_mobile` varchar(32) DEFAULT NULL,
  `user_telephone` varchar(32) DEFAULT NULL,
  `user_telephone2` varchar(32) DEFAULT NULL,
  `user_fax` varchar(32) DEFAULT NULL,
  `user_address1` varchar(256) DEFAULT NULL,
  `user_address2` varchar(256) DEFAULT NULL,
  `user_city` varchar(64) DEFAULT NULL,
  `user_website` varchar(64) DEFAULT NULL,
  `user_company` varchar(64) DEFAULT NULL,
  `user_state` varchar(64) DEFAULT NULL,
  `user_port` varchar(64) DEFAULT NULL,
  `user_url` varchar(256) DEFAULT NULL,
  `user_country` int(10) UNSIGNED DEFAULT NULL,
  `user_xp_gained` int(10) UNSIGNED DEFAULT '0',
  `user_credits_total` int(10) UNSIGNED DEFAULT '0',
  `user_credits_consumed` int(10) UNSIGNED DEFAULT '0',
  `user_subscription` tinyint(4) DEFAULT '0',
  `user_provider_username` varchar(256) DEFAULT '0',
  `user_provider_uid` bigint(20) DEFAULT '0',
  `user_provider_id` tinyint(4) DEFAULT '0' COMMENT '1=FB ; 2+TW',
  `user_is_admin` tinyint(4) DEFAULT '0',
  `user_type` tinyint(4) DEFAULT '0' COMMENT '1=vendor,2=customer,3=member,4=workperk'
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COMMENT='Registration USER DATA';

--
-- Dumping data for table `fb_user`
--

INSERT INTO `fb_user` (`user_id`, `user_createdon`, `user_status`, `user_email`, `user_username`, `user_password`, `user_profile_image_path`, `user_profile_image`, `user_title`, `blog_category_name`, `user_dob`, `user_nameprefix`, `user_gender`, `user_newsletter_subscribed`, `user_firstname`, `user_lastname`, `user_message`, `user_bussiness_name`, `user_bussiness_type`, `user_mobile`, `user_telephone`, `user_telephone2`, `user_fax`, `user_address1`, `user_address2`, `user_city`, `user_website`, `user_company`, `user_state`, `user_port`, `user_url`, `user_country`, `user_xp_gained`, `user_credits_total`, `user_credits_consumed`, `user_subscription`, `user_provider_username`, `user_provider_uid`, `user_provider_id`, `user_is_admin`, `user_type`) VALUES
(1, '2020-06-16 16:33:41', 1, 'admin@couldutell.com', 'admin', '3f3821522dc328ee92a0415cbe260dec', NULL, NULL, 'Connoisseur', 'Connoisseur', NULL, NULL, NULL, '', 'Mike', 'Jason', NULL, '', '', '', '', '', '', '', '', '', NULL, NULL, '', '', NULL, 0, 0, 0, 0, 0, '0', 0, 0, 1, 0),
(2, '2020-03-28 16:53:27', 1, 'master@unlock.com', 'master', '84a03aa7d191f6986bed6f5e9af6f260', NULL, NULL, 'Connoisseur', 'Connoisseur', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, 0, 0, 0, '0', 0, 0, 1, 0);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `fb_add_spot`
--
ALTER TABLE `fb_add_spot`
  ADD PRIMARY KEY (`add_spot_id`) USING BTREE,
  ADD KEY `add_spot_status` (`add_spot_status`) USING BTREE;

--
-- Indexes for table `fb_admin_event`
--
ALTER TABLE `fb_admin_event`
  ADD PRIMARY KEY (`admin_event_id`);

--
-- Indexes for table `fb_banner`
--
ALTER TABLE `fb_banner`
  ADD PRIMARY KEY (`banner_id`),
  ADD KEY `banner_status` (`banner_status`),
  ADD KEY `banner_status_2` (`banner_status`),
  ADD KEY `banner_status_3` (`banner_status`);

--
-- Indexes for table `fb_ci_sessions`
--
ALTER TABLE `fb_ci_sessions`
  ADD PRIMARY KEY (`id`,`ip_address`),
  ADD KEY `ci_sessions_timestamp` (`timestamp`);

--
-- Indexes for table `fb_ci_sessions_structure`
--
ALTER TABLE `fb_ci_sessions_structure`
  ADD PRIMARY KEY (`id`,`ip_address`),
  ADD KEY `ci_sessions_timestamp` (`timestamp`);

--
-- Indexes for table `fb_cms_page`
--
ALTER TABLE `fb_cms_page`
  ADD PRIMARY KEY (`cms_page_id`),
  ADD KEY `cms_page_page` (`cms_page_page`),
  ADD KEY `cms_page_status` (`cms_page_status`),
  ADD KEY `cms_page_id` (`cms_page_id`);

--
-- Indexes for table `fb_cms_page1`
--
ALTER TABLE `fb_cms_page1`
  ADD PRIMARY KEY (`cms_page_id`),
  ADD KEY `cms_page_page` (`cms_page_page`),
  ADD KEY `cms_page_status` (`cms_page_status`),
  ADD KEY `cms_page_id` (`cms_page_id`);

--
-- Indexes for table `fb_cms_title`
--
ALTER TABLE `fb_cms_title`
  ADD PRIMARY KEY (`cms_title_id`),
  ADD KEY `cms_page_status` (`cms_title_status`),
  ADD KEY `cms_page_id` (`cms_title_id`);

--
-- Indexes for table `fb_config`
--
ALTER TABLE `fb_config`
  ADD PRIMARY KEY (`config_id`),
  ADD KEY `config_type` (`config_type`);

--
-- Indexes for table `fb_country`
--
ALTER TABLE `fb_country`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `country` (`country`),
  ADD KEY `sb_countrycode` (`sb_countrycode`);

--
-- Indexes for table `fb_events`
--
ALTER TABLE `fb_events`
  ADD PRIMARY KEY (`events_id`),
  ADD KEY `events_status` (`events_status`);

--
-- Indexes for table `fb_faq`
--
ALTER TABLE `fb_faq`
  ADD PRIMARY KEY (`faq_id`);

--
-- Indexes for table `fb_inquiry`
--
ALTER TABLE `fb_inquiry`
  ADD PRIMARY KEY (`inquiry_id`),
  ADD KEY `inquiry_status` (`inquiry_status`);

--
-- Indexes for table `fb_location`
--
ALTER TABLE `fb_location`
  ADD PRIMARY KEY (`location_id`),
  ADD KEY `location_status` (`location_status`);

--
-- Indexes for table `fb_logo`
--
ALTER TABLE `fb_logo`
  ADD PRIMARY KEY (`logo_id`),
  ADD KEY `logo_status` (`logo_status`);

--
-- Indexes for table `fb_newsletter`
--
ALTER TABLE `fb_newsletter`
  ADD PRIMARY KEY (`newsletter_id`),
  ADD KEY `newsletter_status` (`newsletter_status`);

--
-- Indexes for table `fb_order`
--
ALTER TABLE `fb_order`
  ADD PRIMARY KEY (`order_id`),
  ADD KEY `order_status` (`order_status`),
  ADD KEY `order_payment_status` (`order_payment_status`),
  ADD KEY `order_user_id` (`order_user_id`,`order_email`);

--
-- Indexes for table `fb_signup`
--
ALTER TABLE `fb_signup`
  ADD PRIMARY KEY (`signup_id`),
  ADD KEY `signup_type` (`signup_type`,`signup_email`,`signup_status`);

--
-- Indexes for table `fb_token`
--
ALTER TABLE `fb_token`
  ADD PRIMARY KEY (`token_id`),
  ADD KEY `token_user` (`token_user`,`token_user_id`,`token_status`);

--
-- Indexes for table `fb_user`
--
ALTER TABLE `fb_user`
  ADD PRIMARY KEY (`user_id`),
  ADD KEY `user_email` (`user_email`),
  ADD KEY `user_username` (`user_username`),
  ADD KEY `user_email_user_password` (`user_email`,`user_password`),
  ADD KEY `user_status_user_email_user_password` (`user_status`,`user_email`,`user_password`),
  ADD KEY `user_is_admin` (`user_is_admin`,`user_type`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `fb_add_spot`
--
ALTER TABLE `fb_add_spot`
  MODIFY `add_spot_id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `fb_admin_event`
--
ALTER TABLE `fb_admin_event`
  MODIFY `admin_event_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `fb_banner`
--
ALTER TABLE `fb_banner`
  MODIFY `banner_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `fb_cms_page`
--
ALTER TABLE `fb_cms_page`
  MODIFY `cms_page_id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `fb_cms_page1`
--
ALTER TABLE `fb_cms_page1`
  MODIFY `cms_page_id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `fb_cms_title`
--
ALTER TABLE `fb_cms_title`
  MODIFY `cms_title_id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `fb_config`
--
ALTER TABLE `fb_config`
  MODIFY `config_id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=785;

--
-- AUTO_INCREMENT for table `fb_country`
--
ALTER TABLE `fb_country`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=240;

--
-- AUTO_INCREMENT for table `fb_events`
--
ALTER TABLE `fb_events`
  MODIFY `events_id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `fb_faq`
--
ALTER TABLE `fb_faq`
  MODIFY `faq_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `fb_inquiry`
--
ALTER TABLE `fb_inquiry`
  MODIFY `inquiry_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `fb_location`
--
ALTER TABLE `fb_location`
  MODIFY `location_id` int(10) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `fb_logo`
--
ALTER TABLE `fb_logo`
  MODIFY `logo_id` int(10) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `fb_newsletter`
--
ALTER TABLE `fb_newsletter`
  MODIFY `newsletter_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `fb_order`
--
ALTER TABLE `fb_order`
  MODIFY `order_id` int(10) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT for table `fb_signup`
--
ALTER TABLE `fb_signup`
  MODIFY `signup_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

--
-- AUTO_INCREMENT for table `fb_token`
--
ALTER TABLE `fb_token`
  MODIFY `token_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- AUTO_INCREMENT for table `fb_user`
--
ALTER TABLE `fb_user`
  MODIFY `user_id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
