-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Hôte : 127.0.0.1
-- Généré le : ven. 29 août 2025 à 20:49
-- Version du serveur : 10.4.32-MariaDB
-- Version de PHP : 8.0.30

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de données : `careerpathway`
--

-- --------------------------------------------------------

--
-- Structure de la table `career_path`
--

CREATE TABLE `career_path` (
  `done` bit(1) NOT NULL,
  `employee_id` bigint(20) DEFAULT NULL,
  `id` bigint(20) NOT NULL,
  `description` varchar(1000) DEFAULT NULL,
  `name` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `career_path`
--

INSERT INTO `career_path` (`done`, `employee_id`, `id`, `description`, `name`) VALUES
(b'1', 2, 1, 'Un DevOps Engineer (ou Ingénieur DevOps) est un professionnel qui combine des compétences en développement logiciel et en infrastructure système pour automatiser, améliorer et fluidifier l\'ensemble du cycle de vie des applications : de la conception jusqu\'à la mise en production et la maintenance.', ' DevOps Engineer'),
(b'1', 3, 2, 'Le Senior Frontend Developer est responsable de la conception, du développement et de la maintenance des interfaces utilisateur performantes, réactives et accessibles. Il/elle intervient sur la partie visible des applications web ou mobiles en garantissant une expérience utilisateur optimale et une architecture frontend robuste.', 'Senior Frontend Developer'),
(b'1', 3, 8, 'hjgkjjgjgj', 'jhhjjhgjhg');

-- --------------------------------------------------------

--
-- Structure de la table `career_path_steps`
--

CREATE TABLE `career_path_steps` (
  `done` bit(1) NOT NULL,
  `career_path_id` bigint(20) NOT NULL,
  `id` bigint(20) NOT NULL,
  `required_skill_id` bigint(20) NOT NULL,
  `description` varchar(500) DEFAULT NULL,
  `title` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `career_path_steps`
--

INSERT INTO `career_path_steps` (`done`, `career_path_id`, `id`, `required_skill_id`, `description`, `title`) VALUES
(b'1', 1, 5, 18, 'Apprendre les bases du langage Java, qui est largement utilisé dans le développement backend d\'applications d\'entreprise. Comprendre la syntaxe Java, la programmation orientée objet (POO), les collections, les exceptions, et la gestion de fichiers. Ces compétences seront précieuses pour comprendre, déboguer ou automatiser les projets Java dans un contexte DevOps.', ' Learn Basic Programming Java'),
(b'1', 1, 6, 17, 'La culture DevOps est un ensemble de valeurs, pratiques et philosophies qui visent à rapprocher et à faire collaborer les équipes de développement logiciel (Dev) et les équipes d’exploitation (Ops). ', 'DevOps Culture'),
(b'1', 2, 7, 19, 'Comprendre la structure d’un projet Angular, les composants, templates, modules, et la syntaxe TypeScript. Créer une première application simple avec des composants affichant du contenu statique.\nCompétences requises :\n\nHTML, CSS, JavaScript / TypeScript\n\nConcepts de base Angular (composants, modules)', 'Apprendre les bases d’Angular'),
(b'1', 2, 8, 19, 'Découvrir les concepts fondamentaux : JSX, composants fonctionnels, props, et state. Créer une simple application affichant du contenu dynamique.\nCompétences requises :\n\nHTML, CSS, JavaScript (ES6+)\n\nJSX\n\nCréation de composants fonctionnels\n\nUtilisation des props et du state local', 'Comprendre les bases de React'),
(b'1', 8, 14, 18, 'kjhklhkhkj', 'hjgjkgjghjk');

-- --------------------------------------------------------

--
-- Structure de la table `certifications`
--

CREATE TABLE `certifications` (
  `career_id` bigint(20) DEFAULT NULL,
  `certification_date` datetime(6) DEFAULT NULL,
  `id` bigint(20) NOT NULL,
  `user_id` bigint(20) DEFAULT NULL,
  `certificate_url` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `certifications`
--

INSERT INTO `certifications` (`career_id`, `certification_date`, `id`, `user_id`, `certificate_url`) VALUES
(2, '2025-05-27 16:51:37.000000', 1, 3, 'http://localhost:8800/uploads/certificate_Senior_Frontend_Developer_2_3.pdf'),
(1, '2025-05-27 17:19:36.000000', 2, 2, 'http://localhost:8800/uploads/certificate__DevOps_Engineer_1_2.pdf'),
(8, '2025-05-27 18:13:18.000000', 7, 3, 'http://localhost:8800/uploads/certificate_jhhjjhgjhg_8_3.pdf');

-- --------------------------------------------------------

--
-- Structure de la table `course`
--

CREATE TABLE `course` (
  `created_date` date DEFAULT NULL,
  `type` tinyint(4) DEFAULT NULL,
  `id` bigint(20) NOT NULL,
  `category` varchar(255) DEFAULT NULL,
  `description` varchar(255) DEFAULT NULL,
  `title` varchar(255) DEFAULT NULL,
  `url` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `course`
--

INSERT INTO `course` (`created_date`, `type`, `id`, `category`, `description`, `title`, `url`) VALUES
('2025-05-26', 1, 2, 'Gestion des conflits', '7 étapes pour un bon climat', 'Gestion des conflits en entreprise', 'http://localhost:8800/uploads/videoplayback.mp4'),
('2025-05-26', 1, 3, 'Gestion du stress', 'Stress, anxiété, trac… Le docteur Dominique Servant, psychiatre au CHU de Lille répond à toutes vos vos questions sur le stress et sur la gestion du stress pour y faire face.\r\n', 'Tout savoir sur le stress et comment y faire face', 'http://localhost:8800/uploads/Tout savoir sur le stress et comment y faire face.mp4'),
('2025-05-26', 0, 4, 'JAVA', 'avanced java ', 'Java ', 'http://localhost:8800/uploads/Advanced java (2015).pdf'),
('2025-05-27', 0, 5, 'DevOps', 'The DevOps is the combination of two words, one is Development and other \r\nis Operations. It is a culture to promote the development and operation process \r\ncollectively.', 'DevOps', 'http://localhost:8800/uploads/DEVOPS INDEX.pdf'),
('2025-05-27', 0, 6, 'DevOps', ' cloud azur pratique', 'Cloud Azur', 'http://localhost:8800/uploads/Azure.pdf'),
('2025-05-27', 0, 7, 'Front end', 'Angular est un framework open-source développé par Google pour la création d\'applications web dynamiques, modulaires et performantes. Il est basé sur TypeScript, un surensemble de JavaScript.', 'Angular', 'http://localhost:8800/uploads/developing-with-angular.pdf'),
('2025-05-27', 0, 8, 'Front end', 'React est une bibliothèque JavaScript open-source développée par Meta (Facebook), utilisée pour construire des interfaces utilisateur rapides, interactives et réactives, en particulier pour les applications web à page unique (SPA).', 'React Js', 'http://localhost:8800/uploads/How To Code in React.js.pdf'),
('2025-08-24', 0, 9, 'Prise de décision', 'qfdgqdgfds', 'fdsf', 'http://localhost:8800/uploads/Application2 Keyclock.pdf');

-- --------------------------------------------------------

--
-- Structure de la table `employees`
--

CREATE TABLE `employees` (
  `id` bigint(20) NOT NULL,
  `department` varchar(255) DEFAULT NULL,
  `job_title` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `employees`
--

INSERT INTO `employees` (`id`, `department`, `job_title`) VALUES
(1, 'DSI', 'Directeur SI'),
(2, 'SI', 'Java Backend Developper'),
(3, 'SI', 'Test Validation');

-- --------------------------------------------------------

--
-- Structure de la table `employee_goal`
--

CREATE TABLE `employee_goal` (
  `status` tinyint(4) DEFAULT NULL,
  `supported` bit(1) NOT NULL,
  `target_date` date DEFAULT NULL,
  `type` tinyint(4) DEFAULT NULL,
  `employee_id` bigint(20) DEFAULT NULL,
  `id` bigint(20) NOT NULL,
  `goal_description` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Structure de la table `mentors`
--

CREATE TABLE `mentors` (
  `years_of_experience` int(11) DEFAULT NULL,
  `id` bigint(20) NOT NULL,
  `expertise_area` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `mentors`
--

INSERT INTO `mentors` (`years_of_experience`, `id`, `expertise_area`) VALUES
(20, 4, 'Phd IT');

-- --------------------------------------------------------

--
-- Structure de la table `mentorships`
--

CREATE TABLE `mentorships` (
  `status` tinyint(4) DEFAULT NULL,
  `end_date` datetime(6) DEFAULT NULL,
  `id` bigint(20) NOT NULL,
  `mentee_id` bigint(20) DEFAULT NULL,
  `mentor_id` bigint(20) DEFAULT NULL,
  `start_date` datetime(6) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `mentorships`
--

INSERT INTO `mentorships` (`status`, `end_date`, `id`, `mentee_id`, `mentor_id`, `start_date`) VALUES
(0, NULL, 3, 3, 4, '2025-08-24 14:58:50.000000');

-- --------------------------------------------------------

--
-- Structure de la table `mentorship_feedbacks`
--

CREATE TABLE `mentorship_feedbacks` (
  `rating` int(11) DEFAULT NULL,
  `feedback_date` datetime(6) DEFAULT NULL,
  `id` bigint(20) NOT NULL,
  `mentorship_id` bigint(20) DEFAULT NULL,
  `feedback` varchar(1000) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Structure de la table `messages`
--

CREATE TABLE `messages` (
  `is_read` bit(1) DEFAULT NULL,
  `id` bigint(20) NOT NULL,
  `receiver_id` bigint(20) NOT NULL,
  `sender_id` bigint(20) NOT NULL,
  `timestamp` datetime(6) DEFAULT NULL,
  `content` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `messages`
--

INSERT INTO `messages` (`is_read`, `id`, `receiver_id`, `sender_id`, `timestamp`, `content`) VALUES
(b'1', 1, 4, 3, '2025-08-24 15:00:06.000000', 'hi'),
(b'1', 2, 3, 4, '2025-08-24 15:00:53.000000', 'hello zineb'),
(b'1', 3, 3, 4, '2025-08-24 15:01:00.000000', 'How Are you'),
(b'1', 4, 3, 4, '2025-08-24 15:01:07.000000', '?\n');

-- --------------------------------------------------------

--
-- Structure de la table `notification`
--

CREATE TABLE `notification` (
  `is_read` bit(1) DEFAULT NULL,
  `id` bigint(20) NOT NULL,
  `sent_at` datetime(6) DEFAULT NULL,
  `user_id` bigint(20) DEFAULT NULL,
  `message` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `notification`
--

INSERT INTO `notification` (`is_read`, `id`, `sent_at`, `user_id`, `message`) VALUES
(b'1', 1, '2025-05-27 12:39:19.000000', 2, 'New career path assigned to u, check ur career paths list now!'),
(b'1', 2, '2025-05-27 12:41:00.000000', 3, 'New career path assigned to u, check ur career paths list now!'),
(b'1', 3, '2025-05-27 12:47:04.000000', 4, 'U have new connection request from Employee(department=SI, jobTitle=Java Backend Developper), check it in mentorship list now'),
(b'1', 4, '2025-05-27 12:48:22.000000', 4, 'U have new connection request from Employee(department=SI, jobTitle=Java Backend Developper), check it in mentorship list now'),
(b'0', 5, '2025-05-27 16:49:55.000000', 2, 'Ur career path  DevOps Engineer have been updated, check ur carer paths list now!'),
(b'1', 6, '2025-05-27 16:50:06.000000', 3, 'Ur career path Senior Frontend Developer have been updated, check ur carer paths list now!'),
(b'1', 7, '2025-05-27 16:51:19.000000', 3, 'New training program generated for you based on ur skill assessment JAVA!'),
(b'1', 8, '2025-05-27 16:51:37.000000', 1, 'Zineb Slaiba career path certification has been successfully generated'),
(b'1', 9, '2025-05-27 17:19:36.000000', 1, 'zoubire halli career path certification has been successfully generated'),
(b'1', 10, '2025-05-27 17:49:54.000000', 3, 'New career path assigned to u, check ur career paths list now!'),
(b'1', 11, '2025-05-27 17:52:33.000000', 1, 'Zineb Slaiba career path certification has been successfully generated'),
(b'1', 12, '2025-05-27 17:59:04.000000', 3, 'New career path assigned to u, check ur career paths list now!'),
(b'1', 13, '2025-05-27 18:01:30.000000', 3, 'New career path assigned to u, check ur career paths list now!'),
(b'1', 14, '2025-05-27 18:01:36.000000', 1, 'Zineb Slaiba career path certification has been successfully generated'),
(b'1', 15, '2025-05-27 18:05:30.000000', 3, 'New career path assigned to u, check ur career paths list now!'),
(b'1', 16, '2025-05-27 18:06:03.000000', 1, 'Zineb Slaiba career path certification has been successfully generated'),
(b'1', 17, '2025-05-27 18:09:33.000000', 3, 'New career path assigned to u, check ur career paths list now!'),
(b'1', 18, '2025-05-27 18:09:41.000000', 1, 'Zineb Slaiba career path certification has been successfully generated'),
(b'1', 19, '2025-05-27 18:12:10.000000', 3, 'New career path assigned to u, check ur career paths list now!'),
(b'1', 20, '2025-05-27 18:13:18.000000', 1, 'Zineb Slaiba career path certification has been successfully generated'),
(b'1', 21, '2025-08-24 14:55:43.000000', 3, 'New training program generated for you based on ur skill assessment JAVA!'),
(b'1', 22, '2025-08-24 14:58:50.000000', 4, 'U have new connection request from Employee(department=SI, jobTitle=Test Validation), check it in mentorship list now'),
(b'1', 23, NULL, 3, 'Mentor Mr.Belghini has activated this mentorship'),
(b'1', 24, '2025-08-24 15:00:06.000000', 4, 'You have a new message from mentor Mr.Slaiba'),
(b'1', 25, '2025-08-24 15:00:53.000000', 3, 'You have a new message from mentor Mr.Belghini'),
(b'1', 26, '2025-08-24 15:01:00.000000', 3, 'You have a new message from mentor Mr.Belghini'),
(b'1', 27, '2025-08-24 15:01:07.000000', 3, 'You have a new message from mentor Mr.Belghini');

-- --------------------------------------------------------

--
-- Structure de la table `questionnaires`
--

CREATE TABLE `questionnaires` (
  `id` bigint(20) NOT NULL,
  `skill_id` bigint(20) NOT NULL,
  `correct_answer` varchar(255) NOT NULL,
  `question_text` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `questionnaires`
--

INSERT INTO `questionnaires` (`id`, `skill_id`, `correct_answer`, `question_text`) VALUES
(32, 18, 'b) class', 'Quel mot-clé est utilisé pour définir une classe en Java ?'),
(33, 18, 'b) Initialiser l’objet', '2. Quel est le rôle du constructeur dans une classe Java ?'),
(34, 18, 'a) finalize()', '3. Quelle méthode est appelée automatiquement lors de la destruction d’un objet en Java ?');

-- --------------------------------------------------------

--
-- Structure de la table `question_options`
--

CREATE TABLE `question_options` (
  `questionnaire_id` bigint(20) NOT NULL,
  `option` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `question_options`
--

INSERT INTO `question_options` (`questionnaire_id`, `option`) VALUES
(32, 'a) function'),
(32, 'b) class'),
(32, 'c) object'),
(32, 'd) struct'),
(33, 'a) Détruire l’objet'),
(33, 'b) Initialiser l’objet'),
(33, 'c) Appeler des méthodes statiques'),
(33, 'd) Déclarer des variables'),
(34, 'a) finalize()'),
(34, 'b) destroy()'),
(34, 'c) delete()'),
(34, 'd) cleanup()');

-- --------------------------------------------------------

--
-- Structure de la table `resource`
--

CREATE TABLE `resource` (
  `type` tinyint(4) DEFAULT NULL,
  `id` bigint(20) NOT NULL,
  `category` varchar(255) DEFAULT NULL,
  `image` varchar(255) DEFAULT NULL,
  `resource_url` varchar(255) DEFAULT NULL,
  `title` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `resource`
--

INSERT INTO `resource` (`type`, `id`, `category`, `image`, `resource_url`, `title`) VALUES
(3, 1, 'Java', 'http://localhost:8800/uploads/java.png', 'https://www.youtube.com/playlist?list=PLrSOXFDHBtfHkq8dd3BbSaopVgRSYtgPv', 'Java'),
(3, 2, 'Frontend', 'http://localhost:8800/uploads/ng-image.jpg', 'https://www.youtube.com/playlist?list=PLrbLGOB571zeR7FUQifKmjUpT4ImldCPt', 'Angular'),
(3, 3, 'Frontend', 'http://localhost:8800/uploads/react.png', 'https://www.youtube.com/playlist?list=PLC3y8-rFHvwgg3vaYJgHGnModB54rxOk3', 'React Js');

-- --------------------------------------------------------

--
-- Structure de la table `skills`
--

CREATE TABLE `skills` (
  `id` bigint(20) NOT NULL,
  `description` varchar(500) DEFAULT NULL,
  `category` varchar(255) DEFAULT NULL,
  `name` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `skills`
--

INSERT INTO `skills` (`id`, `description`, `category`, `name`) VALUES
(6, 'Capacité à bien communiquer à l\'oral et à l\'écrit, essentielle pour travailler en équipe', 'Soft Skills', 'Communication'),
(7, 'Capacité à gérer efficacement son temps et à prioriser les tâches', 'Soft Skills', 'Gestion du temps'),
(8, 'Aptitude à s’adapter rapidement à de nouvelles situations et technologies', 'Soft Skills', 'Adaptabilité'),
(9, 'Capacité à résoudre des problèmes de manière créative et efficace', 'Soft Skills', 'Résolution de problèmes'),
(10, 'Travail collaboratif et esprit d’équipe pour atteindre les objectifs communs', 'Soft Skills', 'Esprit d\'équipe'),
(11, 'Capacité à rester calme et performant sous pression', 'Soft Skills', 'Gestion du stress'),
(12, 'Être autonome et prendre des initiatives dans son travail', 'Soft Skills', 'Autonomie'),
(13, 'Capacité à inspirer et motiver une équipe vers un objectif commun', 'Leadership', 'Inspiration'),
(14, 'Prise de décisions efficaces et responsables en situation complexe', 'Leadership', 'Prise de décision'),
(15, 'Gestion des conflits de manière constructive et diplomatique', 'Leadership', 'Gestion des conflits'),
(16, 'Développement des talents et accompagnement des membres de l’équipe', 'Leadership', 'Coaching'),
(17, 'DevOps est une méthodologie qui combine les pratiques de développement logiciel (Dev) et des opérations informatiques (Ops) pour améliorer la collaboration entre les équipes, automatiser les processus de déploiement, et accélérer la livraison des applications. L’objectif principal de DevOps est de fournir des logiciels de meilleure qualité plus rapidement en intégrant le développement, les tests, la livraison, et la surveillance dans un pipeline continu.', 'Technical', 'DevOps'),
(18, 'Java est un langage de programmation orienté objet, robuste et portable, largement utilisé pour développer des applications multiplateformes. Grâce à sa machine virtuelle (JVM), le code Java peut s’exécuter sur différentes plateformes sans modification. Java est employé pour créer des applications web, mobiles, desktop, ainsi que des systèmes embarqués. Il offre une riche bibliothèque standard, une gestion automatique de la mémoire (garbage collection)', 'Technical', 'JAVA'),
(19, 'Le Front-end désigne la partie visible d\'une application web ou mobile, c’est-à-dire l’interface utilisateur (UI) avec laquelle les utilisateurs interagissent directement.', 'Technical', 'Front end');

-- --------------------------------------------------------

--
-- Structure de la table `skill_assessments`
--

CREATE TABLE `skill_assessments` (
  `score` int(11) DEFAULT NULL,
  `assessment_date` datetime(6) DEFAULT NULL,
  `id` bigint(20) NOT NULL,
  `skill_id` bigint(20) NOT NULL,
  `user_id` bigint(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `skill_assessments`
--

INSERT INTO `skill_assessments` (`score`, `assessment_date`, `id`, `skill_id`, `user_id`) VALUES
(66, '2025-05-27 16:51:19.000000', 1, 18, 3),
(66, '2025-08-24 14:55:43.000000', 2, 18, 3);

-- --------------------------------------------------------

--
-- Structure de la table `skill_gaps`
--

CREATE TABLE `skill_gaps` (
  `assessment_id` bigint(20) NOT NULL,
  `skill_gap` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `skill_gaps`
--

INSERT INTO `skill_gaps` (`assessment_id`, `skill_gap`) VALUES
(1, '3. Quelle méthode est appelée automatiquement lors de la destruction d’un objet en Java ?'),
(2, '3. Quelle méthode est appelée automatiquement lors de la destruction d’un objet en Java ?');

-- --------------------------------------------------------

--
-- Structure de la table `strengths`
--

CREATE TABLE `strengths` (
  `assessment_id` bigint(20) NOT NULL,
  `strength` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `strengths`
--

INSERT INTO `strengths` (`assessment_id`, `strength`) VALUES
(1, 'Quel mot-clé est utilisé pour définir une classe en Java ?'),
(1, '2. Quel est le rôle du constructeur dans une classe Java ?'),
(2, 'Quel mot-clé est utilisé pour définir une classe en Java ?'),
(2, '2. Quel est le rôle du constructeur dans une classe Java ?');

-- --------------------------------------------------------

--
-- Structure de la table `trainings`
--

CREATE TABLE `trainings` (
  `duration` int(11) NOT NULL,
  `level` tinyint(4) NOT NULL,
  `created_date` datetime(6) NOT NULL,
  `id` bigint(20) NOT NULL,
  `user_id` bigint(20) NOT NULL,
  `description` varchar(1000) DEFAULT NULL,
  `provider` varchar(255) NOT NULL,
  `title` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `trainings`
--

INSERT INTO `trainings` (`duration`, `level`, `created_date`, `id`, `user_id`, `description`, `provider`, `title`) VALUES
(10, 1, '2025-05-27 16:51:19.000000', 1, 3, 'This training program is designed to improve your JAVA skills by focusing on the following areas: 3. Quelle méthode est appelée automatiquement lors de la destruction d’un objet en Java ?. It will also address the following skill gaps: 3. Quelle méthode est appelée automatiquement lors de la destruction d’un objet en Java ?.', 'Career Pathway Training Provider', 'JAVA: Mastering 3. Quelle méthode est appelée automatiquement lors de la destruction d’un objet en Java ?'),
(10, 1, '2025-08-24 14:55:43.000000', 2, 3, 'This training program is designed to improve your JAVA skills by focusing on the following areas: 3. Quelle méthode est appelée automatiquement lors de la destruction d’un objet en Java ?. It will also address the following skill gaps: 3. Quelle méthode est appelée automatiquement lors de la destruction d’un objet en Java ?.', 'Career Pathway Training Provider', 'JAVA: Mastering 3. Quelle méthode est appelée automatiquement lors de la destruction d’un objet en Java ?');

-- --------------------------------------------------------

--
-- Structure de la table `training_skills`
--

CREATE TABLE `training_skills` (
  `training_id` bigint(20) NOT NULL,
  `skills_covered` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `training_skills`
--

INSERT INTO `training_skills` (`training_id`, `skills_covered`) VALUES
(1, 'JAVA'),
(2, 'JAVA');

-- --------------------------------------------------------

--
-- Structure de la table `users`
--

CREATE TABLE `users` (
  `created_at` datetime(6) DEFAULT NULL,
  `id` bigint(20) NOT NULL,
  `first_name` varchar(100) NOT NULL,
  `last_name` varchar(100) NOT NULL,
  `email` varchar(255) NOT NULL,
  `img_url` varchar(255) DEFAULT NULL,
  `password` varchar(255) NOT NULL,
  `role` enum('ADMIN','EMPLOYEE','MENTOR') DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `users`
--

INSERT INTO `users` (`created_at`, `id`, `first_name`, `last_name`, `email`, `img_url`, `password`, `role`) VALUES
('2025-05-26 18:42:46.000000', 1, 'mhammed', 'elkhalfi', 'mhammedelkhalfi@gmail.com', 'http://localhost:8800/uploads/elon.jpg', '91187436cdb34a21ea95cd9e84ab7e9fbbfd0750b618d956a91b56deb54d2439', 'ADMIN'),
('2025-05-26 18:45:32.000000', 2, 'zoubire', 'halli', 'zoubirehalli@gmail.com', 'http://localhost:8800/uploads/mark.jpg', '91187436cdb34a21ea95cd9e84ab7e9fbbfd0750b618d956a91b56deb54d2439', 'EMPLOYEE'),
('2025-05-26 18:47:17.000000', 3, 'Zineb', 'Slaiba', 'zinebslaiba@gmail.com', 'http://localhost:8800/uploads/zineb.jpg', '91187436cdb34a21ea95cd9e84ab7e9fbbfd0750b618d956a91b56deb54d2439', 'EMPLOYEE'),
('2025-05-26 18:49:13.000000', 4, 'Nouar', 'Belghini', 'nouarbelghini@gmail.com', 'http://localhost:8800/uploads/belghini.png', '91187436cdb34a21ea95cd9e84ab7e9fbbfd0750b618d956a91b56deb54d2439', 'MENTOR');

-- --------------------------------------------------------

--
-- Structure de la table `weaknesses`
--

CREATE TABLE `weaknesses` (
  `assessment_id` bigint(20) NOT NULL,
  `weakness` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `weaknesses`
--

INSERT INTO `weaknesses` (`assessment_id`, `weakness`) VALUES
(1, '3. Quelle méthode est appelée automatiquement lors de la destruction d’un objet en Java ?'),
(2, '3. Quelle méthode est appelée automatiquement lors de la destruction d’un objet en Java ?');

--
-- Index pour les tables déchargées
--

--
-- Index pour la table `career_path`
--
ALTER TABLE `career_path`
  ADD PRIMARY KEY (`id`),
  ADD KEY `FK16m661x9gjuwdttgse5waudw3` (`employee_id`);

--
-- Index pour la table `career_path_steps`
--
ALTER TABLE `career_path_steps`
  ADD PRIMARY KEY (`id`),
  ADD KEY `FK3celb7i46fuk7pghhia2ci89d` (`career_path_id`);

--
-- Index pour la table `certifications`
--
ALTER TABLE `certifications`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `UKc2j7ryptcqpu2yypftpdwbesc` (`career_id`),
  ADD KEY `FKbfsgbyyudnkdkf6julrlp6od0` (`user_id`);

--
-- Index pour la table `course`
--
ALTER TABLE `course`
  ADD PRIMARY KEY (`id`);

--
-- Index pour la table `employees`
--
ALTER TABLE `employees`
  ADD PRIMARY KEY (`id`);

--
-- Index pour la table `employee_goal`
--
ALTER TABLE `employee_goal`
  ADD PRIMARY KEY (`id`),
  ADD KEY `FK92p5ak84j8mge90ywwim1rlrr` (`employee_id`);

--
-- Index pour la table `mentors`
--
ALTER TABLE `mentors`
  ADD PRIMARY KEY (`id`);

--
-- Index pour la table `mentorships`
--
ALTER TABLE `mentorships`
  ADD PRIMARY KEY (`id`),
  ADD KEY `FKhsb5aatljmrs1upayyxrqfxrn` (`mentee_id`),
  ADD KEY `FKpalfyuenepsdpn9cwpcskgp1n` (`mentor_id`);

--
-- Index pour la table `mentorship_feedbacks`
--
ALTER TABLE `mentorship_feedbacks`
  ADD PRIMARY KEY (`id`),
  ADD KEY `FKfq62qsjybrbri7eqd6p1f39p7` (`mentorship_id`);

--
-- Index pour la table `messages`
--
ALTER TABLE `messages`
  ADD PRIMARY KEY (`id`),
  ADD KEY `FKt05r0b6n0iis8u7dfna4xdh73` (`receiver_id`),
  ADD KEY `FK4ui4nnwntodh6wjvck53dbk9m` (`sender_id`);

--
-- Index pour la table `notification`
--
ALTER TABLE `notification`
  ADD PRIMARY KEY (`id`),
  ADD KEY `FKnk4ftb5am9ubmkv1661h15ds9` (`user_id`);

--
-- Index pour la table `questionnaires`
--
ALTER TABLE `questionnaires`
  ADD PRIMARY KEY (`id`),
  ADD KEY `FKduih5xuifxd2y4rorl811827w` (`skill_id`);

--
-- Index pour la table `question_options`
--
ALTER TABLE `question_options`
  ADD KEY `FKd32y45kwut1kcv90odr2egub9` (`questionnaire_id`);

--
-- Index pour la table `resource`
--
ALTER TABLE `resource`
  ADD PRIMARY KEY (`id`);

--
-- Index pour la table `skills`
--
ALTER TABLE `skills`
  ADD PRIMARY KEY (`id`);

--
-- Index pour la table `skill_assessments`
--
ALTER TABLE `skill_assessments`
  ADD PRIMARY KEY (`id`),
  ADD KEY `FKsq15jsfqq80fa6ey0aduitouk` (`skill_id`),
  ADD KEY `FK3mm3fp2lcdw2b7ec3jqjy7p97` (`user_id`);

--
-- Index pour la table `skill_gaps`
--
ALTER TABLE `skill_gaps`
  ADD KEY `FKisl80f5m9txdnbykjmodi6akp` (`assessment_id`);

--
-- Index pour la table `strengths`
--
ALTER TABLE `strengths`
  ADD KEY `FKrhmhq9vbje7i4dwilc1gtdp3p` (`assessment_id`);

--
-- Index pour la table `trainings`
--
ALTER TABLE `trainings`
  ADD PRIMARY KEY (`id`),
  ADD KEY `FK32ir33u28fo97252hksjvlubp` (`user_id`);

--
-- Index pour la table `training_skills`
--
ALTER TABLE `training_skills`
  ADD KEY `FKf9ju7wm2r66kuy0t4tvg7tgg6` (`training_id`);

--
-- Index pour la table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `UK6dotkott2kjsp8vw4d0m25fb7` (`email`);

--
-- Index pour la table `weaknesses`
--
ALTER TABLE `weaknesses`
  ADD KEY `FKrhr6ww35g7q8h6eia36c241rt` (`assessment_id`);

--
-- AUTO_INCREMENT pour les tables déchargées
--

--
-- AUTO_INCREMENT pour la table `career_path`
--
ALTER TABLE `career_path`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT pour la table `career_path_steps`
--
ALTER TABLE `career_path_steps`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- AUTO_INCREMENT pour la table `certifications`
--
ALTER TABLE `certifications`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT pour la table `course`
--
ALTER TABLE `course`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT pour la table `employee_goal`
--
ALTER TABLE `employee_goal`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT pour la table `mentorships`
--
ALTER TABLE `mentorships`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT pour la table `mentorship_feedbacks`
--
ALTER TABLE `mentorship_feedbacks`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT pour la table `messages`
--
ALTER TABLE `messages`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT pour la table `notification`
--
ALTER TABLE `notification`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=28;

--
-- AUTO_INCREMENT pour la table `questionnaires`
--
ALTER TABLE `questionnaires`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=35;

--
-- AUTO_INCREMENT pour la table `resource`
--
ALTER TABLE `resource`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT pour la table `skills`
--
ALTER TABLE `skills`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=20;

--
-- AUTO_INCREMENT pour la table `skill_assessments`
--
ALTER TABLE `skill_assessments`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT pour la table `trainings`
--
ALTER TABLE `trainings`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT pour la table `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- Contraintes pour les tables déchargées
--

--
-- Contraintes pour la table `career_path`
--
ALTER TABLE `career_path`
  ADD CONSTRAINT `FK16m661x9gjuwdttgse5waudw3` FOREIGN KEY (`employee_id`) REFERENCES `users` (`id`);

--
-- Contraintes pour la table `career_path_steps`
--
ALTER TABLE `career_path_steps`
  ADD CONSTRAINT `FK3celb7i46fuk7pghhia2ci89d` FOREIGN KEY (`career_path_id`) REFERENCES `career_path` (`id`);

--
-- Contraintes pour la table `certifications`
--
ALTER TABLE `certifications`
  ADD CONSTRAINT `FKbfsgbyyudnkdkf6julrlp6od0` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`),
  ADD CONSTRAINT `FKlvvilbjahorj7rx3ew3l981lc` FOREIGN KEY (`career_id`) REFERENCES `career_path` (`id`);

--
-- Contraintes pour la table `employees`
--
ALTER TABLE `employees`
  ADD CONSTRAINT `FKd6th9xowehhf1kmmq1dsseq28` FOREIGN KEY (`id`) REFERENCES `users` (`id`);

--
-- Contraintes pour la table `employee_goal`
--
ALTER TABLE `employee_goal`
  ADD CONSTRAINT `FK92p5ak84j8mge90ywwim1rlrr` FOREIGN KEY (`employee_id`) REFERENCES `users` (`id`);

--
-- Contraintes pour la table `mentors`
--
ALTER TABLE `mentors`
  ADD CONSTRAINT `FK66tdjct7ovjnmqnqop9st4nw` FOREIGN KEY (`id`) REFERENCES `users` (`id`);

--
-- Contraintes pour la table `mentorships`
--
ALTER TABLE `mentorships`
  ADD CONSTRAINT `FKhsb5aatljmrs1upayyxrqfxrn` FOREIGN KEY (`mentee_id`) REFERENCES `users` (`id`),
  ADD CONSTRAINT `FKpalfyuenepsdpn9cwpcskgp1n` FOREIGN KEY (`mentor_id`) REFERENCES `users` (`id`);

--
-- Contraintes pour la table `mentorship_feedbacks`
--
ALTER TABLE `mentorship_feedbacks`
  ADD CONSTRAINT `FKfq62qsjybrbri7eqd6p1f39p7` FOREIGN KEY (`mentorship_id`) REFERENCES `mentorships` (`id`);

--
-- Contraintes pour la table `messages`
--
ALTER TABLE `messages`
  ADD CONSTRAINT `FK4ui4nnwntodh6wjvck53dbk9m` FOREIGN KEY (`sender_id`) REFERENCES `users` (`id`),
  ADD CONSTRAINT `FKt05r0b6n0iis8u7dfna4xdh73` FOREIGN KEY (`receiver_id`) REFERENCES `users` (`id`);

--
-- Contraintes pour la table `notification`
--
ALTER TABLE `notification`
  ADD CONSTRAINT `FKnk4ftb5am9ubmkv1661h15ds9` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`);

--
-- Contraintes pour la table `questionnaires`
--
ALTER TABLE `questionnaires`
  ADD CONSTRAINT `FKduih5xuifxd2y4rorl811827w` FOREIGN KEY (`skill_id`) REFERENCES `skills` (`id`);

--
-- Contraintes pour la table `question_options`
--
ALTER TABLE `question_options`
  ADD CONSTRAINT `FKd32y45kwut1kcv90odr2egub9` FOREIGN KEY (`questionnaire_id`) REFERENCES `questionnaires` (`id`);

--
-- Contraintes pour la table `skill_assessments`
--
ALTER TABLE `skill_assessments`
  ADD CONSTRAINT `FK3mm3fp2lcdw2b7ec3jqjy7p97` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`),
  ADD CONSTRAINT `FKsq15jsfqq80fa6ey0aduitouk` FOREIGN KEY (`skill_id`) REFERENCES `skills` (`id`);

--
-- Contraintes pour la table `skill_gaps`
--
ALTER TABLE `skill_gaps`
  ADD CONSTRAINT `FKisl80f5m9txdnbykjmodi6akp` FOREIGN KEY (`assessment_id`) REFERENCES `skill_assessments` (`id`);

--
-- Contraintes pour la table `strengths`
--
ALTER TABLE `strengths`
  ADD CONSTRAINT `FKrhmhq9vbje7i4dwilc1gtdp3p` FOREIGN KEY (`assessment_id`) REFERENCES `skill_assessments` (`id`);

--
-- Contraintes pour la table `trainings`
--
ALTER TABLE `trainings`
  ADD CONSTRAINT `FK32ir33u28fo97252hksjvlubp` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`);

--
-- Contraintes pour la table `training_skills`
--
ALTER TABLE `training_skills`
  ADD CONSTRAINT `FKf9ju7wm2r66kuy0t4tvg7tgg6` FOREIGN KEY (`training_id`) REFERENCES `trainings` (`id`);

--
-- Contraintes pour la table `weaknesses`
--
ALTER TABLE `weaknesses`
  ADD CONSTRAINT `FKrhr6ww35g7q8h6eia36c241rt` FOREIGN KEY (`assessment_id`) REFERENCES `skill_assessments` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
