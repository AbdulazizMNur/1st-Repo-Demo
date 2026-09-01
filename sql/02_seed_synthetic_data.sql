PRAGMA foreign_keys = ON;

-- All people, organisations and transactions in this file are fictional.
INSERT INTO client_industry VALUES
    (1, 'Technology'),
    (2, 'Food and Beverage'),
    (3, 'Healthcare'),
    (4, 'Professional Services'),
    (5, 'Environmental Services');

INSERT INTO client VALUES
    (1, 1, 'Northstar Digital', 30, 'Active'),
    (2, 2, 'Juniper Foods', 30, 'Active'),
    (3, 3, 'Harbour Health', 45, 'Active'),
    (4, 4, 'Alder Consulting', 30, 'Active'),
    (5, 5, 'Blueleaf Energy', 30, 'Active'),
    (6, 1, 'Vertex Systems', 14, 'Active');

INSERT INTO client_contact VALUES
    (1, 1, 'Contact 1', 'contact1@northstar.example.test', 1),
    (2, 2, 'Contact 2', 'contact2@juniper.example.test', 1),
    (3, 3, 'Contact 3', 'contact3@harbour.example.test', 1),
    (4, 4, 'Contact 4', 'contact4@alder.example.test', 1),
    (5, 5, 'Contact 5', 'contact5@blueleaf.example.test', 1),
    (6, 6, 'Contact 6', 'contact6@vertex.example.test', 1);

INSERT INTO event_type VALUES
    (1, 'Corporate Conference'),
    (2, 'Training Workshop'),
    (3, 'Product Launch'),
    (4, 'Networking Event'),
    (5, 'Team Building');

INSERT INTO venue VALUES
    (1, 'Riverside Hall', 'Birmingham', 220, 180.00),
    (2, 'Foundry Studio', 'Birmingham', 90, 110.00),
    (3, 'Canal View Suite', 'Birmingham', 140, 145.00),
    (4, 'Parkside Centre', 'Solihull', 180, 165.00),
    (5, 'Exchange Rooms', 'Coventry', 120, 130.00);

INSERT INTO staff VALUES
    (1, 'Coordinator', 'A', 'Active'),
    (2, 'Coordinator', 'B', 'Active'),
    (3, 'Coordinator', 'C', 'Active'),
    (4, 'Coordinator', 'D', 'Active'),
    (5, 'Coordinator', 'E', 'Active');

