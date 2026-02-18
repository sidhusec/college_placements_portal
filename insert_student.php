<?php
include 'config.php';

if ($_SERVER["REQUEST_METHOD"] == "POST") {
    $regdno = $_POST['regdno'];
    $name = $_POST['name'];
    $branch = $_POST['branch'];
    $cgpa = $_POST['cgpa'];
    $backlogs = $_POST['backlogs'];
    $email = $_POST['email'];

    $sql = "INSERT INTO student (regdno, name, branch, cgpa, backlogs, email)
            VALUES ('$regdno', '$name', '$branch', '$cgpa', '$backlogs', '$email')";

    if (mysqli_query($conn, $sql)) {
        echo "<script>alert('Student added successfully.'); window.location.href='add_student.php';</script>";
    } else {
        echo "Error: " . mysqli_error($conn);
    }
}
?>
