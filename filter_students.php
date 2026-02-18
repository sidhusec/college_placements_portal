<?php
include('config.php');

if ($_SERVER["REQUEST_METHOD"] == "POST") {
    $company = $_POST['company'] ?? '';
    $min_cgpa = $_POST['min_cgpa'] ?? 0;
    $max_backlogs = $_POST['max_backlogs'] ?? 100;

    $sql = "SELECT s.regdno, s.name, s.email, s.contact, s.dob, m.cgpa, m.backlogs, p.companyname
            FROM student s
            INNER JOIN marks m ON s.regdno = m.regdno
            INNER JOIN package p ON s.regdno = p.regdno
            WHERE m.cgpa >= ? AND m.backlogs <= ? AND LOWER(p.companyname) = LOWER(?)";

    $stmt = $conn->prepare($sql);
    $stmt->bind_param("dis", $min_cgpa, $max_backlogs, $company);
    $stmt->execute();
    $result = $stmt->get_result();
}
?>

<!DOCTYPE html>
<html>
<head>
    <title>Filtered Students</title>
    <style>
        body { font-family: Arial; background: #eef2f3; }
        h2 { text-align: center; }
        table {
            width: 90%;
            margin: auto;
            border-collapse: collapse;
            background: #fff;
        }
        th, td {
            border: 1px solid #444;
            padding: 10px;
            text-align: center;
        }
        th { background: #0275d8; color: white; }
    </style>
</head>
<body>

<h2>Filtered Student Details</h2>

<?php
if (!empty($result) && $result->num_rows > 0) {
    echo "<table>
            <tr>
                <th>Company</th>
                <th>Regd No</th>
                <th>Name</th>
                <th>Contact</th>
                <th>Email</th>
                <th>D.O.B</th>
                <th>Backlogs</th>
                <th>CGPA</th>
            </tr>";
    while ($row = $result->fetch_assoc()) {
        echo "<tr>
                <td>{$row['companyname']}</td>
                <td>{$row['regdno']}</td>
                <td>{$row['name']}</td>
                <td>{$row['contact']}</td>
                <td>{$row['email']}</td>
                <td>{$row['dob']}</td>
                <td>{$row['backlogs']}</td>
                <td>{$row['cgpa']}</td>
              </tr>";
    }
    echo "</table>";
} elseif ($_SERVER["REQUEST_METHOD"] == "POST") {
    echo "<p style='text-align:center; color:red;'>No matching student records found.</p>";
}
?>

</body>
</html>
