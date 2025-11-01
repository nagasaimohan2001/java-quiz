CREATE TABLE IF NOT EXISTS questions (
  id BIGINT AUTO_INCREMENT PRIMARY KEY,
  question VARCHAR(1000),
  optionA VARCHAR(255),
  optionB VARCHAR(255),
  optionC VARCHAR(255),
  optionD VARCHAR(255),
  correctAnswer VARCHAR(255)
);

INSERT INTO questions (question, optionA, optionB, optionC, optionD, correctAnswer) VALUES
('What does JVM stand for?', 'Java Virtual Machine', 'Java Very Much', 'Just Virtual Machine', 'Java Visual Machine', 'Java Virtual Machine'),
('Which keyword is used to prevent inheritance in Java?', 'final', 'static', 'volatile', 'transient', 'final'),
('What is the difference between == and equals() for object comparison?', '== compares reference, equals() compares content', 'Both compare content', 'Both compare reference', 'equals() compares reference, == compares content', '== compares reference, equals() compares content'),
('Which collection is synchronized by default?', 'ArrayList', 'HashMap', 'Vector', 'HashSet', 'Vector'),
('Which of these is not a Java primitive type?', 'int', 'String', 'double', 'boolean', 'String'),
('What is the size of int in Java?', '16 bit', '32 bit', '64 bit', 'Depends on platform', '32 bit'),
('Which exception is thrown when dividing by zero for integer?', 'ArithmeticException', 'NullPointerException', 'NumberFormatException', 'IndexOutOfBoundsException', 'ArithmeticException'),
('Which interface provides default method implementations starting Java 8?', 'Runnable', 'Collection', 'Serializable', 'Map', 'Collection'),
('Which keyword is used to create a subclass in Java?', 'implement', 'extends', 'subclass', 'inherits', 'extends'),
('Which method is the entry point of a Java application?', 'start()', 'main(String[] args)', 'run()', 'init()', 'main(String[] args)');
