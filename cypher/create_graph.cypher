// Создание компонентов
CREATE (:Component {name:'AuthService'});
CREATE (:Component {name:'StudentService'});
CREATE (:Component {name:'CourseService'});
CREATE (:Component {name:'EnrollmentService'});
CREATE (:Component {name:'NotificationService'});
CREATE (:Component {name:'ReportingService'});

// Создание зависимостей
MATCH (a:Component {name:'StudentService'}), (b:Component {name:'AuthService'})
CREATE (a)-[:DEPENDS_ON]->(b);

MATCH (a:Component {name:'EnrollmentService'}), (b:Component {name:'StudentService'})
CREATE (a)-[:DEPENDS_ON]->(b);
MATCH (a:Component {name:'EnrollmentService'}), (b:Component {name:'CourseService'})
CREATE (a)-[:DEPENDS_ON]->(b);

MATCH (a:Component {name:'NotificationService'}), (b:Component {name:'EnrollmentService'})
CREATE (a)-[:DEPENDS_ON]->(b);
MATCH (a:Component {name:'NotificationService'}), (b:Component {name:'AuthService'})
CREATE (a)-[:DEPENDS_ON]->(b);

MATCH (a:Component {name:'ReportingService'}), (b:Component {name:'StudentService'})
CREATE (a)-[:DEPENDS_ON]->(b);
MATCH (a:Component {name:'ReportingService'}), (b:Component {name:'EnrollmentService'})
CREATE (a)-[:DEPENDS_ON]->(b);
MATCH (a:Component {name:'ReportingService'}), (b:Component {name:'CourseService'})
CREATE (a)-[:DEPENDS_ON]->(b);