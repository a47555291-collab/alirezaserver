param([Parameter(Mandatory=$true)][string]$Server,[ValidateRange(1,65535)][int]$SshPort=22)
$ErrorActionPreference='Stop'
if ([Uri]::CheckHostName($Server) -eq 'Unknown') {throw 'Enter the server IP or hostname only.'}
foreach ($ip in [Net.Dns]::GetHostAddresses($Server)) {
 foreach ($port in @($SshPort,80,443)) {
  $client=[Net.Sockets.TcpClient]::new($ip.AddressFamily)
  $status='Timeout'
  try {
   $task=$client.ConnectAsync($ip,$port)
   if ($task.Wait(5000)) {$status='Connected'}
  } catch {$status=$_.Exception.GetBaseException().Message}
  finally {$client.Dispose()}
  [pscustomobject]@{Address=$ip.ToString();TCP=$port;Result=$status}
 }
}
try {
 $request=[Net.WebRequest]::Create([UriBuilder]::new('https',$Server,443).Uri)
 $request.Timeout=8000
 $request.AllowAutoRedirect=$false
 $request.Method='HEAD'
 $request.Proxy=$null
 $response=$request.GetResponse()
 'HTTPS reached: HTTP '+[int]$response.StatusCode
 $response.Close()
} catch {
 if ($_.Exception.GetBaseException().Response) {'HTTPS reached: HTTP '+[int]$_.Exception.GetBaseException().Response.StatusCode}
 else {$_.Exception.GetBaseException().Message}
}
