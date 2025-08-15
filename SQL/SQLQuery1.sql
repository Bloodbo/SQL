-- Таблица Пациентов
CREATE TABLE Patients (
    PatientID INT IDENTITY(1,1) PRIMARY KEY, -- Уникальный идентификатор пациента с автоинкрементом
    FullName NVARCHAR(255) NOT NULL, -- Полное имя пациента
    BirthDate DATE NOT NULL, -- Дата рождения
    Gender NVARCHAR(10) NOT NULL CHECK (Gender IN ('Male', 'Female')), -- Пол пациента с проверкой
    PhoneNumber NVARCHAR(15), -- Телефон пациента
    RegistrationDate DATETIME DEFAULT GETDATE() -- Дата регистрации (по умолчанию - текущая дата)
);

-- Таблица Врачей
CREATE TABLE Doctors (
    DoctorID INT IDENTITY(1,1) PRIMARY KEY, -- Уникальный идентификатор врача с автоинкрементом
    FullName NVARCHAR(255) NOT NULL, -- Полное имя врача
    Specialty NVARCHAR(100) NOT NULL, -- Специализация врача
    HireDate DATE NOT NULL -- Дата трудоустройства
);

-- Таблица Приёмов
CREATE TABLE Appointments (
    AppointmentID INT IDENTITY(1,1) PRIMARY KEY, -- Уникальный идентификатор приёма с автоинкрементом
    PatientID INT NOT NULL, -- ID пациента
    DoctorID INT NOT NULL, -- ID врача
    AppointmentDate DATETIME NOT NULL, -- Дата и время приёма
    Notes NVARCHAR(MAX), -- Замечания
    FOREIGN KEY (PatientID) REFERENCES Patients(PatientID) ON DELETE CASCADE, -- Связь с пациентами
    FOREIGN KEY (DoctorID) REFERENCES Doctors(DoctorID) ON DELETE CASCADE -- Связь с врачами
);

-- Таблица Диагнозов
CREATE TABLE Diagnoses (
    DiagnosisID INT IDENTITY(1,1) PRIMARY KEY, -- Уникальный идентификатор диагноза с автоинкрементом
    AppointmentID INT NOT NULL, -- ID приёма
    DiagnosisText NVARCHAR(MAX) NOT NULL, -- Описание диагноза
    FOREIGN KEY (AppointmentID) REFERENCES Appointments(AppointmentID) ON DELETE CASCADE -- Связь с приёмами
);

-- Добавление данных в таблицу Пациентов
INSERT INTO Patients (FullName, BirthDate, Gender, PhoneNumber) VALUES
(N'Иван Иванов', '1990-05-12', 'Male', '+375291234567'),
(N'Анна Петрова', '1985-08-22', 'Female', '+375291987654');

-- Добавление данных в таблицу Врачей
INSERT INTO Doctors (FullName, Specialty, HireDate) VALUES
(N'Доктор Смирнов', N'Терапевт', '2010-03-15'),
(N'Доктор Павлова', N'Кардиолог', '2015-07-20');

-- Добавление данных в таблицу Приёмов
INSERT INTO Appointments (PatientID, DoctorID, AppointmentDate, Notes) VALUES
(1, 1, '2025-01-03 10:30:00', N'Пациент жалуется на головную боль.'),
(2, 2, '2025-01-03 11:00:00', N'Регулярный осмотр.');

-- Добавление данных в таблицу Диагнозов
INSERT INTO Diagnoses (AppointmentID, DiagnosisText) VALUES
(1, N'Мигрень'),
(2, N'Здоров.');


-- Изменение специализации врача с ID = 2
UPDATE Doctors
SET Specialty = N'Невролог'
WHERE DoctorID = 2;

-- Изменение номера телефона пациента с ID = 1
UPDATE Patients
SET PhoneNumber = '+375292345678'
WHERE PatientID = 1;

-- Перенос даты приёма с ID = 1
UPDATE Appointments
SET AppointmentDate = '2025-01-10 15:00:00'
WHERE AppointmentID = 1;

