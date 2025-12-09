//%attributes = {}
#DECLARE($params : Object)

If (Count parameters:C259=0)
	
	CALL WORKER:C1389(1; Current method name:C684; {})
	
Else 
	
	$folder:=Folder:C1567(Get 4D folder:C485(Database folder:K5:14); fk platform path:K87:2).parent.folder("api-keys")
	$Groq:=$folder.file("Groq.token").getText()
	
	var $AIClient : cs:C1710.AIKit.OpenAI
	$AIClient:=cs:C1710.AIKit.OpenAI.new({apiKey: $Groq})
	$AIClient.baseURL:="http://127.0.0.1:8080/v1"
	$AIClient.customHeaders:={}
	$AIClient.customHeaders["x-provider"]:="groq"
	
	var $messages:=[]
	$messages.push({role: "system"; content: "You are a helpful assistant."})
	$messages.push({role: "user"; content: "Who is the best French painter? Answer in one short sentence."})
	
	var $ChatCompletionsParameters : cs:C1710.AIKit.OpenAIChatCompletionsParameters
	$ChatCompletionsParameters:=cs:C1710.AIKit.OpenAIChatCompletionsParameters.new()
	$ChatCompletionsParameters.model:="groq/compound"
	$ChatCompletionsParameters.stream:=False:C215  //must aggregate choices in callbacks if set to True
	
	var $chatCompletionsResult : cs:C1710.AIKit.OpenAIChatCompletionsResult
	$chatCompletionsResult:=$AIClient.chat.completions.create($messages; $ChatCompletionsParameters)
	$text:=$chatCompletionsResult.choice.message.text
	ALERT:C41($text)
	
End if 