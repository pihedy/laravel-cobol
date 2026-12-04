<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="utf-8">
<title>{{ $user->name }} - Laravel</title>
</head>
<body>
<pre>
BROWSE   USERS                          RECORD {{ $user->id }}
 ------------------------------------------------------------------
 id          {{ $user->id }}
 name        {{ $user->name }}
 email       {{ $user->email }}
 created_at  {{ $user->created_at }}
 ------------------------------------------------------------------
</pre>
</body>
</html>
