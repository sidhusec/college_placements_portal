<?php
include('config.php');

if ($_SERVER["REQUEST_METHOD"] == "POST") {
    $regdno = $_POST['regdno'];
    $name = $_POST['name'];
    $email = $_POST['email'];
    $contact = $_POST['contact'];
    $dob = $_POST['dob'];
    $password = $_POST['password'];
    $cgpa = $_POST['cgpa'];
    $backlogs = $_POST['backlogs'];

    $check = "SELECT * FROM student WHERE regdno = '$regdno'";
    $result = mysqli_query($conn, $check);

    if (mysqli_num_rows($result) > 0) {
        echo "<script>alert('Student with this Regd No already exists!');</script>";
    } else {
        $sql = "INSERT INTO student (regdno, name, email, contact, dob, password) 
                VALUES ('$regdno', '$name', '$email', '$contact', '$dob', '$password')";

        if (mysqli_query($conn, $sql)) {
            $sql_marks = "INSERT INTO marks (regdno, cgpa, backlogs) 
                          VALUES ('$regdno', '$cgpa', '$backlogs')";
            mysqli_query($conn, $sql_marks);

            echo "<script>alert('Student added successfully!');</script>";
        } else {
            echo "Error: " . mysqli_error($conn);
        }
    }
}
?>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Add Student</title>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;600&display=swap" rel="stylesheet">
    <style>
        * {
            box-sizing: border-box;
        }

        body {
            margin: 0;
            padding: 0;
            background: #e0f7fa; /* light ice blue */
            font-family: 'Inter', sans-serif;
            display: flex;
            justify-content: center;
            align-items: center;
            min-height: 100vh;
        }

        .form-container {
            background: white;
            padding: 30px 25px;
            border-radius: 14px;
            box-shadow: 0 8px 20px rgba(0, 0, 0, 0.1);
            width: 360px;
        }

        h2 {
            text-align: center;
            margin-bottom: 25px;
            font-size: 20px;
            color: #2c3e50;
        }

        label {
            display: block;
            margin-top: 12px;
            font-size: 13px;
            font-weight: 600;
            color: #444;
        }

        input[type="text"],
        input[type="email"],
        input[type="date"],
        input[type="number"],
        input[type="password"] {
            width: 100%;
            padding: 10px;
            margin-top: 5px;
            border: 1px solid #ccc;
            border-radius: 6px;
            background-color: #f9f9f9;
            font-size: 13px;
            transition: 0.3s ease-in-out;
        }

        input[type="text"]:focus,
        input[type="email"]:focus,
        input[type="date"]:focus,
        input[type="number"]:focus,
        input[type="password"]:focus {
            border-color: #4db6ac;
            background-color: #fff;
            outline: none;
        }

        input[type="submit"] {
            margin-top: 20px;
            width: 100%;
            background: #26a69a;
            color: white;
            border: none;
            padding: 10px;
            font-size: 14px;
            font-weight: 600;
            border-radius: 6px;
            cursor: pointer;
            transition: background 0.3s ease;
        }

        input[type="submit"]:hover {
            background: #1e8e81;
        }

        @media (max-width: 480px) {
            .form-container {
                width: 90%;
                padding: 25px 18px;
            }
        }
    </style>
</head>
<body>

<div class="form-container">
    <h2>Add Student</h2>
    <form method="POST" action="">
        <label for="regdno">Regd No</label>
        <input type="text" name="regdno" id="regdno" placeholder="Enter Regd No" required>

        <label for="name">Name</label>
        <input type="text" name="name" id="name" placeholder="Full Name" required>

        <label for="email">Email</label>
        <input type="email" name="email" id="email" placeholder="Email Address" required>

        <label for="contact">Contact</label>
        <input type="text" name="contact" id="contact" placeholder="Phone Number" required>

        <label for="dob">Date of Birth</label>
        <input type="date" name="dob" id="dob" required>

        <label for="password">Password</label>
        <input type="password" name="password" id="password" placeholder="Choose a Password" required>

        <label for="cgpa">CGPA</label>
        <input type="number" step="0.01" name="cgpa" id="cgpa" placeholder="e.g. 8.5" required>

        <label for="backlogs">Backlogs</label>
        <input type="number" name="backlogs" id="backlogs" placeholder="e.g. 0" required>

        <input type="submit" value="Add Student">
    </form>
</div>

</body>
</html>
