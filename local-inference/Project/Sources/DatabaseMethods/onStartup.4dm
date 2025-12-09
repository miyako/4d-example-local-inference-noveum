var $GatewayAI : cs.GatewayAI.server
$GatewayAI:=cs.GatewayAI.server.new()
$GatewayAI.start({port: 8080})
$isRunning:=$GatewayAI.isRunning()