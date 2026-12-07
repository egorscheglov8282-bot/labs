$t = 1..10 | ForEach-Object { (Measure-Command {dir}).TotalSeconds }
$t | Measure-Object -Maximum -Minimum -Average

$t = 1..10 | ForEach-Object { (Measure-Command {ps}).TotalSeconds }
$t | Measure-Object -Maximum -Minimum -Average