INSERT INTO event VALUES
    (1, 1, 1, 3, 2, 'Northstar Platform Launch', '2024-01-18', '13:00', 5, 72, 4200.00, '2023-11-20', 'Completed'),
    (2, 2, 2, 2, 3, 'Juniper Leadership Workshop', '2024-01-26', '09:00', 7, 48, 2600.00, '2023-12-01', 'Completed'),
    (3, 4, 4, 4, 1, 'Alder Winter Networking', '2024-01-30', '17:30', 4, 130, 5100.00, '2023-12-14', 'Completed'),
    (4, 3, 3, 1, 1, 'Harbour Care Conference', '2024-02-09', '09:30', 8, 165, 7200.00, '2023-11-28', 'Completed'),
    (5, 5, 5, 5, 4, 'Blueleaf Strategy Day', '2024-02-20', '10:00', 6, 82, 3900.00, '2024-01-05', 'Completed'),
    (6, 6, 6, 2, 5, 'Vertex Data Workshop', '2024-02-28', '09:00', 7, 68, 3100.00, '2024-01-18', 'Completed'),
    (7, 2, 2, 3, 2, 'Juniper Spring Range Launch', '2024-03-12', '14:00', 5, 84, 4700.00, '2024-01-22', 'Completed'),
    (8, 1, 1, 1, 1, 'Northstar Client Conference', '2024-03-21', '09:00', 8, 190, 8100.00, '2024-01-08', 'Completed'),
    (9, 4, 4, 2, 3, 'Alder Analyst Workshop', '2024-03-27', '10:00', 6, 54, 2950.00, '2024-02-02', 'Completed'),
    (10, 5, 5, 4, 4, 'Blueleaf Partner Forum', '2024-04-11', '16:00', 4, 142, 5600.00, '2024-02-12', 'Completed'),
    (11, 3, 3, 2, 5, 'Harbour Compliance Training', '2024-04-19', '09:30', 7, 76, 3400.00, '2024-02-28', 'Completed'),
    (12, 6, 6, 3, 2, 'Vertex Automation Launch', '2024-04-25', '13:00', 5, 88, 4900.00, '2024-03-01', 'Completed'),
    (13, 4, 4, 5, 4, 'Alder Team Development Day', '2024-05-10', '10:00', 6, 96, 4300.00, '2024-03-14', 'Completed'),
    (14, 2, 2, 1, 1, 'Juniper Supplier Conference', '2024-05-17', '09:00', 8, 178, 7600.00, '2024-03-04', 'Completed'),
    (15, 1, 1, 4, 3, 'Northstar Product Forum', '2024-05-29', '17:00', 4, 112, 5200.00, '2024-04-01', 'Completed'),
    (16, 3, 3, 5, 4, 'Harbour Service Away Day', '2024-06-07', '10:00', 6, 104, 4500.00, '2024-04-10', 'Completed'),
    (17, 5, 5, 2, 5, 'Blueleaf Reporting Workshop', '2024-06-18', '09:30', 7, 64, 3250.00, '2024-04-22', 'Completed'),
    (18, 6, 6, 1, 1, 'Vertex Technology Summit', '2024-06-27', '09:00', 8, 205, 8500.00, '2024-03-25', 'Completed');

INSERT INTO event_staff_assignment VALUES
    (1, 1, 1, 'Lead Coordinator', 7, 7.5),
    (2, 2, 2, 'Lead Coordinator', 9, 8.5),
    (3, 3, 3, 'Lead Coordinator', 6, 6),
    (4, 4, 4, 'Lead Coordinator', 10, 10.5),
    (5, 5, 5, 'Lead Coordinator', 8, 8),
    (6, 6, 1, 'Lead Coordinator', 9, 9),
    (7, 7, 2, 'Lead Coordinator', 7, 7),
    (8, 8, 3, 'Lead Coordinator', 10, 10),
    (9, 9, 4, 'Lead Coordinator', 8, 7.5),
    (10, 10, 5, 'Lead Coordinator', 6, 6.5),
    (11, 11, 1, 'Lead Coordinator', 9, 9),
    (12, 12, 2, 'Lead Coordinator', 7, 7.5),
    (13, 13, 3, 'Lead Coordinator', 8, 8),
    (14, 14, 4, 'Lead Coordinator', 10, 10),
    (15, 15, 5, 'Lead Coordinator', 6, 6),
    (16, 16, 1, 'Lead Coordinator', 8, 8.5),
    (17, 17, 2, 'Lead Coordinator', 9, 9),
    (18, 18, 3, 'Lead Coordinator', 10, 10.5);

INSERT INTO event_cost VALUES
    (1, 1, 'Venue and delivery', 2850, 2780),
    (2, 2, 'Venue and delivery', 1700, 1650),
    (3, 3, 'Venue and delivery', 3300, 3420),
    (4, 4, 'Venue and delivery', 4700, 4650),
    (5, 5, 'Venue and delivery', 2550, 2490),
    (6, 6, 'Venue and delivery', 2050, 2100),
    (7, 7, 'Venue and delivery', 3050, 2980),
    (8, 8, 'Venue and delivery', 5200, 5350),
    (9, 9, 'Venue and delivery', 1900, 1870),
    (10, 10, 'Venue and delivery', 3650, 3590),
    (11, 11, 'Venue and delivery', 2200, 2260),
    (12, 12, 'Venue and delivery', 3200, 3150),
    (13, 13, 'Venue and delivery', 2800, 2730),
    (14, 14, 'Venue and delivery', 4950, 4880),
    (15, 15, 'Venue and delivery', 3400, 3460),
    (16, 16, 'Venue and delivery', 2950, 3010),
    (17, 17, 'Venue and delivery', 2100, 2070),
    (18, 18, 'Venue and delivery', 5550, 5680);

