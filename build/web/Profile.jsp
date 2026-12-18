
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>My Profile Details</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body>

    <div class="container">

        <h1>🌸 My Personal Profile</h1>
        <p class="subtitle">Here is your submitted information</p>

        <div class="profile-item">
            <h3>Full Name</h3>
            <p>${name}</p>
        </div>

        <div class="profile-item">
            <h3>Student ID</h3>
            <p>${studentID}</p>
        </div>

        <div class="profile-item">
            <h3>Program</h3>
            <p>${program}</p>
        </div>

        <div class="profile-item">
            <h3>Email</h3>
            <p>${email}</p>
        </div>

        <div class="profile-item">
            <h3>Phone Number</h3>
            <p>${phone}</p>
        </div>

        <div class="profile-item">
            <h3>Address</h3>
            <p>${address}</p>
        </div>

        <div class="profile-item">
            <h3>Hobbies</h3>
            <p>${hobbies}</p>
        </div>

        <div class="profile-item">
            <h3>About Me</h3>
            <p>${introduction}</p>
        </div>

        <form action="index.html" method="GET">
            <button type="submit">Back to Form</button>
        </form>

    </div>

</body>
</html>
