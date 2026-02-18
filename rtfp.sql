-- phpMyAdmin SQL Dump
-- version 5.1.3
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Feb 06, 2023 at 02:31 AM
-- Server version: 10.4.24-MariaDB
-- PHP Version: 7.3.16

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `miniproject`
--

-- --------------------------------------------------------

--
-- Table structure for table `company`
--

CREATE TABLE `company` (
  `companyname` varchar(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `company`
--

INSERT INTO `company` (`companyname`) VALUES
('amazon'),
('apple'),
('capgemini'),
('google'),
('infosys'),
('microsoft'),
('TCS');

-- --------------------------------------------------------

--
-- Table structure for table `marks`
--

  CREATE TABLE `marks` (
    `regdno` varchar(11) NOT NULL,
    `cgpa` float(10,2) DEFAULT 0.00,
    `backlogs` int(11) DEFAULT 0
  ) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `marks`
--

INSERT INTO `marks` (`regdno`, `cgpa`, `backlogs`) VALUES
('23B81A9901', 7.50, 0),
('23B81A9902', 7.20, 0),
('23B81A9903', 8.00, 1),
('23B81A9904', 7.00, 0),
('23B81A9905', 8.70, 0),
('23B81A9906', 7.00, 2),
('23B81A9907', 8.70, 0),
('23B81A9908', 9.00, 0),
('23B81A9909', 9.10, 0),
('23B81A9910', 7.90, 1),
('23B81A9911', 9.77, 0),
('23B81A9912', 9.20, 0),
('23B81A9913', 8.20, 1),
('23B81A9914', 7.00, 2),
('23B81A9915', 9.30, 0),
('23B81A9916', 7.90, 1),
('23B81A9917', 8.80, 0);

-- --------------------------------------------------------

--
-- Table structure for table `package`
--

CREATE TABLE `package` (
  `regdno` varchar(11) NOT NULL,
  `id` int(11) NOT NULL,
  `companyname` varchar(30) NOT NULL,
  `package` float NOT NULL,
  `file` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `package`
--

INSERT INTO `package` (`regdno`, `id`, `companyname`, `package`, `file`) VALUES
('23B81A9901', 123456, 'infosys', 7, '1156-Fundamentals of Network Security _ Beacon(2).pdf'),
('23B81A9902', 987654, 'TCS', 6, '7511-Fundamentals of Cloud Security _ Beacon(3).pdf'),
('23B81A9903', 987659, 'TCS', 5, '4610-final_certificate.pdf'),
('23B81A9904', 987644, 'capgemini', 9, '4610-final_certificate.pdf'),
('23B81A9908', 987637, 'apple',13, '4610-final_certificate.pdf'),
('23B81A9916', 987652, 'amazon', 9, '4610-final_certificate.pdf'),
('23B81A9911', 987687, 'microsoft', 20, '4610-final_certificate.pdf'),
('23B81A9915', 987699, 'infosys', 11, '4610-final_certificate.pdf'),
('23B81A9909', 987622, 'google', 13, '4610-final_certificate.pdf'),
('23B81A9910', 987611, 'capegemini', 9, '4610-final_certificate.pdf'),
('23B81A9914', 987639, 'TCS', 9, '4610-final_certificate.pdf'),
('23B81A9917', 987691, 'amazon', 9, '4610-final_certificate.pdf');

-- --------------------------------------------------------

--
-- Table structure for table `staff`
--

CREATE TABLE `staff` (
  `role` varchar(20) NOT NULL,
  `staff_name` varchar(40) NOT NULL,
  `password` varchar(40) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `staff`
--

INSERT INTO `staff` (`role`, `staff_name`, `password`) VALUES
('admin', 'admin', 'admin'),
('hod', 'hod', 'hod');

-- --------------------------------------------------------

--
-- Table structure for table `student`
--

CREATE TABLE `student` (
  `regdno` varchar(11) NOT NULL,
  `name` varchar(40) NOT NULL,
  `email` varchar(40) NOT NULL,
  `contact` bigint(11) NOT NULL,
  `dob` date NOT NULL,
  `password` varchar(60) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `student`
--

INSERT INTO `student` (`regdno`, `name`, `email`, `contact`, `dob`, `password`) VALUES
('23B81A9901', 'Ramu', 'ramu@gmail.com', 9757434756, '2005-10-07', 'Ramu'),
('23B81A9902', 'krishna', 'krishna@gmail.com', 9876543212, '2001-07-02', 'krishna'),
('23B81A9903', 'Raju', 'raju@gmail.com', 9876543213, '2001-07-03', 'Raju'),
('23B81A9904', 'Akshitha', 'akshitha@gmail.com', 9876543214, '2001-07-04', 'Akshitha'),
('23B81A9905', 'Ramya', 'ramya@gmail.com', 9866489788, '2002-07-08', 'Ramya'),
('23B81A9906', 'Ankitha', 'ankitha@gmail.com', 9876543264, '2001-07-21', 'Ankitha'),
('23B81A9907', 'Raghu', 'raghu@gmail.com', 9876543215, '2004-08-03', 'Raghu'),
('23B81A9908', 'Koushal', 'koushal@gmail.com', 9437289034, '2003-05-02', 'Koushal'),
('23B81A9909', 'Akhil', 'akhil@gmail.com', 7782345782, '2005-11-23', 'Akhil'),
('23B81A9910', 'Charan', 'charan@gmail.com', 8093459972, '2003-08-07', 'Charan'),
('23B81A9911', 'Poojitha', 'poojitha@gmail.com',9943782098, '2004-10-23', 'Poojitha'),
('23B81A9912', 'Viraj', 'viraj@gmail.com', 6305678902, '2003-07-15', 'Viraj'),
('23B81A9913', 'Yashna', 'yashna@gmail.com', 8902365321, '2002-03-18', 'Yashna'),
('23B81A9914', 'Kiranmai', 'kiranmai@gmail.com', 7690632156 , '2004-09-06', 'Kiranmai'),
('23B81A9915', 'Kishori', 'kishori@gmail.com', 9753468091 , '2001-12-20', 'Kishori'),
('23B81A9916', 'Shivani', 'shivani@gmail.com', 7590821456 , '2004-05-16', 'Shivani'),
('23B81A9917', 'Vamshi', 'vamshi@gmail.com', 8093216543, '2003-03-19', 'Vamshi');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `company`
--
ALTER TABLE `company`
  ADD PRIMARY KEY (`companyname`);

--
-- Indexes for table `marks`
--
ALTER TABLE `marks`
  ADD PRIMARY KEY (`regdno`),
  ADD KEY `regdno` (`regdno`);

--
-- Indexes for table `package`
--
ALTER TABLE `package`
  ADD PRIMARY KEY (`id`),
  ADD KEY `regdno` (`regdno`);

--
-- Indexes for table `staff`
--
ALTER TABLE `staff`
  ADD PRIMARY KEY (`role`);

--
-- Indexes for table `student`
--
ALTER TABLE `student`
  ADD PRIMARY KEY (`regdno`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `package`
--
ALTER TABLE `package`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=987660;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `marks`
--
ALTER TABLE `marks`
  ADD CONSTRAINT `marks` FOREIGN KEY (`regdno`) REFERENCES `student` (`regdno`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `package`
--
ALTER TABLE `package`
  ADD CONSTRAINT `regdno` FOREIGN KEY (`regdno`) REFERENCES `student` (`regdno`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