INSERT INTO invoice VALUES
    (1, 1, '2024-01-19', '2024-02-18', 3500.00, 700.00, 4200.00, 'Paid', '2024-02-05'),
    (2, 2, '2024-01-27', '2024-02-26', 2166.67, 433.33, 2600.00, 'Paid', '2024-02-20'),
    (3, 3, '2024-01-31', '2024-03-01', 4250.00, 850.00, 5100.00, 'Paid', '2024-02-21'),
    (4, 4, '2024-02-10', '2024-03-26', 6000.00, 1200.00, 7200.00, 'Paid', '2024-03-19'),
    (5, 5, '2024-02-21', '2024-03-22', 3250.00, 650.00, 3900.00, 'Paid', '2024-03-18'),
    (6, 6, '2024-02-29', '2024-03-14', 2583.33, 516.67, 3100.00, 'Paid', '2024-03-12'),
    (7, 7, '2024-03-13', '2024-04-12', 3916.67, 783.33, 4700.00, 'Paid', '2024-04-08'),
    (8, 8, '2024-03-22', '2024-04-21', 6750.00, 1350.00, 8100.00, 'Paid', '2024-04-19'),
    (9, 9, '2024-03-28', '2024-04-27', 2458.33, 491.67, 2950.00, 'Paid', '2024-04-23'),
    (10, 10, '2024-04-12', '2024-05-12', 4666.67, 933.33, 5600.00, 'Paid', '2024-05-08'),
    (11, 11, '2024-04-20', '2024-06-04', 2833.33, 566.67, 3400.00, 'Paid', '2024-05-28'),
    (12, 12, '2024-04-26', '2024-05-10', 4083.33, 816.67, 4900.00, 'Paid', '2024-05-09'),
    (13, 13, '2024-05-11', '2024-06-10', 3583.33, 716.67, 4300.00, 'Paid', '2024-06-06'),
    (14, 14, '2024-05-18', '2024-06-17', 6333.33, 1266.67, 7600.00, 'Paid', '2024-06-14'),
    (15, 15, '2024-05-30', '2024-06-29', 4333.33, 866.67, 5200.00, 'Paid', '2024-06-24'),
    (16, 16, '2024-06-08', '2024-07-23', 3750.00, 750.00, 4500.00, 'Paid', '2024-07-18'),
    (17, 17, '2024-06-19', '2024-07-19', 2708.33, 541.67, 3250.00, 'Paid', '2024-07-16'),
    (18, 18, '2024-06-28', '2024-07-12', 7083.33, 1416.67, 8500.00, 'Paid', '2024-07-10');

INSERT INTO satisfaction_survey VALUES
    (1, 1, '2024-01-22', 91), (2, 2, '2024-01-30', 87),
    (3, 3, '2024-02-02', 89), (4, 4, '2024-02-13', 94),
    (5, 5, '2024-02-23', 86), (6, 6, '2024-03-04', 88),
    (7, 7, '2024-03-15', 90), (8, 8, '2024-03-25', 95),
    (9, 9, '2024-04-02', 85), (10, 10, '2024-04-15', 92),
    (11, 11, '2024-04-23', 89), (12, 12, '2024-04-29', 93),
    (13, 13, '2024-05-14', 88), (14, 14, '2024-05-21', 94),
    (15, 15, '2024-06-03', 91), (16, 16, '2024-06-11', 90),
    (17, 17, '2024-06-21', 87), (18, 18, '2024-07-01', 96);