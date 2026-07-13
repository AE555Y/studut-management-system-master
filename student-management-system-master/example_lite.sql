-- phpMyAdmin SQL Dump
-- version 4.9.0.1
-- https://www.phpmyadmin.net/
--
-- 主机： localhost
-- 生成日期： 2026-6-22 18:41:14
-- 服务器版本： 5.6.45-log
-- PHP 版本： 7.2.22

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
SET AUTOCOMMIT = 0;
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- 数据库： `hw`
--

-- --------------------------------------------------------

--
-- 表的结构 `course`
--

CREATE TABLE `course` (
  `cid` char(6) DEFAULT NULL,
  `cname` varchar(15) DEFAULT NULL,
  `credit` decimal(2,1) DEFAULT NULL,
  `cadd` varchar(20) DEFAULT NULL,
  `did` char(2) DEFAULT NULL,
  `tname` varchar(15) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- 转存表中的数据 `course`
--

INSERT INTO `course` (`cid`, `cname`, `credit`, `cadd`, `did`, `tname`) VALUES
('300001', '数据结构', '4.0', '教学楼甲A102', '01', '张伟'),
('300002', '物联网导论', '3.0', '教学楼甲A203', '01', '刘洋'),
('300003', '管理学原理', '3.0', '教学楼乙B105', '02', '陈静'),
('300004', '财务管理', '3.5', '教学楼乙B208', '02', '王磊'),
('300005', '环境科学导论', '3.0', '基础实验楼C101', '03', '赵芳'),
('300006', '计算机网络', '3.5', '教学楼甲A301', '01', '孙强'),
('300007', '数字媒体技术', '3.0', '教学楼甲A402', '01', '周敏');

-- --------------------------------------------------------

--
-- 表的结构 `department`
--

CREATE TABLE `department` (
  `did` char(2) DEFAULT NULL,
  `dname` varchar(15) NOT NULL,
  `dadd` varchar(30) DEFAULT NULL,
  `dmng` varchar(10) DEFAULT NULL,
  `dtel` varchar(15) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- 转存表中的数据 `department`
--

INSERT INTO `department` (`did`, `dname`, `dadd`, `dmng`, `dtel`) VALUES
('01', '计算机与网络安全学院', '教学楼甲A201', '陈建国', '13800138001'),
('02', '管理科学学院', '教学楼乙B305', '王丽华', '13800138002'),
('03', '生态环境学院', '基础实验楼C102', '李明辉', '13800138003');

-- --------------------------------------------------------

--
-- 表的结构 `major`
--

CREATE TABLE `major` (
  `did` char(2) DEFAULT NULL,
  `mname` varchar(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- 转存表中的数据 `major`
--

INSERT INTO `major` (`did`, `mname`) VALUES
('01', '物联网工程'),
('01', '数字媒体技术'),
('01', '智能科学与技术'),
('02', '财务管理'),
('02', '人力资源管理'),
('02', '物流管理'),
('03', '环境科学与工程');

-- --------------------------------------------------------

--
-- 表的结构 `student`
--

CREATE TABLE `student` (
  `sid` char(12) NOT NULL,
  `name` varchar(10) NOT NULL,
  `sex` char(1) NOT NULL,
  `age` varchar(3) DEFAULT NULL,
  `class` varchar(10) DEFAULT NULL,
  `idnum` char(18) DEFAULT NULL,
  `did` char(2) DEFAULT NULL,
  `email` char(30) DEFAULT NULL,
  `tel` char(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- 转存表中的数据 `student`
--

INSERT INTO `student` (`sid`, `name`, `sex`, `age`, `class`, `idnum`, `did`, `email`, `tel`) VALUES
('202419060101', '杨富程', '男', '18', '2024', '133120200010115867', '01', NULL, NULL),
('202319060205', '王乐', '男', '19', '2023', '123120200010115867', '01', NULL, NULL),
('202219060309', '夏一鑫', '男', '20', '2022', '120878200010177388', '01', NULL, NULL),
('202319060415', '赵六', '女', '19', '2023', '120492200112101327', '01', NULL, NULL);

-- --------------------------------------------------------

--
-- 表的结构 `student_course`
--

CREATE TABLE `student_course` (
  `sid` char(12) NOT NULL,
  `cid` char(6) NOT NULL,
  `score` int(3) DEFAULT NULL,
  `status` char(1) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- 转存表中的数据 `student_course`
--

INSERT INTO `student_course` (`sid`, `cid`, `score`, `status`) VALUES
('202319060205', '300001', 76, '0'),
('202419060101', '300002', 0, '0'),
('202419060101', '300003', NULL, '0'),
('202419060101', '300004', NULL, '0'),
('202419060101', '300002', 65, '1'),
('202419060101', '300005', NULL, '0'),
('202419060101', '300001', 99, '1'),
('202419060101', '300002', NULL, '1');
-- --------------------------------------------------------

--
-- 表的结构 `student_log`
--

CREATE TABLE `student_log` (
  `sid` varchar(12) DEFAULT NULL,
  `type` char(1) DEFAULT NULL,
  `reason` varchar(30) DEFAULT NULL,
  `detail` varchar(100) DEFAULT NULL,
  `logdate` date DEFAULT NULL,
  `addtime` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- 转存表中的数据 `student_log`
--

INSERT INTO `student_log` (`sid`, `type`, `reason`, `detail`, `logdate`, `addtime`) VALUES
('202319060205', '1', '数据库课程设计表现优秀', '读一本好书，就如同和一个高尚的人在交谈一样。', '2024-11-02', '2024-12-15 18:33:02'),
('202319060205', '1', '码代码', 'PHP是最好的语言!', '2024-11-22', '2024-11-22 17:52:10'),
('202319060205', '1', '科技创新奖', '计算机的发生，到底需要如何做到，不计算机的发生，又会如何产生。', '2024-11-05', '2024-11-25 14:11:46'),
('202419060101', '1', '数据库课程设计', '数据库课程设计表现优秀，获得非常高的评价.', '2024-12-06', '2024-12-21 23:21:10'),
('202419060101', '1', '在设计省份宣传大赛上获奖', '宣传自己的家乡，热爱家乡文化', '2024-12-12', '2024-12-06 10:25:54'),
('202419060101', '1', '编程比赛获一等奖', '编程能力优秀，获得了一等奖,是最好成绩', '2024-11-01', '2024-12-16 13:57:45'),
('202419060522', '1', '数据课程设计获奖', '设计的数据库功能齐全，在评比中获奖。', '2025-01-12', '2025-01-15 18:35:27'),
('202419060101', '0', '宿舍卫生扣分', '宿舍内卫生间未清理', '2025-02-12', '2025-02-15 19:24:49'),
('202419060101', '0', '上课迟到', '上课迟到一次,记过', '2026-05-10', '2026-05-16 14:49:29'),
('202419060101', '0', '宿舍违规', '使用违规电器，通报批评一次', '2026-05-12', '2026-05-16 14:28:42'),
('202419060101', '1', '排球比赛团体奖', '排球比赛团体奖', '2026-06-16', '2026-06-16 15:26:32'),
('202419060101', '0', '未按时回学校', '假期结束之后未按时回到学校上课', '2026-04-10', '2026-04-16 15:29:26'),
('202419060101', '1', '测试', '这是一个测试项', '2026-06-21', '2026-06-22 15:26:42');

-- --------------------------------------------------------

--
-- 表的结构 `user_admin`
--

CREATE TABLE `user_admin` (
  `adminID` varchar(15) DEFAULT NULL,
  `adminName` varchar(15) DEFAULT NULL,
  `pwd` char(32) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- 转存表中的数据 `user_admin`
--

INSERT INTO `user_admin` (`adminID`, `adminName`, `pwd`) VALUES
('admin', 'A先生', '21232f297a57a5a743894a0e4a801fc3');

-- --------------------------------------------------------

--
-- 表的结构 `user_student`
--

CREATE TABLE `user_student` (
  `sid` char(12) NOT NULL,
  `pwd` char(32) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- 转存表中的数据 `user_student`
--

INSERT INTO `user_student` (`sid`, `pwd`) VALUES
('202319060205', 'ba4b2802df460659e9d6d29206bfffa2'),
('202219060309', 'bbee4b099863546c5fd990778fcb7de1'),
('202319060415', '4e0814a1c4a760151f3aca25801fe8be'),
('202419060101', '834bd59018ac969c360c27c5fae4cf8c');

--
-- 转储表的索引
--

--
-- 表的索引 `course`
--
ALTER TABLE `course`
  ADD UNIQUE KEY `cid_2` (`cid`),
  ADD KEY `cid` (`cid`);

--
-- 表的索引 `department`
--
ALTER TABLE `department`
  ADD UNIQUE KEY `did_2` (`did`),
  ADD KEY `did` (`did`);

--
-- 表的索引 `major`
--
ALTER TABLE `major`
  ADD UNIQUE KEY `did_2` (`did`,`mname`),
  ADD KEY `did` (`did`);

--
-- 表的索引 `student`
--
ALTER TABLE `student`
  ADD PRIMARY KEY (`sid`),
  ADD UNIQUE KEY `sid` (`sid`);

--
-- 表的索引 `student_course`
--
ALTER TABLE `student_course`
  ADD KEY `sid` (`sid`),
  ADD KEY `cid` (`cid`);

--
-- 表的索引 `student_log`
--
ALTER TABLE `student_log`
  ADD KEY `sid` (`sid`);

--
-- 表的索引 `user_admin`
--
ALTER TABLE `user_admin`
  ADD KEY `adminID` (`adminID`);

--
-- 表的索引 `user_student`
--
ALTER TABLE `user_student`
  ADD UNIQUE KEY `sid` (`sid`),
  ADD KEY `sid_2` (`sid`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;