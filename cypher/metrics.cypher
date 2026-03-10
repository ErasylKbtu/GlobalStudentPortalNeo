MATCH (c:Component)
OPTIONAL MATCH (c)-[:DEPENDS_ON]->(out)
WITH c, count(out) AS fan_out
OPTIONAL MATCH (in)-[:DEPENDS_ON]->(c)
WITH c, fan_out, count(in) AS fan_in
WITH c.name AS Component, fan_in, fan_out, 
     CASE WHEN fan_in + fan_out = 0 THEN 0 ELSE toFloat(fan_out)/(fan_in + fan_out) END AS I
RETURN Component, fan_in, fan_out, I
ORDER BY I DESC;