-- Обновление диагноза для приёма с ID = 1
UPDATE Diagnoses
SET DiagnosisText = N'Мигрень. Назначено лечение.'
WHERE DiagnosisID = 1;


UPDATE Patients
SET PhoneNumber = '+375293456789'
WHERE PhoneNumber = '+375291234567';

UPDATE Appointments
SET Notes = N'Пациент нуждается в дополнительной консультации.'
WHERE PatientID = (SELECT PatientID FROM Patients WHERE FullName = N'Иван Иванов');

-- Массовое добавление пациентов
USE Dispanser;
INSERT INTO Patients (FullName, BirthDate, Gender, PhoneNumber) 
VALUES
(N'Александр Иванов', '1990-01-01', 'Male', '+375291111111'),
(N'Ольга Смирнова', '1995-03-12', 'Female', '+375291111112'),
(N'Дмитрий Петров', '1988-07-25', 'Male', '+375291111113'),
(N'Анна Кузнецова', '2000-10-15', 'Female', '+375291111114'),
(N'Игорь Сидоров', '1993-06-22', 'Male', '+375291111115'),
(N'Елена Васильева', '1985-11-30', 'Female', '+375291111116'),
(N'Сергей Павлов', '1978-02-10', 'Male', '+375291111117'),
(N'Мария Федорова', '1997-04-18', 'Female', '+375291111118'),
(N'Алексей Новиков', '1989-09-05', 'Male', '+375291111119'),
(N'Наталья Степанова', '1992-12-19', 'Female', '+375291111120'),

(N'Виктор Андреев', '1981-01-13', 'Male', '+375291111121'),
(N'Татьяна Захарова', '1987-03-23', 'Female', '+375291111122'),
(N'Владимир Михайлов', '1996-08-30', 'Male', '+375291111123'),
(N'Ксения Морозова', '1999-05-25', 'Female', '+375291111124'),
(N'Роман Григорьев', '2002-07-16', 'Male', '+375291111125'),
(N'Екатерина Лебедева', '1983-11-07', 'Female', '+375291111126'),
(N'Николай Николаев', '1990-02-28', 'Male', '+375291111127'),
(N'Светлана Попова', '1995-06-15', 'Female', '+375291111128'),
(N'Михаил Романов', '1982-10-05', 'Male', '+375291111129'),
(N'Алёна Шестакова', '1988-12-11', 'Female', '+375291111130'),

(N'Георгий Орлов', '1980-01-15', 'Male', '+375291111131'),
(N'Вероника Ермакова', '1993-03-20', 'Female', '+375291111132'),
(N'Валентин Тихонов', '1986-07-09', 'Male', '+375291111133'),
(N'Юлия Зайцева', '2001-09-22', 'Female', '+375291111134'),
(N'Иван Беляев', '1977-11-03', 'Male', '+375291111135'),
(N'Анастасия Чернова', '1994-04-11', 'Female', '+375291111136'),
(N'Максим Крылов', '1989-06-28', 'Male', '+375291111137'),
(N'Диана Гончарова', '1991-08-16', 'Female', '+375291111138'),
(N'Василий Волков', '1990-10-10', 'Male', '+375291111139'),
(N'Людмила Мартынова', '1985-12-25', 'Female', '+375291111140'),

(N'Евгений Соколов', '1984-03-18', 'Male', '+375291111141'),
(N'Полина Никитина', '1998-05-12', 'Female', '+375291111142'),
(N'Артём Матвеев', '1982-09-14', 'Male', '+375291111143'),
(N'Жанна Тимофеева', '1990-11-29', 'Female', '+375291111144'),
(N'Станислав Соловьёв', '1979-02-25', 'Male', '+375291111145'),
(N'Дарья Савельева', '1997-07-01', 'Female', '+375291111146'),
(N'Григорий Шаповалов', '1983-10-08', 'Male', '+375291111147'),
(N'Виктория Жукова', '1986-12-14', 'Female', '+375291111148'),
(N'Анатолий Панов', '1988-05-17', 'Male', '+375291111149'),
(N'Маргарита Комарова', '1991-08-19', 'Female', '+375291111150')

