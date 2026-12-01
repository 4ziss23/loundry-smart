<?php require_once __DIR__.'/includes/functions.php'; if(current_user()) go(role_home(current_user()['role'])); go('auth/login.php');
